package optimize

import "cuteify/parser"

// eliminateDeadStores 对直线块做保守死存储消除：
// 同一局部简单变量连续两次纯写入且中间无读，则前一次可删。
// 遇到控制流/调用/复杂节点时保守失效。
func (o *opt) eliminateDeadStores(n *parser.Node) {
	if n == nil {
		return
	}
	// 先递归
	for _, c := range n.Children {
		o.eliminateDeadStores(c)
	}
	if ib, ok := n.Value.(*parser.IfBlock); ok && ib.ElseBlock != nil {
		o.eliminateDeadStores(ib.ElseBlock)
	}

	// 只在直线语句块做 DSE；循环体/Case(含 fallthrough)/Switch 子节点列表不适用
	switch n.Value.(type) {
	case *parser.FuncBlock, *parser.IfBlock, *parser.ElseBlock:
		o.dseBlock(n)
	}
}

type dseCand struct {
	idx  int
	name string
}

func (o *opt) dseBlock(n *parser.Node) {
	// 只在可安全直线化的块做：FuncBlock/If/Else/For/Switch/Case body
	// n.Children 是语句序列
	cands := map[string]dseCand{}
	remove := map[int]bool{}

	flushAll := func() { cands = map[string]dseCand{} }

	for i, c := range n.Children {
		name, pureDef, defs, uses := stmtDefUse(c)
		// 先处理 uses：任何读取使候选失效
		for u := range uses {
			delete(cands, u)
		}
		// 如果语句有副作用边界（调用、未知控制流），保守
		if stmtHasBarrier(c) {
			// barrier 内的 defs 可能是条件性的，不能杀死前一个候选
			flushAll()
			continue
		}
		// 再处理 defs
		for d := range defs {
			if prev, ok := cands[d]; ok {
				// 前一个写死
				remove[prev.idx] = true
				o.changed = true
			}
			delete(cands, d)
			if pureDef && name == d && canDSEName(d, c) {
				cands[d] = dseCand{idx: i, name: d}
			}
		}
		_ = name
	}

	if len(remove) == 0 {
		return
	}
	kept := make([]*parser.Node, 0, len(n.Children)-len(remove))
	for i, c := range n.Children {
		if remove[i] {
			continue
		}
		kept = append(kept, c)
	}
	n.Children = kept
}

func canDSEName(name string, n *parser.Node) bool {
	if name == "" {
		return false
	}
	// 不消除全局、range 变量等；通过节点检查
	switch v := n.Value.(type) {
	case *parser.VarBlock:
		if v.IsGlobal || v.IsConst || v.RangeVar || len(v.MultiNames) > 0 {
			return false
		}
		return varName(v) == name
	case *parser.Expression:
		// x = pure
		if v.Separator == "=" && v.Left != nil && v.Left.Var != nil && v.Left.Var.Name.Length() == 1 {
			return v.Left.Var.Name.First() == name
		}
	}
	return false
}

// stmtDefUse 返回 (主def名, 该def是否纯写, defs集合, uses集合)
func stmtDefUse(n *parser.Node) (string, bool, map[string]bool, map[string]bool) {
	defs := map[string]bool{}
	uses := map[string]bool{}
	if n == nil {
		return "", false, defs, uses
	}
	switch v := n.Value.(type) {
	case *parser.VarBlock:
		name := varName(v)
		if name != "" {
			defs[name] = true
			if v.Value != nil {
				collectUsesExpr(v.Value, uses)
			}
			pure := v.Value == nil || isPureExpr(v.Value)
			return name, pure && v.IsDefine, defs, uses
		}
		if len(v.MultiNames) > 0 {
			for _, mn := range v.MultiNames {
				if mn.Length() == 1 {
					defs[mn.First()] = true
				}
			}
			if v.Value != nil {
				collectUsesExpr(v.Value, uses)
			}
			return "", false, defs, uses
		}
	case *parser.Expression:
		if v.Separator == "=" && v.Left != nil && v.Left.Var != nil && v.Left.Var.Name.Length() == 1 {
			name := v.Left.Var.Name.First()
			defs[name] = true
			if v.Right != nil {
				collectUsesExpr(v.Right, uses)
			}
			// 左侧索引/字段中的 uses
			collectUsesExprLeft(v.Left, uses)
			// 但左侧自身变量不是读
			delete(uses, name)
			return name, isPureExpr(v.Right), defs, uses
		}
		// 复合赋值/++-- 是读+写
		if n2 := assignedName(v); n2 != "" {
			defs[n2] = true
			collectUsesExpr(v, uses)
			return n2, false, defs, uses
		}
		collectUsesExpr(v, uses)
		return "", false, defs, uses
	case *parser.ReturnBlock:
		for _, e := range v.Value {
			collectUsesExpr(e, uses)
		}
	case *parser.CallBlock:
		collectUsesCall(v, uses)
	default:
		// 控制流/其他：保守
		collectAllUsesNode(n, uses)
		collectAllDefsNode(n, defs)
	}
	return "", false, defs, uses
}

func stmtHasBarrier(n *parser.Node) bool {
	if n == nil {
		return true
	}
	switch v := n.Value.(type) {
	case *parser.IfBlock, *parser.ForBlock, *parser.SwitchBlock, *parser.CaseBlock, *parser.ElseBlock:
		return true
	case *parser.ReturnBlock, *parser.BreakBlock, *parser.ContinueBlock, *parser.FallthroughBlock:
		return true
	case *parser.CallBlock:
		return true
	case *parser.VarBlock:
		if v.Value != nil && exprHasCall(v.Value) {
			return true
		}
		if v.Value != nil && !isPureExpr(v.Value) {
			// new/make/alloc? isPureExpr returns true for non-call; but new is a CallBlock usually
			return !isPureExpr(v.Value)
		}
		return false
	case *parser.Expression:
		if exprHasCall(v) {
			return true
		}
		// ++/--/= 复合赋值有副作用但我们已建模；纯赋值 ok
		if v.Separator == "=" && v.Left != nil && v.Left.Var != nil && v.Left.Var.Name.Length() == 1 {
			return !isPureExpr(v.Right)
		}
		if v.Separator == "=" {
			return true // 字段/索引赋值：保守
		}
		if v.Separator == "++" || v.Separator == "--" || isCompoundAssign(v.Separator) {
			return true
		}
		// 纯表达式语句？少见，但保守
		return !isPureExpr(v)
	}
	return true
}

func exprHasCall(e *parser.Expression) bool {
	if e == nil {
		return false
	}
	if e.Call != nil {
		return true
	}
	if exprHasCall(e.Left) || exprHasCall(e.Right) {
		return true
	}
	for _, ix := range e.Index {
		if exprHasCall(ix) {
			return true
		}
	}
	for _, le := range e.ListElems {
		if exprHasCall(le) {
			return true
		}
	}
	for _, me := range e.MapElems {
		if exprHasCall(me.Key) || exprHasCall(me.Value) {
			return true
		}
	}
	return false
}

func collectUsesExpr(e *parser.Expression, uses map[string]bool) {
	if e == nil {
		return
	}
	if e.Var != nil && e.Var.Name != nil && e.Var.Name.Length() >= 1 {
		uses[e.Var.Name.First()] = true
	}
	if e.Var != nil && e.Var.Value != nil {
		collectUsesExpr(e.Var.Value, uses)
	}
	if e.Call != nil {
		collectUsesCall(e.Call, uses)
	}
	collectUsesExpr(e.Left, uses)
	collectUsesExpr(e.Right, uses)
	for _, ix := range e.Index {
		collectUsesExpr(ix, uses)
	}
	for _, le := range e.ListElems {
		collectUsesExpr(le, uses)
	}
	for _, me := range e.MapElems {
		collectUsesExpr(me.Key, uses)
		collectUsesExpr(me.Value, uses)
	}
}

func collectUsesExprLeft(e *parser.Expression, uses map[string]bool) {
	if e == nil {
		return
	}
	if e.Var != nil && e.Var.Name != nil && e.Var.Name.Length() >= 1 {
		uses[e.Var.Name.First()] = true
	}
	for _, ix := range e.Index {
		collectUsesExpr(ix, uses)
	}
	collectUsesExprLeft(e.Left, uses)
	collectUsesExprLeft(e.Right, uses)
	if e.Call != nil {
		collectUsesCall(e.Call, uses)
	}
}

func collectUsesCall(c *parser.CallBlock, uses map[string]bool) {
	if c == nil {
		return
	}
	for _, a := range c.Args {
		if a != nil && a.Value != nil {
			collectUsesExpr(a.Value, uses)
		}
	}
	for _, a := range c.VariadicArgs {
		if a != nil && a.Value != nil {
			collectUsesExpr(a.Value, uses)
		}
	}
}

func collectAllUsesNode(n *parser.Node, uses map[string]bool) {
	if n == nil {
		return
	}
	switch v := n.Value.(type) {
	case *parser.VarBlock:
		if v.Value != nil {
			collectUsesExpr(v.Value, uses)
		}
	case *parser.Expression:
		collectUsesExpr(v, uses)
	case *parser.CallBlock:
		collectUsesCall(v, uses)
	case *parser.ReturnBlock:
		for _, e := range v.Value {
			collectUsesExpr(e, uses)
		}
	case *parser.IfBlock:
		collectUsesExpr(v.Condition, uses)
	case *parser.ForBlock:
		collectUsesExpr(v.Init, uses)
		collectUsesExpr(v.Condition, uses)
		collectUsesExpr(v.Increment, uses)
		collectUsesExpr(v.Range, uses)
	case *parser.SwitchBlock:
		collectUsesExpr(v.Target, uses)
	case *parser.CaseBlock:
		for _, e := range v.Values {
			collectUsesExpr(e, uses)
		}
	}
	for _, c := range n.Children {
		collectAllUsesNode(c, uses)
	}
	if ib, ok := n.Value.(*parser.IfBlock); ok && ib.ElseBlock != nil {
		collectAllUsesNode(ib.ElseBlock, uses)
	}
}

func collectAllDefsNode(n *parser.Node, defs map[string]bool) {
	if n == nil {
		return
	}
	switch v := n.Value.(type) {
	case *parser.VarBlock:
		if name := varName(v); name != "" {
			defs[name] = true
		}
		for _, mn := range v.MultiNames {
			if mn.Length() == 1 {
				defs[mn.First()] = true
			}
		}
	case *parser.Expression:
		if v.Var != nil && !v.Var.IsDefine && v.Var.Name != nil && v.Var.Name.Length() == 1 {
			defs[v.Var.Name.First()] = true
		}
		if name := assignedName(v); name != "" {
			defs[name] = true
		}
		if v.Separator == "=" && v.Left != nil && v.Left.Var != nil && v.Left.Var.Name.Length() == 1 {
			defs[v.Left.Var.Name.First()] = true
		}
	}
	for _, c := range n.Children {
		collectAllDefsNode(c, defs)
	}
	if ib, ok := n.Value.(*parser.IfBlock); ok && ib.ElseBlock != nil {
		collectAllDefsNode(ib.ElseBlock, defs)
	}
}
