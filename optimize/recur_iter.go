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
	if op != "+" && op != "*" {
		return false
	}
	retType := fb.Return[0]
	if retType == nil {
		return false
	}

	// acc 变量
	accName := parser.Name{{Name: "__acc"}}
	accVB := &parser.VarBlock{Name: accName, IsDefine: true, Type: retType}
	accVB.Value = makeIdentityExpr(op, retType)
	accVB.Define = parser.FindResult{Value: accVB, Type: parser.FindTypeVar}

	// 构造 for 循环
	forBlock := &parser.ForBlock{Condition: &parser.Expression{Bool: true, Type: typeSysGetBool()}}
	forNode := &parser.Node{Value: forBlock, Father: fnNode}

	// acc 定义节点放在 for 前
	accNode := &parser.Node{Value: accVB, Father: fnNode}

	// 移动函数体到 for
	for _, c := range fnNode.Children {
		c.Father = forNode
		forNode.Children = append(forNode.Children, c)
	}
	fnNode.Children = []*parser.Node{accNode, forNode}

	// 改写 base returns: ret B => ret acc op B
	for _, bn := range baseRets {
		brb, ok := bn.Value.(*parser.ReturnBlock)
		if !ok || len(brb.Value) != 1 || brb.Value[0] == nil {
			return false
		}
		baseVal := cloneExpr(brb.Value[0])
		accRef := makeAccRef(accVB, retType)
		brb.Value[0] = makeBinOp(op, accRef, baseVal, retType)
	}

	// 改写 recursive return: acc = acc op K; p=args; continue
	replaceRecReturnWithIter(forNode, recRet, fb, op, other, call, accVB, retType)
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
	if l != nil {
		l.Father = e
	}
	if r != nil {
		r.Father = e
	}
	return e
}

func replaceRecReturnWithIter(forNode, retNode *parser.Node, fb *parser.FuncBlock, op string, other *parser.Expression, call *parser.CallBlock, acc *parser.VarBlock, retType typeSys.Type) {
	parent := retNode.Father
	if parent == nil {
		parent = forNode
	}
	idx := -1
	for i, c := range parent.Children {
		if c == retNode {
			idx = i
			break
		}
	}
	if idx < 0 {
		return
	}
	// acc = acc op K
	accRef := makeAccRef(acc, retType)
	k := cloneExpr(other)
	accAssign := &parser.VarBlock{Name: acc.Name, IsDefine: false, Type: retType, Value: makeBinOp(op, accRef, k, retType)}
	accAssign.Define = parser.FindResult{Value: acc, Type: parser.FindTypeVar, Node: &parser.Node{Value: acc}}
	accAssignNode := &parser.Node{Value: accAssign, Father: parent}

	// 参数更新
	assignNodes := []*parser.Node{accAssignNode}
	for i, a := range fb.Args {
		if i >= len(call.Args) || call.Args[i] == nil || call.Args[i].Value == nil {
			continue
		}
		argExpr := cloneExpr(call.Args[i].Value)
		paramName := a.Name.First()
		if isSimpleVarRef(argExpr, paramName) {
			continue
		}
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
