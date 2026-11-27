package optimize

import (
	"fmt"
	"strings"

	"cuteify/parser"
	typeSys "cuteify/type"
)

// recursionToIteration 将简单线性递归改写为迭代（显式循环）。
// 当前保守实现：仅处理可安全改写的单自递归形态；复杂情况跳过。
func (o *opt) recursionToIteration(root *parser.Node) {
	// TODO: 扩展更多线性递归形态。当前 TCO 已覆盖尾递归。
	// 这里先实现单自递归、尾部可归约的简单累积形态。
	var walk func(*parser.Node)
	walk = func(n *parser.Node) {
		if n == nil || n.BuildIgnored {
			return
		}
		if fb, ok := n.Value.(*parser.FuncBlock); ok {
			if o.linearRecToIter(n, fb) {
				o.mark()
			}
		}
		for _, c := range n.Children {
			walk(c)
		}
		if ib, ok := n.Value.(*parser.IfBlock); ok && ib.ElseBlock != nil {
			walk(ib.ElseBlock)
		}
	}
	walk(root)
}

// linearRecToIter: 处理形如
//   fn f(p...){ if base { ret B } ... ret f(p') <op> K  或 ret K <op> f(p') }
// 的单自递归（非尾）函数，改写为迭代累积循环。
// 保守：仅支持 int/uint 等标量累积，单自调用，参数无交叉依赖，无 defer/generic/method/closure。
func (o *opt) linearRecToIter(fnNode *parser.Node, fb *parser.FuncBlock) bool {
	if fb == nil || fnNode == nil {
		return false
	}
	if fb.Name == nil || fb.Name.String() == "main" {
		return false
	}
	if fb.Anon || fb.EnvParam || len(fb.TypeParams) > 0 || fb.Class != nil || len(fb.BuildFlags) > 0 {
		return false
	}
	if funcHasDefer(fnNode) {
		return false
	}
	if len(fb.Return) != 1 {
		return false
	}
	// 收集所有 return
	returns := []*parser.Node{}
	collectReturns(fnNode, fb, &returns)
	if len(returns) == 0 {
		return false
	}
	// 分类：基例 return（无自调用）和递归 return（恰好一个自调用）
	var recRets []*parser.Node
	var rec2Rets []*parser.Node
	var baseRets []*parser.Node
	for _, rn := range returns {
		rb, ok := rn.Value.(*parser.ReturnBlock)
		if !ok || len(rb.Value) != 1 || rb.Value[0] == nil {
			return false
		}
		calls := []*parser.CallBlock{}
		collectSelfCallsExpr(rb.Value[0], fb, &calls)
		if len(calls) == 0 {
			baseRets = append(baseRets, rn)
			continue
		}
		if len(calls) == 1 {
			if selfTailCallExpr(rb.Value[0], fb) != nil {
				return false
			}
			recRets = append(recRets, rn)
			continue
		}
		if len(calls) >= 2 {
			rec2Rets = append(rec2Rets, rn)
			continue
		}
		return false
	}
	if len(recRets) >= 1 && len(rec2Rets) == 0 && len(baseRets) >= 1 {
		if !rewriteMultiLinearRecReturns(fnNode, fb, recRets, baseRets) {
			return false
		}
		return true
	}
	// 多自调用线性递推：支持 N>=2 个 f(n-c_i) 纯表达式形态（fib/trib/...）
	if len(recRets) == 0 && len(rec2Rets) == 1 && len(baseRets) >= 1 {
		return rewriteFibLike(fnNode, fb, rec2Rets[0], baseRets)
	}
	return false
}

func collectReturns(n *parser.Node, fb *parser.FuncBlock, out *[]*parser.Node) {
	if n == nil {
		return
	}
	if _, ok := n.Value.(*parser.FuncBlock); ok && n.Value != fb {
		return
	}
	if _, ok := n.Value.(*parser.ReturnBlock); ok {
		*out = append(*out, n)
		return
	}
	for _, c := range n.Children {
		collectReturns(c, fb, out)
	}
	if ib, ok := n.Value.(*parser.IfBlock); ok && ib.ElseBlock != nil {
		collectReturns(ib.ElseBlock, fb, out)
	}
}

func collectSelfCallsExpr(e *parser.Expression, fb *parser.FuncBlock, out *[]*parser.CallBlock) {
	if e == nil {
		return
	}
	if e.Call != nil {
		if e.Call.Func == fb || (e.Call.Func != nil && fb.Name != nil && e.Call.Func.Name.String() == fb.Name.String() && e.Call.Func.Class == fb.Class) {
			*out = append(*out, e.Call)
		}
		for _, a := range e.Call.Args {
			if a != nil {
				collectSelfCallsExpr(a.Value, fb, out)
			}
		}
	}
	if e.Var != nil && e.Var.Value != nil {
		collectSelfCallsExpr(e.Var.Value, fb, out)
	}
	collectSelfCallsExpr(e.Left, fb, out)
	collectSelfCallsExpr(e.Right, fb, out)
	for _, ix := range e.Index {
		collectSelfCallsExpr(ix, fb, out)
	}
	for _, le := range e.ListElems {
		collectSelfCallsExpr(le, fb, out)
	}
	for _, me := range e.MapElems {
		collectSelfCallsExpr(me.Key, fb, out)
		collectSelfCallsExpr(me.Value, fb, out)
	}
}

// rewriteLinearRecReturn 处理 ret f(p') op K 或 ret K op f(p')。
// 变换：for { <原body，base ret改为ret acc op B，rec ret改为acc=acc op K; p=args; continue> }
// acc 在循环前初始化为 identity(0/+ , 1/*)。
func rewriteLinearRecReturn(fnNode *parser.Node, fb *parser.FuncBlock, recRet *parser.Node, baseRets []*parser.Node) bool {
	rb := recRet.Value.(*parser.ReturnBlock)
	e := rb.Value[0]
	call, op, other, _, ok := matchLinearRecExpr(e, fb)
	if !ok {
		return false
	}
	if !argsSafeForTCO(fb, call) {
		return false
	}
	if other == nil || !isPureExpr(other) {
		return false
	}
	retType := fb.Return[0]
	if retType == nil {
		return false
	}
	// +/*: O(1) 累积，无堆分配。其他二元运算的显式栈展开需要堆分配 make([]T,n)，
	// 按用户优先级：堆栈分配慢于调用栈时保留原生调用栈，不做堆栈模拟。
	if op == "+" || op == "*" {
		return rewriteLinearRecAcc(fnNode, fb, recRet, baseRets, call, op, other, retType)
	}
	return false
}

func rewriteMultiLinearRecReturns(fnNode *parser.Node, fb *parser.FuncBlock, recRets []*parser.Node, baseRets []*parser.Node) bool {
	type recInfo struct {
		ret   *parser.Node
		call  *parser.CallBlock
		op    string
		other *parser.Expression
	}
	infos := make([]recInfo, 0, len(recRets))
	var op0 string
	for _, rn := range recRets {
		rb, ok := rn.Value.(*parser.ReturnBlock)
		if !ok || len(rb.Value) != 1 || rb.Value[0] == nil {
			return false
		}
		call, op, other, selfOnLeft, ok := matchLinearRecExpr(rb.Value[0], fb)
		if !ok || !argsSafeForTCO(fb, call) || other == nil || !isPureExpr(other) {
			return false
		}
		if op == "-" && selfOnLeft {
			// f(n-1)-k => f(n-1)+(-k)，无堆分配
			negK := makeBinOp("-", &parser.Expression{Num: 0, Type: other.Type}, cloneExpr(other), other.Type)
			op, other = "+", negK
		}
		if op != "+" && op != "*" {
			// 非 +/*（含右侧减法等）需要堆栈展开；按优先级不做堆分配
			return false
		}
		if op0 == "" {
			op0 = op
		} else if op0 != op {
			return false
		}
		infos = append(infos, recInfo{ret: rn, call: call, op: op, other: other})
	}
	retType := fb.Return[0]
	if retType == nil || op0 == "" {
		return false
	}
	accName := parser.Name{{Name: "__acc"}}
	accVB := &parser.VarBlock{Name: accName, IsDefine: true, Type: retType}
	accVB.Value = makeIdentityExpr(op0, retType)
	accVB.Define = parser.FindResult{Value: accVB, Type: parser.FindTypeVar, Node: &parser.Node{Value: accVB}}

	forBlock := &parser.ForBlock{Condition: &parser.Expression{Bool: true, Type: typeSysGetBool()}}
	forNode := &parser.Node{Value: forBlock, Father: fnNode}
	accNode := &parser.Node{Value: accVB, Father: fnNode}

	for _, c := range fnNode.Children {
		c.Father = forNode
		forNode.Children = append(forNode.Children, c)
	}
	fnNode.Children = []*parser.Node{accNode, forNode}

	for _, bn := range baseRets {
		brb, ok := bn.Value.(*parser.ReturnBlock)
		if !ok || len(brb.Value) != 1 || brb.Value[0] == nil {
			return false
		}
		baseVal := cloneExpr(brb.Value[0])
		accRef := makeAccRef(accVB, retType)
		brb.Value[0] = makeBinOp(op0, accRef, baseVal, retType)
	}
	for _, info := range infos {
		replaceRecReturnWithIter(forNode, info.ret, fb, info.op, info.other, info.call, accVB, retType)
	}
	parser.RebuildBlockIndex(fnNode)
	return true
}

func rewriteLinearRecAcc(fnNode *parser.Node, fb *parser.FuncBlock, recRet *parser.Node, baseRets []*parser.Node, call *parser.CallBlock, op string, other *parser.Expression, retType typeSys.Type) bool {
	accName := parser.Name{{Name: "__acc"}}
	accVB := &parser.VarBlock{Name: accName, IsDefine: true, Type: retType}
	accVB.Value = makeIdentityExpr(op, retType)
	accVB.Define = parser.FindResult{Value: accVB, Type: parser.FindTypeVar, Node: &parser.Node{Value: accVB}}

	forBlock := &parser.ForBlock{Condition: &parser.Expression{Bool: true, Type: typeSysGetBool()}}
	forNode := &parser.Node{Value: forBlock, Father: fnNode}
	accNode := &parser.Node{Value: accVB, Father: fnNode}

	for _, c := range fnNode.Children {
		c.Father = forNode
		forNode.Children = append(forNode.Children, c)
	}
	fnNode.Children = []*parser.Node{accNode, forNode}

	for _, bn := range baseRets {
		brb, ok := bn.Value.(*parser.ReturnBlock)
		if !ok || len(brb.Value) != 1 || brb.Value[0] == nil {
			return false
		}
		baseVal := cloneExpr(brb.Value[0])
		accRef := makeAccRef(accVB, retType)
		brb.Value[0] = makeBinOp(op, accRef, baseVal, retType)
	}
	replaceRecReturnWithIter(forNode, recRet, fb, op, other, call, accVB, retType)
	parser.RebuildBlockIndex(fnNode)
	return true
}

func rewriteLinearRecStack(fnNode *parser.Node, fb *parser.FuncBlock, recRet *parser.Node, baseRets []*parser.Node, call *parser.CallBlock, op string, other *parser.Expression, selfOnLeft bool, retType typeSys.Type) bool {
	stkElemType := retType
	if other.Type != nil {
		stkElemType = other.Type
	}
	depthParam, depthExpr := findDepthParam(fb, call)
	if depthParam == nil || depthExpr == nil {
		return false
	}

	stkType := typeSys.NewList(stkElemType)
	stkVB := &parser.VarBlock{Name: parser.Name{{Name: "__stk"}}, IsDefine: true, Type: stkType}
	stkVB.Value = makeMakeListExpr(stkElemType, makeAddOneExpr(depthExpr))
	stkVB.Define = parser.FindResult{Value: stkVB, Type: parser.FindTypeVar, Node: &parser.Node{Value: stkVB}}
	stkNode := &parser.Node{Value: stkVB, Father: fnNode}

	spVB := &parser.VarBlock{Name: parser.Name{{Name: "__sp"}}, IsDefine: true, Type: typeSys.GetSystemType("int")}
	spVB.Value = &parser.Expression{Num: 0, Type: typeSys.GetSystemType("int")}
	spVB.Define = parser.FindResult{Value: spVB, Type: parser.FindTypeVar, Node: &parser.Node{Value: spVB}}
	spNode := &parser.Node{Value: spVB, Father: fnNode}

	accVB := &parser.VarBlock{Name: parser.Name{{Name: "__acc"}}, IsDefine: true, Type: retType}
	accVB.Value = &parser.Expression{Num: 0, Type: retType}
	accVB.Define = parser.FindResult{Value: accVB, Type: parser.FindTypeVar, Node: &parser.Node{Value: accVB}}
	accNode := &parser.Node{Value: accVB, Father: fnNode}

	downVB := &parser.VarBlock{Name: parser.Name{{Name: "__down"}}, IsDefine: true, Type: typeSysGetBool()}
	downVB.Value = &parser.Expression{Bool: true, ConstBool: true, Type: typeSysGetBool()}
	downVB.Define = parser.FindResult{Value: downVB, Type: parser.FindTypeVar, Node: &parser.Node{Value: downVB}}
	downNode := &parser.Node{Value: downVB, Father: fnNode}

	forBlock := &parser.ForBlock{Condition: &parser.Expression{Bool: true, Type: typeSysGetBool()}}
	forNode := &parser.Node{Value: forBlock, Father: fnNode}
	for _, c := range fnNode.Children {
		c.Father = forNode
		forNode.Children = append(forNode.Children, c)
	}

	// 开头注入上升展开：if !down { if sp==0 ret acc; sp--; acc = apply(stk[sp], acc); continue }
	unwind := makeUnwindNode(forNode, accVB, stkVB, spVB, downVB, op, selfOnLeft, retType, stkElemType)
	forNode.Children = append([]*parser.Node{unwind}, forNode.Children...)
	fnNode.Children = []*parser.Node{stkNode, spNode, accNode, downNode, forNode}

	for _, bn := range baseRets {
		brb, ok := bn.Value.(*parser.ReturnBlock)
		if !ok || len(brb.Value) != 1 || brb.Value[0] == nil {
			return false
		}
		baseVal := cloneExpr(brb.Value[0])
		replaceBaseReturnWithStack(bn, forNode, accVB, downVB, baseVal, retType)
	}
	replaceRecReturnWithStack(forNode, recRet, fb, op, other, call, stkVB, spVB, retType, stkElemType)
	parser.RebuildBlockIndex(fnNode)
	return true
}

func typeSysGetBool() typeSys.Type {
	return typeSys.GetSystemType("bool")
}

func makeIdentityExpr(op string, t typeSys.Type) *parser.Expression {
	e := &parser.Expression{Type: t}
	if op == "*" {
		e.Num = 1
	} else {
		e.Num = 0
	}
	return e
}

func makeAccRef(acc *parser.VarBlock, t typeSys.Type) *parser.Expression {
	vb := &parser.VarBlock{Name: acc.Name, Type: t, IsDefine: false}
	vb.Define = parser.FindResult{Value: acc, Type: parser.FindTypeVar, Node: &parser.Node{Value: acc}}
	return &parser.Expression{Var: vb, Type: t}
}

func makeBinOp(op string, l, r *parser.Expression, t typeSys.Type) *parser.Expression {
	e := &parser.Expression{Separator: op, Left: l, Right: r, Type: t}
	if l != nil { l.Father = e }
	if r != nil { r.Father = e }
	return e
}

func replaceRecReturnWithIter(forNode, retNode *parser.Node, fb *parser.FuncBlock, op string, other *parser.Expression, call *parser.CallBlock, acc *parser.VarBlock, retType typeSys.Type) {
	parent := retNode.Father
	if parent == nil { parent = forNode }
	idx := -1
	for i, c := range parent.Children {
		if c == retNode { idx = i; break }
	}
	if idx < 0 { return }
	accRef := makeAccRef(acc, retType)
	k := cloneExpr(other)
	accAssign := &parser.VarBlock{Name: acc.Name, IsDefine: false, Type: retType, Value: makeBinOp(op, accRef, k, retType)}
	accAssign.Define = parser.FindResult{Value: acc, Type: parser.FindTypeVar, Node: &parser.Node{Value: acc}}
	assignNodes := []*parser.Node{{Value: accAssign, Father: parent}}
	for i, a := range fb.Args {
		if i >= len(call.Args) || call.Args[i] == nil || call.Args[i].Value == nil { continue }
		argExpr := cloneExpr(call.Args[i].Value)
		paramName := a.Name.First()
		if isSimpleVarRef(argExpr, paramName) { continue }
		assign := makeAssignNode(a, argExpr)
		assign.Father = parent
		assignNodes = append(assignNodes, assign)
	}
	contNode := &parser.Node{Value: &parser.ContinueBlock{Level: 1}, Father: parent}
	newChildren := []*parser.Node{}
	newChildren = append(newChildren, parent.Children[:idx]...)
	newChildren = append(newChildren, assignNodes...)
	newChildren = append(newChildren, contNode)
	newChildren = append(newChildren, parent.Children[idx+1:]...)
	parent.Children = newChildren
}

// --- stack helpers ---

func findDepthParam(fb *parser.FuncBlock, call *parser.CallBlock) (*parser.ArgBlock, *parser.Expression) {
	for i, a := range fb.Args {
		if i >= len(call.Args) || call.Args[i] == nil || call.Args[i].Value == nil || a == nil || a.Name == nil { continue }
		argExpr := call.Args[i].Value
		pname := a.Name.First()
		if isSimpleStep(argExpr, pname) {
			// 深度上界用原参数值
			ref := &parser.VarBlock{Name: a.Name, IsDefine: false, Type: a.Type}
			ref.Define = parser.FindResult{Value: a, Path: []any{a}, Type: parser.FindTypeArg, Node: &parser.Node{Value: a}}
			return a, &parser.Expression{Var: ref, Type: a.Type}
		}
	}
	// fallback: 第一个 int 参数
	for _, a := range fb.Args {
		if a != nil && a.Type != nil && a.Type.Kind() == "int" {
			ref := &parser.VarBlock{Name: a.Name, IsDefine: false, Type: a.Type}
			ref.Define = parser.FindResult{Value: a, Path: []any{a}, Type: parser.FindTypeArg, Node: &parser.Node{Value: a}}
			return a, &parser.Expression{Var: ref, Type: a.Type}
		}
	}
	return nil, nil
}

func isSimpleStep(e *parser.Expression, pname string) bool {
	if e == nil || e.Separator != "+" && e.Separator != "-" { return false }
	if e.Left != nil && isSimpleVarRef(e.Left, pname) && e.Right != nil && e.Right.IsConst() { return true }
	if e.Right != nil && isSimpleVarRef(e.Right, pname) && e.Left != nil && e.Left.IsConst() && e.Separator == "+" { return true }
	return false
}

func makeAddOneExpr(depth *parser.Expression) *parser.Expression {
	one := &parser.Expression{Num: 1, Type: typeSys.GetSystemType("int")}
	return makeBinOp("+", cloneExpr(depth), one, typeSys.GetSystemType("int"))
}

func makeMakeListExpr(elemType typeSys.Type, lenExpr *parser.Expression) *parser.Expression {
	lt := typeSys.NewList(elemType)
	call := &parser.CallBlock{Name: parser.Name{{Name: "make"}}}
	// args[0]=type placeholder, args[1]=len
	call.Args = []*parser.ArgBlock{{Value: &parser.Expression{Type: elemType}}, {Value: lenExpr}}
	call.NewType = lt
	exp := &parser.Expression{Call: call, Type: lt}
	return exp
}

func makeVarRef(vb *parser.VarBlock, t typeSys.Type) *parser.Expression {
	ref := &parser.VarBlock{Name: vb.Name, IsDefine: false, Type: t}
	ref.Define = parser.FindResult{Value: vb, Type: parser.FindTypeVar, Node: &parser.Node{Value: vb}}
	return &parser.Expression{Var: ref, Type: t}
}

func makeAssignVar(vb *parser.VarBlock, val *parser.Expression, t typeSys.Type) *parser.Node {
	a := &parser.VarBlock{Name: vb.Name, IsDefine: false, Type: t, Value: val}
	a.Define = parser.FindResult{Value: vb, Type: parser.FindTypeVar, Node: &parser.Node{Value: vb}}
	return &parser.Node{Value: a}
}

func makeIndexExpr(listVB *parser.VarBlock, idx *parser.Expression, elemType, listType typeSys.Type) *parser.Expression {
	base := makeVarRef(listVB, listType)
	e := &parser.Expression{Separator: "[]", Right: base, Index: [3]*parser.Expression{idx, nil, nil}, Type: elemType}
	base.Father = e
	idx.Father = e
	return e
}

func makeIndexAssignNode(listVB *parser.VarBlock, idx, val *parser.Expression, elemType, listType typeSys.Type) *parser.Node {
	base := makeVarRef(listVB, listType)
	idxNode := &parser.Expression{Separator: "[]", Right: base, Index: [3]*parser.Expression{cloneExpr(idx), nil, nil}, Type: elemType}
	base.Father = idxNode
	if idxNode.Index[0] != nil { idxNode.Index[0].Father = idxNode }
	e := &parser.Expression{Separator: "[]=", Left: idxNode, Right: val, Type: elemType}
	idxNode.Father = e
	if val != nil { val.Father = e }
	return &parser.Node{Value: e}
}

func makeUnwindNode(forNode *parser.Node, accVB, stkVB, spVB, downVB *parser.VarBlock, op string, selfOnLeft bool, retType, stkElemType typeSys.Type) *parser.Node {
	stkType := typeSys.NewList(stkElemType)
	intT := typeSys.GetSystemType("int")
	// if __sp == 0 { ret __acc }
	spRef := makeVarRef(spVB, intT)
	zero := &parser.Expression{Num: 0, Type: intT}
	condSpZero := makeBinOp("==", spRef, zero, typeSysGetBool())
	retAcc := &parser.Node{Value: &parser.ReturnBlock{Value: []*parser.Expression{makeVarRef(accVB, retType)}}}

	// __sp = __sp - 1
	spDec := makeAssignVar(spVB, makeBinOp("-", makeVarRef(spVB, intT), &parser.Expression{Num: 1, Type: intT}, intT), intT)
	// __acc = stk[sp] op acc  or  acc op stk[sp]
	stkVal := makeIndexExpr(stkVB, makeVarRef(spVB, intT), stkElemType, stkType)
	var accNew *parser.Expression
	if selfOnLeft {
		accNew = makeBinOp(op, makeVarRef(accVB, retType), stkVal, retType)
	} else {
		accNew = makeBinOp(op, stkVal, makeVarRef(accVB, retType), retType)
	}
	accSet := makeAssignVar(accVB, accNew, retType)
	cont := &parser.Node{Value: &parser.ContinueBlock{Level: 1}}

	// inner if: sp==0 ret acc else { sp--; acc=...; continue }
	innerIf := &parser.IfBlock{Condition: condSpZero}
	innerNode := &parser.Node{Value: innerIf}
	retAcc.Father = innerNode
	innerNode.Children = []*parser.Node{retAcc}
	elseBlk := &parser.ElseBlock{}
	elseNode := &parser.Node{Value: elseBlk, Father: innerNode}
	spDec.Father = elseNode; accSet.Father = elseNode; cont.Father = elseNode
	elseNode.Children = []*parser.Node{spDec, accSet, cont}
	innerIf.Else = true; innerIf.ElseBlock = elseNode

	// outer if: !__down { ... }
	notDown := &parser.Expression{Separator: "!", Right: makeVarRef(downVB, typeSysGetBool()), Type: typeSysGetBool()}
	if notDown.Right != nil { notDown.Right.Father = notDown }
	outerIf := &parser.IfBlock{Condition: notDown}
	outerNode := &parser.Node{Value: outerIf, Father: forNode}
	innerNode.Father = outerNode
	outerNode.Children = []*parser.Node{innerNode}
	return outerNode
}

func replaceBaseReturnWithStack(retNode, forNode *parser.Node, accVB, downVB *parser.VarBlock, baseVal *parser.Expression, retType typeSys.Type) {
	parent := retNode.Father
	if parent == nil { parent = forNode }
	idx := -1
	for i, c := range parent.Children { if c == retNode { idx = i; break } }
	if idx < 0 { return }
	// if down { acc = B; down = false; continue } else { ret acc }
	setAcc := makeAssignVar(accVB, baseVal, retType)
	setDown := makeAssignVar(downVB, &parser.Expression{Bool: false, ConstBool: true, Type: typeSysGetBool()}, typeSysGetBool())
	cont := &parser.Node{Value: &parser.ContinueBlock{Level: 1}}
	retAcc := &parser.Node{Value: &parser.ReturnBlock{Value: []*parser.Expression{makeVarRef(accVB, retType)}}}

	innerIf := &parser.IfBlock{Condition: makeVarRef(downVB, typeSysGetBool())}
	innerNode := &parser.Node{Value: innerIf, Father: parent}
	setAcc.Father = innerNode; setDown.Father = innerNode; cont.Father = innerNode
	innerNode.Children = []*parser.Node{setAcc, setDown, cont}
	elseBlk := &parser.ElseBlock{}
	elseNode := &parser.Node{Value: elseBlk, Father: innerNode}
	retAcc.Father = elseNode
	elseNode.Children = []*parser.Node{retAcc}
	innerIf.Else = true; innerIf.ElseBlock = elseNode

	newChildren := []*parser.Node{}
	newChildren = append(newChildren, parent.Children[:idx]...)
	newChildren = append(newChildren, innerNode)
	newChildren = append(newChildren, parent.Children[idx+1:]...)
	parent.Children = newChildren
}

func replaceRecReturnWithStack(forNode, retNode *parser.Node, fb *parser.FuncBlock, op string, other *parser.Expression, call *parser.CallBlock, stkVB, spVB *parser.VarBlock, retType, stkElemType typeSys.Type) {
	parent := retNode.Father
	if parent == nil { parent = forNode }
	idx := -1
	for i, c := range parent.Children { if c == retNode { idx = i; break } }
	if idx < 0 { return }
	stkType := typeSys.NewList(stkElemType)
	intT := typeSys.GetSystemType("int")
	// stk[sp] = K; sp = sp+1; p=args; continue
	idxExpr := makeVarRef(spVB, intT)
	setStk := makeIndexAssignNode(stkVB, idxExpr, cloneExpr(other), stkElemType, stkType)
	spInc := makeAssignVar(spVB, makeBinOp("+", makeVarRef(spVB, intT), &parser.Expression{Num: 1, Type: intT}, intT), intT)
	assignNodes := []*parser.Node{setStk, spInc}
	for i, a := range fb.Args {
		if i >= len(call.Args) || call.Args[i] == nil || call.Args[i].Value == nil { continue }
		argExpr := cloneExpr(call.Args[i].Value)
		paramName := a.Name.First()
		if isSimpleVarRef(argExpr, paramName) { continue }
		assign := makeAssignNode(a, argExpr)
		assign.Father = parent
		assignNodes = append(assignNodes, assign)
	}
	cont := &parser.Node{Value: &parser.ContinueBlock{Level: 1}, Father: parent}
	assignNodes = append(assignNodes, cont)
	for _, n := range assignNodes { n.Father = parent }

	newChildren := []*parser.Node{}
	newChildren = append(newChildren, parent.Children[:idx]...)
	newChildren = append(newChildren, assignNodes...)
	newChildren = append(newChildren, parent.Children[idx+1:]...)
	parent.Children = newChildren
}


func matchLinearRecExpr(e *parser.Expression, fb *parser.FuncBlock) (*parser.CallBlock, string, *parser.Expression, bool, bool) {
	if e == nil || e.Separator == "" {
		return nil, "", nil, false, false
	}
	// left is selfCall?
	if e.Left != nil && e.Left.Call != nil && e.Left.Separator == "" && selfTailCallExpr(e.Left, fb) != nil {
		// 确认右侧无自调用
		calls := []*parser.CallBlock{}
		collectSelfCallsExpr(e.Right, fb, &calls)
		if len(calls) == 0 {
			return e.Left.Call, e.Separator, e.Right, true, true
		}
	}
	if e.Right != nil && e.Right.Call != nil && e.Right.Separator == "" && selfTailCallExpr(e.Right, fb) != nil {
		calls := []*parser.CallBlock{}
		collectSelfCallsExpr(e.Left, fb, &calls)
		if len(calls) == 0 {
			return e.Right.Call, e.Separator, e.Left, false, true
		}
	}
	return nil, "", nil, false, false
}


func isPureExprForRec(e *parser.Expression, fb *parser.FuncBlock) bool {
	if e == nil {
		return true
	}
	if e.Call != nil {
		if !isSelfCall(e.Call, fb) {
			return false
		}
		for _, a := range e.Call.Args {
			if a != nil && !isPureExprForRec(a.Value, fb) {
				return false
			}
		}
		return true
	}
	if e.Var != nil {
		if e.Var.Value != nil {
			return false
		}
		return true
	}
	if e.Separator == "++" || e.Separator == "--" || e.Separator == "=" || strings.HasSuffix(e.Separator, "=") {
		return false
	}
	if !isPureExprForRec(e.Left, fb) || !isPureExprForRec(e.Right, fb) {
		return false
	}
	for _, ix := range e.Index {
		if !isPureExprForRec(ix, fb) {
			return false
		}
	}
	for _, le := range e.ListElems {
		if !isPureExprForRec(le, fb) {
			return false
		}
	}
	for _, me := range e.MapElems {
		if !isPureExprForRec(me.Key, fb) || !isPureExprForRec(me.Value, fb) {
			return false
		}
	}
	return true
}

func isSelfCall(call *parser.CallBlock, fb *parser.FuncBlock) bool {
	if call == nil || fb == nil {
		return false
	}
	if call.Func == fb {
		return true
	}
	return call.Func != nil && fb.Name != nil && call.Func.Name.String() == fb.Name.String() && call.Func.Class == fb.Class
}

// rewriteMultiCallRecurrence: 固定数目自调用的线性递推，改为 bottom-up 多变量/缓冲迭代。
// 形态：单整型参数 n，ret 为纯表达式且含 k 个自调用 f(n-c_i)，c_i 为正整数常量。
// 生成：基例 + buf[0..m-1] + for i=m..n { buf[i%m]=subst(expr,i) } + ret buf[n%m]
func rewriteFibLike(fnNode *parser.Node, fb *parser.FuncBlock, recRet *parser.Node, baseRets []*parser.Node) bool {
	if len(fb.Args) != 1 || len(fb.Return) != 1 { return false }
	arg := fb.Args[0]
	if arg == nil || arg.Name == nil || arg.Name.Length() != 1 || arg.Type == nil { return false }
	retType := fb.Return[0]
	if retType == nil { return false }
	rb, ok := recRet.Value.(*parser.ReturnBlock)
	if !ok || len(rb.Value) != 1 || rb.Value[0] == nil { return false }
	expr := rb.Value[0]
	if !isPureExprForRec(expr, fb) { return false }

	calls := []*parser.CallBlock{}
	collectSelfCallsExpr(expr, fb, &calls)
	if len(calls) < 2 { return false }

	// 每个自调用必须是 f(n-c)
	maxOff := 0
	for _, c := range calls {
		off, ok := simpleSelfCallOffsetAny(c, fb, arg.Name.First())
		if !ok || off <= 0 { return false }
		if off > maxOff { maxOff = off }
	}
	if maxOff <= 0 || maxOff > 64 { return false }

	// 基例 0..maxOff-1
	bases, ok := detectRecBases(fnNode, fb, arg, maxOff)
	if !ok { return false }

	intT := retType
	boolT := typeSysGetBool()
	nRef := func() *parser.Expression { return makeParamRef(arg) }
	mkInt := func(v int64) *parser.Expression { return &parser.Expression{Num: float64(v), Type: intT} }

	nodes := []*parser.Node{}
	// 基例：若 base[k]==k，则可合并为 if n <= m-1 { ret n }
	identity := true
	for k := 0; k < maxOff; k++ {
		b := bases[k]
		if b == nil || !b.IsConst() || int64(b.Num) != int64(k) {
			identity = false
			break
		}
	}
	if identity {
		condBase := makeBinOp("<=", nRef(), mkInt(int64(maxOff-1)), boolT)
		ifB := &parser.IfBlock{Condition: condBase}
		nB := &parser.Node{Value: ifB, Father: fnNode}
		nB.Children = []*parser.Node{{Value: &parser.ReturnBlock{Value: []*parser.Expression{nRef()}}, Father: nB}}
		nodes = append(nodes, nB)
	} else {
		condNeg := makeBinOp("<", nRef(), mkInt(0), boolT)
		ifNeg := &parser.IfBlock{Condition: condNeg}
		nNeg := &parser.Node{Value: ifNeg, Father: fnNode}
		nNeg.Children = []*parser.Node{{Value: &parser.ReturnBlock{Value: []*parser.Expression{cloneExpr(bases[0])}}, Father: nNeg}}
		nodes = append(nodes, nNeg)
		for k := 0; k < maxOff; k++ {
			condK := makeBinOp("==", nRef(), mkInt(int64(k)), boolT)
			ifK := &parser.IfBlock{Condition: condK}
			nK := &parser.Node{Value: ifK, Father: fnNode}
			nK.Children = []*parser.Node{{Value: &parser.ReturnBlock{Value: []*parser.Expression{cloneExpr(bases[k])}}, Father: nK}}
			nodes = append(nodes, nK)
		}
	}

	// buf = [base0,...,base_{m-1}]
	// 标量多变量迭代：r[k] = f(k), k=0..m-1；循环中计算 f(i) 并旋转
	rVars := make([]*parser.VarBlock, maxOff)
	for k := 0; k < maxOff; k++ {
		rv := &parser.VarBlock{Name: parser.Name{{Name: fmt.Sprintf("__r%d", k)}}, IsDefine: true, Type: intT, Value: cloneExpr(bases[k])}
		rv.Define = parser.FindResult{Value: rv, Type: parser.FindTypeVar, Node: &parser.Node{Value: rv}}
		rVars[k] = rv
		nodes = append(nodes, &parser.Node{Value: rv, Father: fnNode})
	}
	iVB := &parser.VarBlock{Name: parser.Name{{Name: "__i"}}, IsDefine: true, Type: intT, Value: mkInt(int64(maxOff))}
	iVB.Define = parser.FindResult{Value: iVB, Type: parser.FindTypeVar, Node: &parser.Node{Value: iVB}}
	nodes = append(nodes, &parser.Node{Value: iVB, Father: fnNode})

	forCond := makeBinOp("<=", makeVarRef(iVB, intT), nRef(), boolT)
	forBlock := &parser.ForBlock{Condition: forCond}
	forNode := &parser.Node{Value: forBlock, Father: fnNode}

	valVB := &parser.VarBlock{Name: parser.Name{{Name: "__v"}}, IsDefine: true, Type: intT, Value: mkInt(0)}
	valVB.Define = parser.FindResult{Value: valVB, Type: parser.FindTypeVar, Node: &parser.Node{Value: valVB}}
	nodes = append(nodes, &parser.Node{Value: valVB, Father: fnNode})

	valExpr := substRecCallsVars(cloneExpr(expr), fb, arg, rVars, maxOff, intT)
	valAsn := makeAssignVar(valVB, valExpr, intT)
	valAsn.Father = forNode
	body := []*parser.Node{valAsn}
	// 旋转: r0=r1, ..., r[m-2]=r[m-1], r[m-1]=__v
	for k := 0; k < maxOff-1; k++ {
		asn := makeAssignVar(rVars[k], makeVarRef(rVars[k+1], intT), intT)
		asn.Father = forNode
		body = append(body, asn)
	}
	lastAsn := makeAssignVar(rVars[maxOff-1], makeVarRef(valVB, intT), intT)
	lastAsn.Father = forNode
	iInc := makeAssignVar(iVB, makeBinOp("+", makeVarRef(iVB, intT), mkInt(1), intT), intT)
	iInc.Father = forNode
	body = append(body, lastAsn, iInc)
	forNode.Children = body

	retNode := &parser.Node{Value: &parser.ReturnBlock{Value: []*parser.Expression{makeVarRef(rVars[maxOff-1], intT)}}, Father: fnNode}
	nodes = append(nodes, forNode, retNode)
	fnNode.Children = nodes
	parser.RebuildBlockIndex(fnNode)
	return true
}

func simpleSelfCallOffsetAny(call *parser.CallBlock, fb *parser.FuncBlock, param string) (int, bool) {
	if call == nil { return 0, false }
	if call.Func != fb && !(call.Func != nil && fb.Name != nil && call.Func.Name.String() == fb.Name.String() && call.Func.Class == fb.Class) {
		return 0, false
	}
	if len(call.Args) != 1 || call.Args[0] == nil || call.Args[0].Value == nil { return 0, false }
	return constSubOffset(call.Args[0].Value, param)
}

func substRecCallsVars(e *parser.Expression, fb *parser.FuncBlock, arg *parser.ArgBlock, rVars []*parser.VarBlock, m int, intT typeSys.Type) *parser.Expression {
	if e == nil { return nil }
	if e.Separator == "" && e.Call != nil {
		if off, ok := simpleSelfCallOffsetAny(e.Call, fb, arg.Name.First()); ok {
			idx := m - off
			if idx >= 0 && idx < len(rVars) {
				return makeVarRef(rVars[idx], intT)
			}
		}
		ne := cloneExpr(e)
		for _, a := range ne.Call.Args {
			if a != nil { a.Value = substRecCallsVars(a.Value, fb, arg, rVars, m, intT) }
		}
		return ne
	}
	ne := cloneExpr(e)
	if ne.Var != nil && ne.Var.Value != nil { ne.Var.Value = substRecCallsVars(ne.Var.Value, fb, arg, rVars, m, intT) }
	ne.Left = substRecCallsVars(ne.Left, fb, arg, rVars, m, intT)
	ne.Right = substRecCallsVars(ne.Right, fb, arg, rVars, m, intT)
	for i, ix := range ne.Index { ne.Index[i] = substRecCallsVars(ix, fb, arg, rVars, m, intT) }
	for i, le := range ne.ListElems { ne.ListElems[i] = substRecCallsVars(le, fb, arg, rVars, m, intT) }
	for i := range ne.MapElems { ne.MapElems[i].Key = substRecCallsVars(ne.MapElems[i].Key, fb, arg, rVars, m, intT); ne.MapElems[i].Value = substRecCallsVars(ne.MapElems[i].Value, fb, arg, rVars, m, intT) }
	return ne
}

func substRecCalls(e *parser.Expression, fb *parser.FuncBlock, arg *parser.ArgBlock, iVB, bufVB *parser.VarBlock, m int, intT, bufType typeSys.Type) *parser.Expression {
	if e == nil { return nil }
	if e.Separator == "" && e.Call != nil {
		if off, ok := simpleSelfCallOffsetAny(e.Call, fb, arg.Name.First()); ok {
			// buf[(i-off) % m]
			offExpr := &parser.Expression{Num: float64(off), Type: intT}
			idx := makeBinOp("-", makeVarRef(iVB, intT), offExpr, intT)
			mod := makeBinOp("%", idx, &parser.Expression{Num: float64(m), Type: intT}, intT)
			return makeIndexExpr(bufVB, mod, intT, bufType)
		}
		// 非自调用：递归处理参数
		ne := cloneExpr(e)
		for _, a := range ne.Call.Args {
			if a != nil { a.Value = substRecCalls(a.Value, fb, arg, iVB, bufVB, m, intT, bufType) }
		}
		return ne
	}
	ne := cloneExpr(e)
	if ne.Var != nil && ne.Var.Value != nil { ne.Var.Value = substRecCalls(ne.Var.Value, fb, arg, iVB, bufVB, m, intT, bufType) }
	ne.Left = substRecCalls(ne.Left, fb, arg, iVB, bufVB, m, intT, bufType)
	ne.Right = substRecCalls(ne.Right, fb, arg, iVB, bufVB, m, intT, bufType)
	for i, ix := range ne.Index { ne.Index[i] = substRecCalls(ix, fb, arg, iVB, bufVB, m, intT, bufType) }
	for _, le := range ne.ListElems { _ = le }
	for _, me := range ne.MapElems { me.Key = substRecCalls(me.Key, fb, arg, iVB, bufVB, m, intT, bufType); me.Value = substRecCalls(me.Value, fb, arg, iVB, bufVB, m, intT, bufType) }
	return ne
}

func detectRecBases(fnNode *parser.Node, fb *parser.FuncBlock, arg *parser.ArgBlock, m int) ([]*parser.Expression, bool) {
	bases := make([]*parser.Expression, m)
	filled := make([]bool, m)
	pname := arg.Name.First()
	for _, c := range fnNode.Children {
		ifb, ok := c.Value.(*parser.IfBlock)
		if !ok || ifb == nil || ifb.Condition == nil { continue }
		ret := singleReturnExpr(c.Children)
		if ret == nil { continue }
		cond := ifb.Condition
		// n <= K  -> covers 0..K
		if (cond.Separator == "<=" || cond.Separator == "<") && isSimpleVarRef(cond.Left, pname) && cond.Right != nil && cond.Right.IsConst() {
			k := int(cond.Right.Num)
			if cond.Separator == "<" { k = k - 1 }
			if k >= 0 {
				for i := 0; i <= k && i < m; i++ {
					if filled[i] { continue }
					if isSimpleVarRef(ret, pname) {
						bases[i] = &parser.Expression{Num: float64(i), Type: arg.Type}
					} else if ret.IsConst() {
						bases[i] = cloneExpr(ret)
					} else if isPureExpr(ret) {
						bases[i] = substParam(cloneExpr(ret), pname, &parser.Expression{Num: float64(i), Type: arg.Type})
					} else {
						return nil, false
					}
					filled[i] = true
				}
				continue
			}
		}
		// n == K
		if cond.Separator == "==" && isSimpleVarRef(cond.Left, pname) && cond.Right != nil && cond.Right.IsConst() {
			k := int(cond.Right.Num)
			if k >= 0 && k < m && !filled[k] {
				if ret.IsConst() {
					bases[k] = cloneExpr(ret); filled[k] = true
				} else if isSimpleVarRef(ret, pname) {
					bases[k] = &parser.Expression{Num: float64(k), Type: arg.Type}; filled[k] = true
				} else if isPureExpr(ret) {
					bases[k] = substParam(cloneExpr(ret), pname, &parser.Expression{Num: float64(k), Type: arg.Type}); filled[k] = true
				}
			}
		}
		if cond.Separator == "==" && cond.Left != nil && cond.Left.IsConst() && isSimpleVarRef(cond.Right, pname) {
			k := int(cond.Left.Num)
			if k >= 0 && k < m && !filled[k] {
				if ret.IsConst() {
					bases[k] = cloneExpr(ret); filled[k] = true
				} else if isSimpleVarRef(ret, pname) {
					bases[k] = &parser.Expression{Num: float64(k), Type: arg.Type}; filled[k] = true
				} else if isPureExpr(ret) {
					bases[k] = substParam(cloneExpr(ret), pname, &parser.Expression{Num: float64(k), Type: arg.Type}); filled[k] = true
				}
			}
		}
	}
	for i := 0; i < m; i++ { if !filled[i] { return nil, false } }
	return bases, true
}

func singleReturnExpr(children []*parser.Node) *parser.Expression {
	if len(children) != 1 { return nil }
	rb, ok := children[0].Value.(*parser.ReturnBlock)
	if !ok || rb == nil || len(rb.Value) != 1 { return nil }
	return rb.Value[0]
}

func makeParamRef(arg *parser.ArgBlock) *parser.Expression {
	ref := &parser.VarBlock{Name: arg.Name, IsDefine: false, Type: arg.Type}
	ref.Define = parser.FindResult{Value: arg, Path: []any{arg}, Type: parser.FindTypeArg, Node: &parser.Node{Value: arg}}
	return &parser.Expression{Var: ref, Type: arg.Type}
}

func constSubOffset(e *parser.Expression, param string) (int, bool) {
	if e == nil { return 0, false }
	if e.Separator == "-" && e.Left != nil && e.Right != nil {
		if isSimpleVarRef(e.Left, param) && e.Right.IsConst() {
			return int(e.Right.Num), true
		}
	}
	return 0, false
}
