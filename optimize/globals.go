package optimize

import "cuteify/parser"

func (o *opt) collectGlobalConsts(root *parser.Node) {
	o.globalConsts = map[*parser.VarBlock]*parser.Expression{}
	// collect top-level global defines
	globals := map[*parser.VarBlock]bool{}
	var collectDefs func(*parser.Node)
	collectDefs = func(n *parser.Node) {
		if n == nil { return }
		if vb, ok := n.Value.(*parser.VarBlock); ok && vb.IsGlobal && vb.IsDefine {
			globals[vb] = true
		}
		for _, c := range n.Children { collectDefs(c) }
	}
	collectDefs(root)
	if len(globals) == 0 { return }

	written := map[*parser.VarBlock]bool{}
	addrTaken := map[*parser.VarBlock]bool{}
	var markWritten func(*parser.Expression)
	markWritten = func(e *parser.Expression) {
		if e == nil { return }
		// name = ... or name.field = ... or *name = ...
		if e.Separator == "=" || isCompoundAssign(e.Separator) || e.Separator == "++" || e.Separator == "--" {
			lhs := e.Left
			if lhs == nil && e.Right != nil && e.Separator != "=" && !isCompoundAssign(e.Separator) { lhs = e.Right }
			if lhs == nil { lhs = e.Right }
			// find root var
			base := lhs
			for base != nil && base.Left != nil && base.Var == nil { base = base.Left }
			if base != nil && base.Var != nil {
				if dv, ok := base.Var.Define.Value.(*parser.VarBlock); ok { if globals[dv] { written[dv] = true } }
			}
			if e.Left != nil && e.Left.Var != nil { if dv, ok := e.Left.Var.Define.Value.(*parser.VarBlock); ok { if globals[dv] { written[dv] = true } } }
			if e.Right != nil && e.Right.Var != nil && e.Separator != "" { if dv, ok := e.Right.Var.Define.Value.(*parser.VarBlock); ok { if globals[dv] { written[dv] = true } } }
		}
		if e.Separator == "&" && e.Right != nil && e.Right.Var != nil {
			if dv, ok := e.Right.Var.Define.Value.(*parser.VarBlock); ok { if globals[dv] { addrTaken[dv] = true } }
		}
		if e.Var != nil && e.Var.Value != nil { markWritten(e.Var.Value) }
		if e.Call != nil {
			for _, a := range e.Call.Args { if a != nil { markWritten(a.Value) } }
		}
		markWritten(e.Left); markWritten(e.Right)
		for _, ix := range e.Index { markWritten(ix) }
		for _, le := range e.ListElems { markWritten(le) }
		for _, me := range e.MapElems { markWritten(me.Key); markWritten(me.Value) }
	}
	var scan func(*parser.Node)
	scan = func(n *parser.Node) {
		if n == nil { return }
		switch v := n.Value.(type) {
		case *parser.VarBlock:
			if v.Value != nil { markWritten(v.Value) }
			// non-define global assign
			if !v.IsDefine && v.IsGlobal {
				if dv, ok := v.Define.Value.(*parser.VarBlock); ok { written[dv] = true }
			}
			if !v.IsDefine && v.Define.Value != nil {
				if dv, ok := v.Define.Value.(*parser.VarBlock); ok { if globals[dv] { written[dv] = true } }
			}
		case *parser.Expression:
			markWritten(v)
		case *parser.CallBlock:
			for _, a := range v.Args { if a != nil { markWritten(a.Value) } }
		case *parser.ReturnBlock:
			for _, e := range v.Value { markWritten(e) }
		case *parser.IfBlock:
			markWritten(v.Condition)
		case *parser.ForBlock:
			if v.Init != nil { markWritten(v.Init) }
			markWritten(v.Condition); markWritten(v.Increment); markWritten(v.Range)
		case *parser.SwitchBlock:
			markWritten(v.Target)
		case *parser.CaseBlock:
			for _, e := range v.Values { markWritten(e) }
		}
		for _, c := range n.Children { scan(c) }
		if ib, ok := n.Value.(*parser.IfBlock); ok && ib.ElseBlock != nil { scan(ib.ElseBlock) }
	}
	scan(root)

	for vb := range globals {
		if vb.Value == nil { continue }
		if !vb.Value.IsConst() { continue }
		if !isScalarConst(vb.Value) { continue }
		if vb.IsConst || (!written[vb] && !addrTaken[vb]) {
			o.globalConsts[vb] = vb.Value
		}
	}
}

func (o *opt) globalConstFor(v *parser.VarBlock) *parser.Expression {
	if v == nil { return nil }
	dv, ok := v.Define.Value.(*parser.VarBlock)
	if !ok { return nil }
	if e, ok2 := o.globalConsts[dv]; ok2 { return e }
	return nil
}

func (o *opt) foldGlobalConst(e *parser.Expression) *parser.Expression {
	if e == nil || e.Var == nil || e.Var.Value != nil { return nil }
	if e.Separator != "" || e.Call != nil { return nil }
	if e.Var.Name == nil || e.Var.Name.Length() != 1 { return nil }
	// 不能替换赋值左值
	if isLValue(e) { return nil }
	dv, ok := e.Var.Define.Value.(*parser.VarBlock)
	if !ok { return nil }
	ce, ok2 := o.globalConsts[dv]
	if !ok2 || ce == nil { return nil }
	repl := cloneExpr(ce)
	repl.Type = e.Type
	repl.Father = e.Father
	repl.SetChecked(true)
	return repl
}

func isLValue(e *parser.Expression) bool {
	if e == nil || e.Father == nil { return false }
	p := e.Father
	if p.Separator == "=" || isCompoundAssign(p.Separator) || p.Separator == "++" || p.Separator == "--" {
		if p.Left == e { return true }
		if p.Right == e && p.Left == nil { return true } // unary ++/--
	}
	// &x
	if p.Separator == "&" && p.Right == e { return true }
	return false
}
