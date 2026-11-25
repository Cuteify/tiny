package optimize

import (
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
		if len(calls) == 2 {
			rec2Rets = append(rec2Rets, rn)
			continue
		}
		return false
	}
	if len(recRets) == 1 && len(rec2Rets) == 0 && len(baseRets) >= 1 {
		if !rewriteLinearRecReturn(fnNode, fb, recRets[0], baseRets) {
			return false
		}
		return true
	}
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
	call, op, other, selfOnLeft, ok := matchLinearRecExpr(e, fb)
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
	// +/*: O(1) 累积；其他二元运算: 显式栈展开
	if op == "+" || op == "*" {
		return rewriteLinearRecAcc(fnNode, fb, recRet, baseRets, call, op, other, retType)
	}
	return rewriteLinearRecStack(fnNode, fb, recRet, baseRets, call, op, other, selfOnLeft, retType)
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


// rewriteFibLike: 处理 fib(n-1)+fib(n-2) 形态的双自调用递归，改为 bottom-up 迭代。
// 保守：单 int 参数、两个自调用为 f(n-c1)+f(n-c2)、c1,c2 为正整数常量、
// 基例为 n<=k 返回 n 或返回常量。
func rewriteFibLike(fnNode *parser.Node, fb *parser.FuncBlock, recRet *parser.Node, baseRets []*parser.Node) bool {
	if len(fb.Args) != 1 || len(fb.Return) != 1 {
		return false
	}
	arg := fb.Args[0]
	if arg == nil || arg.Name == nil || arg.Name.Length() != 1 || arg.Type == nil {
		return false
	}
	if arg.Type.Kind() != "int" && arg.Type.Kind() != "uint" && arg.Type.Kind() != "int64" {
		// 允许常见整数类型
	}
	retType := fb.Return[0]
	if retType == nil { return false }

	rb, ok := recRet.Value.(*parser.ReturnBlock)
	if !ok || len(rb.Value) != 1 || rb.Value[0] == nil { return false }
	e := rb.Value[0]
	if e.Separator != "+" { return false }
	calls := []*parser.CallBlock{}
	collectSelfCallsExpr(e, fb, &calls)
	if len(calls) != 2 { return false }
	// 两个调用必须分别是 left/right 的直接子调用
	c1, off1, ok1 := simpleSelfCallOffset(e.Left, fb, arg.Name.First())
	c2, off2, ok2 := simpleSelfCallOffset(e.Right, fb, arg.Name.First())
	if !ok1 || !ok2 { return false }
	_ = c1; _ = c2
	if off1 <= 0 || off2 <= 0 { return false }
	// 规范为 off1 < off2
	if off1 > off2 { off1, off2 = off2, off1 }
	if off1 != 1 || off2 != 2 {
		// 目前只处理经典 fib(n-1)+fib(n-2)
		return false
	}

	// 基例：找 if n<=1 ret n / if n<2 ret n / if n==0 ret 0; if n==1 ret 1
	base0, base1, ok := detectFibBases(fnNode, fb, arg)
	if !ok { return false }

	// 生成迭代：if n<=0 ret base0; if n==1 ret base1; a=base0; b=base1; i=2; for i<=n { c=a+b; a=b; b=c; i=i+1 } ret b
	intT := retType
	nRef := func() *parser.Expression { return makeParamRef(arg) }
	mkInt := func(v int64) *parser.Expression { return &parser.Expression{Num: float64(v), Type: intT} }

	// if n <= 0 { ret base0 }
	cond0 := makeBinOp("<=", nRef(), mkInt(0), typeSysGetBool())
	if0 := &parser.IfBlock{Condition: cond0}
	n0 := &parser.Node{Value: if0}
	n0.Children = []*parser.Node{{Value: &parser.ReturnBlock{Value: []*parser.Expression{cloneExpr(base0)}}, Father: n0}}

	// if n == 1 { ret base1 }
	cond1 := makeBinOp("==", nRef(), mkInt(1), typeSysGetBool())
	if1 := &parser.IfBlock{Condition: cond1}
	n1 := &parser.Node{Value: if1}
	n1.Children = []*parser.Node{{Value: &parser.ReturnBlock{Value: []*parser.Expression{cloneExpr(base1)}}, Father: n1}}

	aVB := &parser.VarBlock{Name: parser.Name{{Name: "__a"}}, IsDefine: true, Type: intT, Value: cloneExpr(base0)}
	aVB.Define = parser.FindResult{Value: aVB, Type: parser.FindTypeVar, Node: &parser.Node{Value: aVB}}
	bVB := &parser.VarBlock{Name: parser.Name{{Name: "__b"}}, IsDefine: true, Type: intT, Value: cloneExpr(base1)}
	bVB.Define = parser.FindResult{Value: bVB, Type: parser.FindTypeVar, Node: &parser.Node{Value: bVB}}
	iVB := &parser.VarBlock{Name: parser.Name{{Name: "__i"}}, IsDefine: true, Type: intT, Value: mkInt(2)}
	iVB.Define = parser.FindResult{Value: iVB, Type: parser.FindTypeVar, Node: &parser.Node{Value: iVB}}
	cVB := &parser.VarBlock{Name: parser.Name{{Name: "__c"}}, IsDefine: false, Type: intT}
	cVB.Define = parser.FindResult{Value: cVB, Type: parser.FindTypeVar, Node: &parser.Node{Value: cVB}}

	// for i <= n { c=a+b; a=b; b=c; i=i+1 }
	forCond := makeBinOp("<=", makeVarRef(iVB, intT), nRef(), typeSysGetBool())
	forBlock := &parser.ForBlock{Condition: forCond}
	forNode := &parser.Node{Value: forBlock}

	// c = a+b  (define c each iter? simpler: define once before loop not needed; use assign after define)
	cDef := &parser.VarBlock{Name: cVB.Name, IsDefine: true, Type: intT, Value: makeBinOp("+", makeVarRef(aVB, intT), makeVarRef(bVB, intT), intT)}
	cDef.Define = parser.FindResult{Value: cDef, Type: parser.FindTypeVar, Node: &parser.Node{Value: cDef}}
	// subsequent iterations need to assign; but defining in loop is fine in CUTE? easier: define before loop and assign inside
	cVB.IsDefine = true
	cVB.Value = mkInt(0)
	cDefNode := &parser.Node{Value: cVB}
	cAssign := makeAssignVar(cVB, makeBinOp("+", makeVarRef(aVB, intT), makeVarRef(bVB, intT), intT), intT)
	aAssign := makeAssignVar(aVB, makeVarRef(bVB, intT), intT)
	bAssign := makeAssignVar(bVB, makeVarRef(cVB, intT), intT)
	iAssign := makeAssignVar(iVB, makeBinOp("+", makeVarRef(iVB, intT), mkInt(1), intT), intT)
	forNode.Children = []*parser.Node{cAssign, aAssign, bAssign, iAssign}
	for _, c := range forNode.Children { c.Father = forNode }

	retB := &parser.Node{Value: &parser.ReturnBlock{Value: []*parser.Expression{makeVarRef(bVB, intT)}}}

	fnNode.Children = []*parser.Node{n0, n1, {Value: aVB}, {Value: bVB}, cDefNode, {Value: iVB}, forNode, retB}
	for _, c := range fnNode.Children { c.Father = fnNode }
	parser.RebuildBlockIndex(fnNode)
	return true
}

func simpleSelfCallOffset(e *parser.Expression, fb *parser.FuncBlock, param string) (*parser.CallBlock, int, bool) {
	if e == nil { return nil, 0, false }
	if e.Separator == "" && e.Call != nil && selfTailCallExpr(e, fb) != nil {
		if len(e.Call.Args) != 1 || e.Call.Args[0] == nil || e.Call.Args[0].Value == nil { return nil, 0, false }
		off, ok := constSubOffset(e.Call.Args[0].Value, param)
		return e.Call, off, ok
	}
	return nil, 0, false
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

func makeParamRef(arg *parser.ArgBlock) *parser.Expression {
	ref := &parser.VarBlock{Name: arg.Name, IsDefine: false, Type: arg.Type}
	ref.Define = parser.FindResult{Value: arg, Path: []any{arg}, Type: parser.FindTypeArg, Node: &parser.Node{Value: arg}}
	return &parser.Expression{Var: ref, Type: arg.Type}
}

func detectFibBases(fnNode *parser.Node, fb *parser.FuncBlock, arg *parser.ArgBlock) (*parser.Expression, *parser.Expression, bool) {
	// 找 base: n<=1 ret n; 或 n==0 ret 0 / n==1 ret 1
	var base0, base1 *parser.Expression
	for _, c := range fnNode.Children {
		ifb, ok := c.Value.(*parser.IfBlock)
		if !ok || ifb == nil || ifb.Condition == nil { continue }
		ret := singleReturnExpr(c.Children)
		if ret == nil { continue }
		cond := ifb.Condition
		// n <= K
		if (cond.Separator == "<=" || cond.Separator == "<") && isSimpleVarRef(cond.Left, arg.Name.First()) && cond.Right != nil && cond.Right.IsConst() {
			k := int(cond.Right.Num)
			if cond.Separator == "<" { k = k - 1 }
			if k >= 1 && isSimpleVarRef(ret, arg.Name.First()) {
				base0 = &parser.Expression{Num: 0, Type: arg.Type}
				base1 = &parser.Expression{Num: 1, Type: arg.Type}
				return base0, base1, true
			}
		}
		// n == K
		if cond.Separator == "==" && isSimpleVarRef(cond.Left, arg.Name.First()) && cond.Right != nil && cond.Right.IsConst() {
			k := int(cond.Right.Num)
			if k == 0 && ret.IsConst() { base0 = cloneExpr(ret) }
			if k == 1 && ret.IsConst() { base1 = cloneExpr(ret) }
		}
		if cond.Separator == "==" && cond.Left != nil && cond.Left.IsConst() && isSimpleVarRef(cond.Right, arg.Name.First()) {
			k := int(cond.Left.Num)
			if k == 0 && ret.IsConst() { base0 = cloneExpr(ret) }
			if k == 1 && ret.IsConst() { base1 = cloneExpr(ret) }
		}
	}
	if base0 != nil && base1 != nil { return base0, base1, true }
	// fallback: 常见 fib(n) n<=1 ret n
	return &parser.Expression{Num: 0, Type: arg.Type}, &parser.Expression{Num: 1, Type: arg.Type}, false
}

func singleReturnExpr(children []*parser.Node) *parser.Expression {
	if len(children) != 1 { return nil }
	rb, ok := children[0].Value.(*parser.ReturnBlock)
	if !ok || rb == nil || len(rb.Value) != 1 { return nil }
	return rb.Value[0]
}
