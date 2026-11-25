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
		if len(calls) != 1 {
			return false
		}
		// 必须不是尾自调用（尾调用由 TCO 处理）
		if selfTailCallExpr(rb.Value[0], fb) != nil {
			return false
		}
		recRets = append(recRets, rn)
	}
	if len(recRets) != 1 || len(baseRets) < 1 {
		return false
	}
	// 尝试改写单个线性递归 return
	if !rewriteLinearRecReturn(fnNode, fb, recRets[0], baseRets) {
		return false
	}
	return true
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
