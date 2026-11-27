package optimize

import (
	"cuteify/parser"
)

type opt struct {
	changed      bool
	analysis     *Analysis
	curFunc      string
	dirtyFuncs   map[string]bool
	globalConsts map[*parser.VarBlock]*parser.Expression
}

func newOpt() *opt { return &opt{dirtyFuncs: map[string]bool{}, globalConsts: map[*parser.VarBlock]*parser.Expression{}} }

func (o *opt) mark() {
	o.changed = true
	if o.curFunc != "" {
		o.dirtyFuncs[o.curFunc] = true
	}
}

func (o *opt) walkNode(n *parser.Node, facts *BoolGraph) {
	if n == nil || n.BuildIgnored {
		return
	}
	if facts == nil {
		facts = newBoolGraph(nil)
	}

	switch v := n.Value.(type) {
	case *parser.FuncBlock:
		// 函数体是独立作用域
		prev := o.curFunc
		if v.Name != nil {
			o.curFunc = v.Name.String()
		}
		fnFacts := newBoolGraph(nil)
		o.walkChildren(n, fnFacts)
		o.pruneDeadAfterTerminator(n)
		o.eliminateDeadDefs(n)
		o.eliminateDeadStores(n)
		o.eliminateDeadDefs(n)
		o.curFunc = prev
		return
	case *parser.IfBlock:
		o.optimizeIf(n, v, facts)
		return
	case *parser.ForBlock:
		o.optimizeFor(n, v, facts)
		return
	case *parser.ReturnBlock:
		for i, e := range v.Value {
			v.Value[i] = o.foldExpr(e, facts)
		}
		return
	case *parser.VarBlock:
		o.optimizeVar(v, facts)
		return
	case *parser.CallBlock:
		o.foldCall(v, facts)
		return
	case *parser.Expression:
		folded := o.foldExpr(v, facts)
		if folded != v {
			n.Value = folded
		}
		// 赋值表达式使目标失效
		o.invalidateAssign(folded, facts)
		return
	case *parser.SwitchBlock:
		if v.Target != nil {
			v.Target = o.foldExpr(v.Target, facts)
		}
		o.walkChildren(n, newBoolGraph(facts))
		o.pruneDeadAfterTerminator(n)
		return
	case *parser.CaseBlock:
		for i, e := range v.Values {
			v.Values[i] = o.foldExpr(e, facts)
		}
		o.walkChildren(n, newBoolGraph(facts))
		o.pruneDeadAfterTerminator(n)
		return
	case *parser.ElseBlock:
		if v.IfCondition != nil {
			v.IfCondition = o.foldExpr(v.IfCondition, facts)
		}
		o.walkChildren(n, facts)
		o.pruneDeadAfterTerminator(n)
		return
	}

	// 默认：递归子节点
	o.walkChildren(n, facts)
	if parser.IsScopeBlock(n.Value) {
		o.pruneDeadAfterTerminator(n)
	}
}

func (o *opt) walkChildren(n *parser.Node, facts *BoolGraph) {
	for _, c := range n.Children {
		o.walkNode(c, facts)
	}
}

func (o *opt) optimizeVar(v *parser.VarBlock, facts *BoolGraph) {
	if v.Value != nil {
		v.Value = o.foldExpr(v.Value, facts)
	}
	name := varName(v)
	if name == "" {
		return
	}
	// 赋值/定义使旧事实失效
	facts.invalidate(name)
	// 记录新常量事实（仅简单局部标量）
	if v.IsDefine && !v.IsGlobal && !v.IsConst && v.Value != nil && v.Value.IsConst() && isScalarConst(v.Value) {
		facts.set(name, constFromExpr(v.Value))
		facts.defs[name] = false // 当前作用域定义的事实有效
	}
	if !v.IsDefine && !v.IsGlobal && v.Value != nil && v.Value.IsConst() && isScalarConst(v.Value) {
		// 重新赋值为常量：设置事实
		facts.set(name, constFromExpr(v.Value))
		delete(facts.defs, name)
	}
}

func (o *opt) optimizeIf(n *parser.Node, ib *parser.IfBlock, facts *BoolGraph) {
	if ib.Condition != nil {
		ib.Condition = o.foldExpr(ib.Condition, facts)
	}
	// 布尔图事实查询：条件已知时直接裁剪
	if ib.Condition != nil && isBoolConst(ib.Condition) {
		o.pruneIfConst(n, ib, ib.Condition.Bool, facts)
		return
	}
	// 也查 facts
	if ib.Condition != nil {
		if cv, ok := evalCondByFacts(ib.Condition, facts); ok && cv.kind == cvBool {
			o.mark()
			ib.Condition = mkBool(cv.b, ib.Condition.Type)
			o.pruneIfConst(n, ib, cv.b, facts)
			return
		}
	}

	// then 分支：注入条件为真事实
	thenFacts := newBoolGraph(facts)
	applyCondFacts(ib.Condition, true, thenFacts)
	for _, c := range n.Children {
		o.walkNode(c, thenFacts)
	}
	o.pruneDeadAfterTerminator(n)

	// else 分支：注入条件为假事实
	if ib.Else && ib.ElseBlock != nil {
		elseFacts := newBoolGraph(facts)
		applyCondFacts(ib.Condition, false, elseFacts)
		o.walkNode(ib.ElseBlock, elseFacts)
	}

	// 模式：if cond { ret true/false } else { ret false/true }
	if o.simplifyIfReturnPatterns(n, ib) {
		return
	}
	// 空分支简化
	o.simplifyEmptyIf(n, ib)
}

func (o *opt) pruneIfConst(n *parser.Node, ib *parser.IfBlock, condTrue bool, facts *BoolGraph) {
	o.mark()
	if condTrue {
		// 条件为真：用 then 子节点替换 if 节点
		children := append([]*parser.Node(nil), n.Children...)
		replaceNodeWithChildren(n, children)
		// 继续优化提升后的节点
		for _, c := range children {
			o.walkNode(c, facts)
		}
		return
	}
	// 条件为假
	if ib.Else && ib.ElseBlock != nil {
		// else-if: ElseBlock.Children[0] 是 IfBlock
		if len(ib.ElseBlock.Children) == 1 {
			if _, ok := ib.ElseBlock.Children[0].Value.(*parser.IfBlock); ok {
				// 替换为内层 if
				innerNode := ib.ElseBlock.Children[0]
				replaceNodeWithNode(n, innerNode)
				o.walkNode(innerNode, facts)
				return
			}
		}
		children := append([]*parser.Node(nil), ib.ElseBlock.Children...)
		replaceNodeWithChildren(n, children)
		for _, c := range children {
			o.walkNode(c, facts)
		}
		return
	}
	// 无 else，删除 if
	replaceNodeWithChildren(n, nil)
}

func (o *opt) optimizeFor(n *parser.Node, fb *parser.ForBlock, facts *BoolGraph) {
	if fb.Init != nil {
		fb.Init = o.foldExpr(fb.Init, facts)
		o.invalidateAssign(fb.Init, facts)
	}
	if fb.Condition != nil {
		fb.Condition = o.foldExpr(fb.Condition, facts)
	}
	if fb.Increment != nil {
		fb.Increment = o.foldExpr(fb.Increment, facts)
	}
	if fb.Range != nil {
		fb.Range = o.foldExpr(fb.Range, facts)
	}
	// const false condition 且无 init 副作用 -> 可删除整个 for
	if fb.Range == nil && fb.Condition != nil && isBoolConst(fb.Condition) && !fb.Condition.Bool {
		if fb.Init == nil || isPureExpr(fb.Init) {
			o.mark()
			replaceNodeWithChildren(n, nil)
			return
		}
	}
	// 循环体：保守，失效循环内赋值变量
	bodyFacts := newBoolGraph(facts)
	// 条件为真事实（非 const true 的普通循环）
	if fb.Condition != nil {
		applyCondFacts(fb.Condition, true, bodyFacts)
	}
	// range 变量/循环体内赋值保守：先扫描失效
	o.invalidateLoopBody(n, bodyFacts)
	o.walkChildren(n, bodyFacts)
	o.pruneDeadAfterTerminator(n)
	if fb.Increment != nil {
		fb.Increment = o.foldExpr(fb.Increment, bodyFacts)
	}
}

func (o *opt) invalidateLoopBody(n *parser.Node, facts *BoolGraph) {
	var walk func(*parser.Node)
	walk = func(x *parser.Node) {
		if x == nil {
			return
		}
		switch vv := x.Value.(type) {
		case *parser.VarBlock:
			if name := varName(vv); name != "" {
				facts.invalidate(name)
			}
		case *parser.Expression:
			collectAssignTargets(vv, facts)
		}
		for _, c := range x.Children {
			walk(c)
		}
		if ib, ok := x.Value.(*parser.IfBlock); ok && ib.ElseBlock != nil {
			walk(ib.ElseBlock)
		}
	}
	for _, c := range n.Children {
		walk(c)
	}
}

func collectAssignTargets(e *parser.Expression, facts *BoolGraph) {
	if e == nil {
		return
	}
	if e.Var != nil && e.Var.Value != nil && !e.Var.IsDefine {
		if name := varName(e.Var); name != "" {
			facts.invalidate(name)
		}
	}
	if e.Separator == "=" || e.Separator == "++" || e.Separator == "--" || isCompoundAssign(e.Separator) {
		if n := assignedName(e); n != "" {
			facts.invalidate(n)
		}
	}
	collectAssignTargets(e.Left, facts)
	collectAssignTargets(e.Right, facts)
}

func isCompoundAssign(sep string) bool {
	switch sep {
	case "+=", "-=", "*=", "/=", "%=", "^=", "&=", "|=", "<<=", ">>=":
		return true
	}
	return false
}

func assignedName(e *parser.Expression) string {
	if e == nil {
		return ""
	}
	if e.Separator == "++" || e.Separator == "--" {
		if e.Left != nil && e.Left.Var != nil && e.Left.Var.Name.Length() == 1 {
			return e.Left.Var.Name.First()
		}
		if e.Right != nil && e.Right.Var != nil && e.Right.Var.Name.Length() == 1 {
			return e.Right.Var.Name.First()
		}
	}
	if e.Separator == "=" || isCompoundAssign(e.Separator) {
		if e.Left != nil && e.Left.Var != nil && e.Left.Var.Name.Length() == 1 {
			return e.Left.Var.Name.First()
		}
	}
	return ""
}

func (o *opt) invalidateAssign(e *parser.Expression, facts *BoolGraph) {
	if e == nil {
		return
	}
	if e.Var != nil && !e.Var.IsDefine {
		if name := varName(e.Var); name != "" {
			facts.invalidate(name)
		}
	}
	if n := assignedName(e); n != "" {
		facts.invalidate(n)
	}
}

func isTerminator(n *parser.Node) bool {
	if n == nil {
		return false
	}
	switch n.Value.(type) {
	case *parser.ReturnBlock, *parser.BreakBlock, *parser.ContinueBlock, *parser.FallthroughBlock:
		return true
	}
	return false
}

func (o *opt) pruneDeadAfterTerminator(n *parser.Node) {
	for i, c := range n.Children {
		if nodeTerminates(c) && i < len(n.Children)-1 {
			n.Children = n.Children[:i+1]
			o.mark()
			return
		}
	}
}

func replaceNodeWithChildren(n *parser.Node, children []*parser.Node) {
	f := n.Father
	if f == nil {
		// 根节点不应替换
		return
	}
	idx := -1
	for i, c := range f.Children {
		if c == n {
			idx = i
			break
		}
	}
	if idx < 0 {
		return
	}
	newChildren := make([]*parser.Node, 0, len(f.Children)-1+len(children))
	newChildren = append(newChildren, f.Children[:idx]...)
	for _, c := range children {
		c.Father = f
		if c.Value != nil {
			parser.BlockNode(c.Value) // no-op; ensure type known
		}
		newChildren = append(newChildren, c)
	}
	newChildren = append(newChildren, f.Children[idx+1:]...)
	f.Children = newChildren
}

func replaceNodeWithNode(n *parser.Node, rep *parser.Node) {
	f := n.Father
	if f == nil {
		return
	}
	for i, c := range f.Children {
		if c == n {
			rep.Father = f
			f.Children[i] = rep
			return
		}
	}
}

func varName(v *parser.VarBlock) string {
	if v == nil || v.Name == nil || v.Name.Length() != 1 {
		return ""
	}
	return v.Name.First()
}

func isScalarConst(e *parser.Expression) bool {
	if e == nil || !e.IsConst() || e.Type == nil {
		return false
	}
	k := e.Type.Kind()
	switch k {
	case "int", "i64", "i32", "i16", "i8", "u64", "u32", "u16", "u8", "byte", "uint", "bool", "string":
		return true
	}
	return false
}

func constFromExpr(e *parser.Expression) constVal {
	if e == nil || e.Type == nil {
		return constVal{}
	}
	k := e.Type.Kind()
	if k == "bool" {
		return boolConst(e.Bool)
	}
	if k == "string" {
		return strConst(e.StringVal)
	}
	if e.ConstNil {
		return nilConst()
	}
	switch k {
	case "int", "i64", "i32", "i16", "i8", "u64", "u32", "u16", "u8", "byte", "uint":
		return intConst(int64(e.Num))
	case "f64", "f32", "float":
		return floatConst(e.Num)
	}
	return constVal{}
}
