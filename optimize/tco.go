package optimize

import (
	"cuteify/parser"
	typeSys "cuteify/type"
)

// tailRecursionElim 将尾位置自递归调用改写为循环。
// 形态：fn f(p1..pn){ ... ret f(a1..an) ... } => fn f(p1..pn){ for { ... p1=a1;...;continue ... } }
// 保守：跳过 defer/泛型/匿名/env/方法/可变参/有复杂交叉依赖参数的情况。
func (o *opt) tailRecursionElim(root *parser.Node) {
	var walk func(*parser.Node)
	walk = func(n *parser.Node) {
		if n == nil || n.BuildIgnored {
			return
		}
		if fb, ok := n.Value.(*parser.FuncBlock); ok {
			if o.tcoFunc(n, fb) {
				o.mark()
			}
			// 仍遍历子函数/内部节点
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

func (o *opt) tcoFunc(fnNode *parser.Node, fb *parser.FuncBlock) bool {
	if fb == nil || fnNode == nil {
		return false
	}
	if fb.Name == nil || fb.Name.String() == "main" {
		return false
	}
	if fb.Anon || fb.EnvParam || len(fb.TypeParams) > 0 || fb.Class != nil {
		return false
	}
	if len(fb.BuildFlags) > 0 {
		return false
	}
	if funcHasDefer(fnNode) {
		return false
	}
	// 收集尾自递归 return
	tails := []*parser.Node{}
	collectTailSelfReturns(fnNode, fb, &tails)
	if len(tails) == 0 {
		return false
	}
	// 检查参数交叉依赖；不安全则跳过
	for _, rn := range tails {
		rb := rn.Value.(*parser.ReturnBlock)
		if rb == nil || len(rb.Value) == 0 {
			return false
		}
		call := selfTailCallExpr(rb.Value[0], fb)
		if call == nil {
			return false
		}
		if !argsSafeForTCO(fb, call) {
			return false
		}
	}

	// 构造无限循环 for { ... }
	forBlock := &parser.ForBlock{
		Condition: &parser.Expression{Bool: true, Type: typeSys.GetSystemType("bool")},
	}
	forNode := &parser.Node{Value: forBlock, Father: fnNode}

	// 将函数体子节点移动到 for 循环体内
	for _, c := range fnNode.Children {
		c.Father = forNode
		forNode.Children = append(forNode.Children, c)
	}
	fnNode.Children = []*parser.Node{forNode}

	// 替换尾自递归 return 为 参数赋值 + continue
	for _, rn := range tails {
		replaceTailReturnWithContinue(forNode, rn, fb)
	}

	parser.RebuildBlockIndex(fnNode)
	return true
}

func funcHasDefer(n *parser.Node) bool {
	found := false
	var walk func(*parser.Node)
	walk = func(x *parser.Node) {
		if x == nil || found {
			return
		}
		if _, ok := x.Value.(*parser.DeferBlock); ok {
			found = true
			return
		}
		for _, c := range x.Children {
			walk(c)
		}
		if ib, ok := x.Value.(*parser.IfBlock); ok && ib.ElseBlock != nil {
			walk(ib.ElseBlock)
		}
	}
	walk(n)
	return found
}

func collectTailSelfReturns(n *parser.Node, fb *parser.FuncBlock, out *[]*parser.Node) {
	if n == nil {
		return
	}
	// 不穿过嵌套函数/闭包
	if _, ok := n.Value.(*parser.FuncBlock); ok && n.Value != fb {
		return
	}
	if rb, ok := n.Value.(*parser.ReturnBlock); ok {
		if len(rb.Value) == 1 && selfTailCallExpr(rb.Value[0], fb) != nil {
			*out = append(*out, n)
		}
		return
	}
	// if 分支尾部
	if ib, ok := n.Value.(*parser.IfBlock); ok {
		if len(n.Children) > 0 {
			collectTailSelfReturns(n.Children[len(n.Children)-1], fb, out)
		}
		if ib.ElseBlock != nil && len(ib.ElseBlock.Children) > 0 {
			collectTailSelfReturns(ib.ElseBlock.Children[len(ib.ElseBlock.Children)-1], fb, out)
		}
		return
	}
	// 普通块：只看最后一个子节点
	if len(n.Children) > 0 {
		collectTailSelfReturns(n.Children[len(n.Children)-1], fb, out)
	}
}

func selfTailCallExpr(e *parser.Expression, fb *parser.FuncBlock) *parser.CallBlock {
	if e == nil || e.Call == nil {
		return nil
	}
	if e.Separator != "" || e.Left != nil || e.Right != nil {
		return nil
	}
	cb := e.Call
	if cb.Func == fb {
		return cb
	}
	// 兜底：名称一致且为同一可解析函数
	if cb.Func != nil && fb.Name != nil && cb.Func.Name.String() == fb.Name.String() && cb.Func.Class == fb.Class {
		return cb
	}
	return nil
}

func argsSafeForTCO(fb *parser.FuncBlock, call *parser.CallBlock) bool {
	if len(call.Args) != len(fb.Args) {
		return false
	}
	// 收集参数名
	paramNames := map[string]bool{}
	for _, a := range fb.Args {
		if a == nil || a.Name == nil || a.Name.Length() != 1 {
			return false
		}
		paramNames[a.Name.First()] = true
	}
	// 如果任意实参引用了某个参数，且该参数在其他位置也会被改写为不同值，则需要临时变量。
	// 保守简单规则：多参数时，若实参是非平凡表达式且引用了其他参数，跳过。
	for i, ca := range call.Args {
		if ca == nil || ca.Value == nil {
			return false
		}
		refs := map[string]bool{}
		collectVarRefs(ca.Value, refs)
		for name := range refs {
			if !paramNames[name] {
				continue
			}
			// 引用自身且实参就是自身变量 -> 安全
			if isSimpleVarRef(ca.Value, name) {
				continue
			}
			// 引用其他参数 -> 可能交叉依赖，保守跳过
			selfName := fb.Args[i].Name.First()
			if name != selfName {
				return false
			}
			// 引用自身但不是简单引用（如 a+1）安全
		}
	}
	return true
}

func isSimpleVarRef(e *parser.Expression, name string) bool {
	return e != nil && e.Separator == "" && e.Var != nil && e.Var.Value == nil &&
		e.Var.Name != nil && e.Var.Name.Length() == 1 && e.Var.Name.First() == name &&
		e.Left == nil && e.Right == nil && e.Index[0] == nil && e.Index[1] == nil && e.Index[2] == nil && e.Call == nil
}

func collectVarRefs(e *parser.Expression, refs map[string]bool) {
	if e == nil {
		return
	}
	if e.Var != nil && e.Var.Name != nil && e.Var.Name.Length() >= 1 && e.Var.Value == nil {
		refs[e.Var.Name.First()] = true
	}
	if e.Var != nil && e.Var.Value != nil {
		collectVarRefs(e.Var.Value, refs)
	}
	collectVarRefs(e.Left, refs)
	collectVarRefs(e.Right, refs)
	for _, ix := range e.Index {
		collectVarRefs(ix, refs)
	}
	for _, le := range e.ListElems {
		collectVarRefs(le, refs)
	}
	for _, me := range e.MapElems {
		collectVarRefs(me.Key, refs)
		collectVarRefs(me.Value, refs)
	}
	if e.Call != nil {
		for _, a := range e.Call.Args {
			if a != nil {
				collectVarRefs(a.Value, refs)
			}
		}
	}
}

func replaceTailReturnWithContinue(forNode, retNode *parser.Node, fb *parser.FuncBlock) {
	rb := retNode.Value.(*parser.ReturnBlock)
	call := selfTailCallExpr(rb.Value[0], fb)
	if call == nil {
		return
	}
	parent := retNode.Father
	if parent == nil {
		parent = forNode
	}
	// 找到 retNode 在 parent.Children 的位置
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

	// 构造赋值节点：p1=a1; p2=a2; ...
	assignNodes := []*parser.Node{}
	for i, a := range fb.Args {
		if i >= len(call.Args) || call.Args[i] == nil || call.Args[i].Value == nil {
			continue
		}
		argExpr := cloneExpr(call.Args[i].Value)
		paramName := a.Name.First()
		// 若实参就是同名参数，跳过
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

func makeAssignNode(arg *parser.ArgBlock, val *parser.Expression) *parser.Node {
	// 生成 p = expr 形式的赋值语句节点（VarBlock，便于 codegen 直接走 VarDecl/Assign）
	name := parser.Name{{Name: arg.Name.First()}}
	vb := &parser.VarBlock{Name: name, IsDefine: false, Value: val}
	if arg.Type != nil {
		vb.Type = arg.Type
	}
	// 关联到参数定义，帮助 codegen/GC
	vb.Define = parser.FindResult{Value: arg, Path: []any{arg}, Type: parser.FindTypeArg, Node: &parser.Node{Value: arg}}
	vb.StartCursor = -1
	return &parser.Node{Value: vb}
}
