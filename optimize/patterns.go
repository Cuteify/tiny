package optimize

import (
	"cuteify/parser"
	typeSys "cuteify/type"
)

// simplifyIfReturnPatterns 将 if(cond){ret bool}{else{ret bool}} 形态折叠为 ret cond/!cond。
// 仅在 cond 纯且两分支都为单个 return bool const 时应用。
func (o *opt) simplifyIfReturnPatterns(n *parser.Node, ib *parser.IfBlock) bool {
	if ib == nil || !ib.Else || ib.ElseBlock == nil {
		return false
	}
	thenRet, ok1 := singleBoolReturn(n.Children)
	elseRet, ok2 := singleBoolReturnFromElse(ib.ElseBlock)
	if !ok1 || !ok2 || !isPureExpr(ib.Condition) {
		return false
	}
	// if cond { ret true } else { ret false } => ret cond
	// if cond { ret false } else { ret true } => ret !cond
	// if same => ret const
	var expr *parser.Expression
	if thenRet == elseRet {
		expr = mkBool(thenRet, typeSys.GetSystemType("bool"))
	} else if thenRet {
		expr = cloneExpr(ib.Condition)
	} else {
		expr = &parser.Expression{Separator: "!", Right: cloneExpr(ib.Condition), Type: typeSys.GetSystemType("bool")}
		expr.SetChecked(true)
		if expr.Right != nil {
			expr.Right.Father = expr
		}
	}
	retNode := &parser.Node{Value: &parser.ReturnBlock{Value: []*parser.Expression{expr}}}
	replaceNodeWithNode(n, retNode)
	o.changed = true
	return true
}

func singleBoolReturn(children []*parser.Node) (bool, bool) {
	if len(children) != 1 {
		return false, false
	}
	rb, ok := children[0].Value.(*parser.ReturnBlock)
	if !ok || len(rb.Value) != 1 || rb.Value[0] == nil {
		return false, false
	}
	e := rb.Value[0]
	if !isBoolConst(e) {
		return false, false
	}
	return e.Bool, true
}

func singleBoolReturnFromElse(elseNode *parser.Node) (bool, bool) {
	if elseNode == nil {
		return false, false
	}
	if len(elseNode.Children) == 1 {
		if _, ok := elseNode.Children[0].Value.(*parser.IfBlock); ok {
			return false, false // else-if 链不处理
		}
	}
	return singleBoolReturn(elseNode.Children)
}

// cloneExpr 做表达式浅结构克隆（递归），用于移动/复制条件而不共享节点。
func cloneExpr(e *parser.Expression) *parser.Expression {
	if e == nil {
		return nil
	}
	n := *e
	n.Father = nil
	if e.Left != nil {
		n.Left = cloneExpr(e.Left)
		n.Left.Father = &n
	}
	if e.Right != nil {
		n.Right = cloneExpr(e.Right)
		n.Right.Father = &n
	}
	if e.Var != nil {
		v := *e.Var
		n.Var = &v
	}
	if e.Call != nil {
		c := *e.Call
		n.Call = &c
		// args shallow copy
		if len(e.Call.Args) > 0 {
			n.Call.Args = make([]*parser.ArgBlock, len(e.Call.Args))
			for i, a := range e.Call.Args {
				if a == nil {
					continue
				}
				ac := *a
				if a.Value != nil {
					ac.Value = cloneExpr(a.Value)
				}
				n.Call.Args[i] = &ac
			}
		}
	}
	if len(e.Index) > 0 {
		for i, ix := range e.Index {
			if ix != nil {
				n.Index[i] = cloneExpr(ix)
				n.Index[i].Father = &n
			}
		}
	}
	if len(e.ListElems) > 0 {
		n.ListElems = make([]*parser.Expression, len(e.ListElems))
		for i, le := range e.ListElems {
			n.ListElems[i] = cloneExpr(le)
		}
	}
	if len(e.MapElems) > 0 {
		n.MapElems = make([]parser.MapEntry, len(e.MapElems))
		for i, me := range e.MapElems {
			n.MapElems[i].Key = cloneExpr(me.Key)
			n.MapElems[i].Value = cloneExpr(me.Value)
		}
	}
	return &n
}

func (o *opt) simplifyEmptyIf(n *parser.Node, ib *parser.IfBlock) {
	if ib == nil || ib.Condition == nil {
		return
	}
	thenEmpty := len(n.Children) == 0
	elseEmpty := !ib.Else || ib.ElseBlock == nil || len(ib.ElseBlock.Children) == 0

	if thenEmpty && elseEmpty {
		if isPureExpr(ib.Condition) {
			replaceNodeWithChildren(n, nil)
			o.changed = true
		}
		return
	}

	if !thenEmpty && elseEmpty && ib.Else {
		// if cond {X} else {} => if cond {X}
		ib.Else = false
		ib.ElseBlock = nil
		o.changed = true
		return
	}

	if thenEmpty && ib.Else && ib.ElseBlock != nil {
		// if cond {} else {X} => if !cond {X}，仅 plain else
		if len(ib.ElseBlock.Children) == 1 {
			if _, ok := ib.ElseBlock.Children[0].Value.(*parser.IfBlock); ok {
				return // else-if 结构复杂，暂不反转
			}
		}
		if !isPureExpr(ib.Condition) {
			return
		}
		neg := &parser.Expression{Separator: "!", Right: cloneExpr(ib.Condition), Type: typeSys.GetSystemType("bool")}
		neg.SetChecked(true)
		if neg.Right != nil {
			neg.Right.Father = neg
		}
		ib.Condition = neg
		ib.Else = false
		n.Children = append([]*parser.Node(nil), ib.ElseBlock.Children...)
		for _, c := range n.Children {
			c.Father = n
		}
		ib.ElseBlock = nil
		o.changed = true
		return
	}
}

// eliminateDeadPureExprStmts 移除无副作用的纯表达式语句。
func (o *opt) eliminateDeadPureExprStmts(n *parser.Node) {
	if n == nil {
		return
	}
	for _, c := range n.Children {
		o.eliminateDeadPureExprStmts(c)
	}
	if ib, ok := n.Value.(*parser.IfBlock); ok && ib.ElseBlock != nil {
		o.eliminateDeadPureExprStmts(ib.ElseBlock)
	}
	kept := n.Children[:0]
	for _, c := range n.Children {
		if e, ok := c.Value.(*parser.Expression); ok {
			if isPureExpr(e) && !hasMeaningfulExpr(e) {
				o.changed = true
				continue
			}
		}
		kept = append(kept, c)
	}
	n.Children = kept
}

// hasMeaningfulExpr 保守判断表达式是否可能有语义作用（即使 isPureExpr 为 true）。
// 目前纯表达式语句几乎都无意义，但保留一些例外。
func hasMeaningfulExpr(e *parser.Expression) bool {
	_ = e
	return false
}

// removeNoopAssigns 移除 x = x 形式的无副作用自赋值。
func (o *opt) removeNoopAssigns(n *parser.Node) {
	if n == nil {
		return
	}
	for _, c := range n.Children {
		o.removeNoopAssigns(c)
	}
	if ib, ok := n.Value.(*parser.IfBlock); ok && ib.ElseBlock != nil {
		o.removeNoopAssigns(ib.ElseBlock)
	}
	kept := n.Children[:0]
	for _, c := range n.Children {
		if isNoopAssign(c) {
			o.changed = true
			continue
		}
		kept = append(kept, c)
	}
	n.Children = kept
}

func isNoopAssign(n *parser.Node) bool {
	e, ok := n.Value.(*parser.Expression)
	if !ok || e == nil || e.Separator != "=" {
		return false
	}
	if e.Left == nil || e.Right == nil {
		return false
	}
	lv := e.Left
	rv := e.Right
	if lv.Separator != "" || rv.Separator != "" {
		return false
	}
	if lv.Var == nil || rv.Var == nil || lv.Var.Name == nil || rv.Var.Name == nil {
		return false
	}
	if lv.Var.Name.Length() != 1 || rv.Var.Name.Length() != 1 {
		return false
	}
	return lv.Var.Name.First() == rv.Var.Name.First()
}


// simplifyBoolAssignIf 将 if cond { x = true/false } else { x = false/true } 简化为 x = cond/!cond。
// 仅在 x 为简单局部变量名且 cond 纯时应用。
func (o *opt) simplifyBoolAssignIf(n *parser.Node) {
	if n == nil {
		return
	}
	for _, c := range n.Children {
		o.simplifyBoolAssignIf(c)
	}
	if ib, ok := n.Value.(*parser.IfBlock); ok && ib.ElseBlock != nil {
		o.simplifyBoolAssignIf(ib.ElseBlock)
	}
	for i, c := range n.Children {
		ib, ok := c.Value.(*parser.IfBlock)
		if !ok || ib.ElseBlock == nil || ib.Condition == nil || !isPureExpr(ib.Condition) {
			continue
		}
		name, thenVal, ok1 := singleBoolAssign(c)
		name2, elseVal, ok2 := singleBoolAssign(ib.ElseBlock)
		if !ok1 || !ok2 || name != name2 || thenVal == elseVal {
			continue
		}
		cond := cloneExpr(ib.Condition)
		if !thenVal {
			cond = &parser.Expression{Separator: "!", Right: cond, Type: typeSys.GetSystemType("bool")}
			cond.SetChecked(true)
		}
		assign := &parser.Expression{
			Separator: "=",
			Left:      &parser.Expression{Var: &parser.VarBlock{Name: parser.NewName(name)}, Type: typeSys.GetSystemType("bool")},
			Right:     cond,
		}
		assign.SetChecked(true)
		assign.Left.Father = assign
		assign.Right.Father = assign
		n.Children[i] = &parser.Node{Value: assign, Father: n}
		o.changed = true
	}
}

func singleBoolAssign(n *parser.Node) (string, bool, bool) {
	if n == nil || len(n.Children) != 1 {
		return "", false, false
	}
	e, ok := n.Children[0].Value.(*parser.Expression)
	if !ok || e == nil || e.Separator != "=" || e.Left == nil || e.Right == nil {
		return "", false, false
	}
	if e.Left.Var == nil || e.Left.Var.Name == nil || e.Left.Var.Name.Length() != 1 || e.Left.Separator != "" {
		return "", false, false
	}
	r := e.Right
	if !r.IsConst() || r.Type == nil || !typeSys.CheckKind(r.Type, "bool") {
		return "", false, false
	}
	return e.Left.Var.Name.First(), r.Bool, true
}
