package optimize

import (
	"cuteify/parser"
)

// inlineSmallFuncs 对极简单函数做保守内联：
// - 非方法、非泛型、非 main、无 build flags、无 defer/闭包/复杂体
// - 体内只有一个 ReturnBlock
// - 参数在返回表达式中每个至多使用一次，或实参纯
// - 非递归调用站点
func (o *opt) inlineSmallFuncs(root *parser.Node) {
	callCount := map[*parser.FuncBlock]int{}
	refCount := map[*parser.FuncBlock]int{}
	countRefs(root, callCount, refCount)

	candidates := map[*parser.FuncBlock]*parser.FuncBlock{}
	singleCall := map[*parser.FuncBlock]bool{}
	// 收集候选：原有简单内联候选 + 单调用站点候选
	var collect func(*parser.Node)
	collect = func(n *parser.Node) {
		if n == nil {
			return
		}
		if fb, ok := n.Value.(*parser.FuncBlock); ok {
			if isInlineCandidate(fb, n) {
				candidates[fb] = fb
			} else if callCount[fb] == 1 && refCount[fb] == 0 && isSingleCallInlineCandidate(fb, n) {
				candidates[fb] = fb
				singleCall[fb] = true
			}
		}
		for _, c := range n.Children {
			collect(c)
		}
	}
	collect(root)
	if len(candidates) == 0 {
		return
	}
	// 替换调用
	var walk func(*parser.Node)
	walk = func(n *parser.Node) {
		if n == nil {
			return
		}
		if fb, ok := n.Value.(*parser.FuncBlock); ok {
			if fb.Name != nil && !fb.Anon && fb.Useful <= 0 {
				return
			}
			prev := o.curFunc
			if fb.Name != nil {
				o.curFunc = fb.Name.String()
			}
			// block inline in function body
			changed := true
			for changed {
				changed = false
				for i, c := range n.Children {
					repls := o.tryBlockInline(c, candidates)
					if len(repls) > 0 {
						newChildren := make([]*parser.Node, 0, len(n.Children)-1+len(repls))
						newChildren = append(newChildren, n.Children[:i]...)
						newChildren = append(newChildren, repls...)
						newChildren = append(newChildren, n.Children[i+1:]...)
						n.Children = newChildren
						changed = true
						o.mark()
						break
					}
				}
			}
			for _, c := range n.Children {
				walk(c)
			}
			o.curFunc = prev
			return
		}
		switch v := n.Value.(type) {
		case *parser.Expression:
			o.inlineInExpr(v, candidates)
		case *parser.CallBlock:
			// 语句级调用：只有 void/纯且忽略返回值? 保守不内联语句调用
			for _, a := range v.Args {
				if a != nil && a.Value != nil {
					o.inlineInExpr(a.Value, candidates)
				}
			}
		case *parser.VarBlock:
			if v.Value != nil {
				o.inlineInExpr(v.Value, candidates)
			}
		case *parser.ReturnBlock:
			for i, e := range v.Value {
				if e != nil {
					o.inlineInExpr(e, candidates)
					v.Value[i] = e
				}
			}
		case *parser.IfBlock:
			if v.Condition != nil {
				o.inlineInExpr(v.Condition, candidates)
			}
		case *parser.ForBlock:
			if v.Init != nil {
				o.inlineInExpr(v.Init, candidates)
			}
			if v.Condition != nil {
				o.inlineInExpr(v.Condition, candidates)
			}
			if v.Increment != nil {
				o.inlineInExpr(v.Increment, candidates)
			}
			if v.Range != nil {
				o.inlineInExpr(v.Range, candidates)
			}
		case *parser.SwitchBlock:
			if v.Target != nil {
				o.inlineInExpr(v.Target, candidates)
			}
		case *parser.CaseBlock:
			for _, e := range v.Values {
				o.inlineInExpr(e, candidates)
			}
		}
		// block inline: replace single child with multiple nodes
		changed := true
		for changed {
			changed = false
			for i, c := range n.Children {
				if vb,ok:=c.Value.(*parser.VarBlock); ok && vb.Value!=nil && vb.Value.Call!=nil && vb.Value.Call.Func!=nil && vb.Value.Call.Func.Name!=nil {
					ln:=vb.Value.Call.Func.Name.Last()
					if ln=="fromI64"||ln=="toCstring"||ln=="len" { println("[WALK]",ln,"direct=",isDirectCallExpr(vb.Value)) }
				}
				repls := o.tryBlockInline(c, candidates)
				if len(repls) > 0 {
					newChildren := make([]*parser.Node, 0, len(n.Children)-1+len(repls))
					newChildren = append(newChildren, n.Children[:i]...)
					newChildren = append(newChildren, repls...)
					newChildren = append(newChildren, n.Children[i+1:]...)
					n.Children = newChildren
					changed = true
					o.mark()
					break
				}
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

func countRefs(root *parser.Node, callCount, refCount map[*parser.FuncBlock]int) {
	var walkExpr func(*parser.Expression)
	walkExpr = func(e *parser.Expression) {
		if e == nil { return }
		if e.Call != nil {
			if e.Call.Func != nil { callCount[e.Call.Func]++ }
			for _, a := range e.Call.Args { if a != nil { walkExpr(a.Value) } }
		}
		if e.Var != nil {
			if e.Var.Value != nil { walkExpr(e.Var.Value) } else if e.Var.Define.Value != nil {
				if fb, ok := e.Var.Define.Value.(*parser.FuncBlock); ok { refCount[fb]++ }
			}
		}
		if e.Anon != nil { refCount[e.Anon]++ }
		walkExpr(e.Left); walkExpr(e.Right)
		for _, ix := range e.Index { walkExpr(ix) }
		for _, le := range e.ListElems { walkExpr(le) }
		for _, me := range e.MapElems { walkExpr(me.Key); walkExpr(me.Value) }
	}
	var walk func(*parser.Node)
	walk = func(n *parser.Node) {
		if n == nil { return }
		if fb, ok := n.Value.(*parser.FuncBlock); ok && fb.Name != nil && !fb.Anon && fb.Useful <= 0 {
			return // DCE dead function, ignore its calls
		}
		switch v := n.Value.(type) {
		case *parser.CallBlock:
			if v.Func != nil { callCount[v.Func]++ }
			for _, a := range v.Args { if a != nil { walkExpr(a.Value) } }
		case *parser.Expression:
			walkExpr(v)
		case *parser.VarBlock:
			if v.Value != nil { walkExpr(v.Value) }
		case *parser.ReturnBlock:
			for _, e := range v.Value { walkExpr(e) }
		case *parser.IfBlock:
			walkExpr(v.Condition)
		case *parser.ForBlock:
			if v.Init != nil { walkExpr(v.Init) }
			walkExpr(v.Condition); walkExpr(v.Increment); walkExpr(v.Range)
		case *parser.SwitchBlock:
			walkExpr(v.Target)
		case *parser.CaseBlock:
			for _, e := range v.Values { walkExpr(e) }
		case *parser.FuncBlock:
			if v != nil {
				// method value references? keep conservative
			}
		}
		for _, c := range n.Children { walk(c) }
		if ib, ok := n.Value.(*parser.IfBlock); ok && ib.ElseBlock != nil { walk(ib.ElseBlock) }
	}
	walk(root)
}


func hasBlockingBuildFlags(fb *parser.FuncBlock) bool {
	for _, b := range fb.BuildFlags {
		if b == nil { continue }
		if b.Export != "" || b.Ignore || len(b.OS) > 0 || len(b.Archs) > 0 || len(b.Bits) > 0 { return true }
		if b.Type != "" && b.Type != "link" && b.Type != "export" { return true }
	}
	return false
}
func isSingleCallInlineCandidate(fb *parser.FuncBlock, n *parser.Node) bool {
	if fb == nil || n == nil { return false }
	if fb.Name == nil || fb.Name.String() == "main" { return false }
	if fb.Class != nil || fb.Anon || fb.EnvParam { return false }
	if len(fb.TypeParams) > 0 || hasBlockingBuildFlags(fb) { return false }
	if len(fb.Return) != 1 { return false }
	if len(n.Children) != 1 { return false }
	rb, ok := n.Children[0].Value.(*parser.ReturnBlock)
	if !ok || len(rb.Value) != 1 || rb.Value[0] == nil { return false }
	if containsUnsafeForInline(rb.Value[0]) { return false }
	for _, a := range fb.Args {
		if a == nil || a.Name == nil || a.Name.Length() != 1 { return false }
	}
	return true
}

func containsUnsafeForBlockInline(e *parser.Expression) bool {
	if e == nil { return false }
	if e.Anon != nil { return true }
	// 允许赋值/复合赋值/++/--，block inline 可以安全拼接
	return containsUnsafeForBlockInline(e.Left) || containsUnsafeForBlockInline(e.Right) ||
		anyExpr(e.Index[:], containsUnsafeForBlockInline) ||
		anyExpr(e.ListElems, containsUnsafeForBlockInline) ||
		anyMapExpr(e.MapElems, containsUnsafeForBlockInline)
}

func isSimpleInlineStmt(n *parser.Node) bool {
	if n == nil { return false }
	switch v := n.Value.(type) {
	case *parser.VarBlock:
		if v.Value != nil && containsUnsafeForBlockInline(v.Value) { return false }
		return true
	case *parser.Expression:
		if containsUnsafeForBlockInline(v) { return false }
		return true
	case *parser.Build:
		return true // build link/arch 等在内联后无意义但无害
	default:
		_ = v
		return false
	}
}

func isInlineCandidate(fb *parser.FuncBlock, n *parser.Node) bool {
	if fb == nil || n == nil {
		return false
	}
	if fb.Name == nil || fb.Name.String() == "main" {
		return false
	}
	if len(fb.Args) > 6 {
		return false
	}
	if len(fb.Return) != 1 {
		return false
	}
	if fb.Class != nil || fb.Anon || fb.EnvParam {
		return false
	}
	if len(fb.TypeParams) > 0 {
		return false
	}
	if hasBlockingBuildFlags(fb) {
		return false
	}
	// 体内必须只有一个 ReturnBlock，无其他语句/控制流
	if len(n.Children) != 1 {
		return false
	}
	rb, ok := n.Children[0].Value.(*parser.ReturnBlock)
	if !ok || len(rb.Value) != 1 || rb.Value[0] == nil {
		return false
	}
	ret := rb.Value[0]
	if exprHasCall(ret) {
		// 允许? 调用可能有副作用且内联会放大；保守不允许
		return false
	}
	if containsUnsafeForInline(ret) {
		return false
	}
	// 参数检查：每个参数在 ret 中使用次数 <=1 或实参在调用时必须纯（调用点检查）
	// 这里仅检查函数本身形状；调用点再检查实参纯度/使用次数
	for _, a := range fb.Args {
		if a == nil || a.Name == nil || a.Name.Length() != 1 {
			return false
		}
	}
	return true
}

func containsUnsafeForInline(e *parser.Expression) bool {
	if e == nil {
		return false
	}
	if e.Anon != nil {
		return true
	}
	// 赋值、++、-- 不允许
	if e.Separator == "=" || isCompoundAssign(e.Separator) || e.Separator == "++" || e.Separator == "--" {
		return true
	}
	return containsUnsafeForInline(e.Left) || containsUnsafeForInline(e.Right) ||
		anyExpr(e.Index[:], containsUnsafeForInline) ||
		anyExpr(e.ListElems, containsUnsafeForInline) ||
		anyMapExpr(e.MapElems, containsUnsafeForInline)
}

func anyExpr(xs []*parser.Expression, f func(*parser.Expression) bool) bool {
	for _, x := range xs {
		if f(x) {
			return true
		}
	}
	return false
}

func anyMapExpr(xs []parser.MapEntry, f func(*parser.Expression) bool) bool {
	for _, x := range xs {
		if f(x.Key) || f(x.Value) {
			return true
		}
	}
	return false
}

func (o *opt) inlineInExpr(e *parser.Expression, candidates map[*parser.FuncBlock]*parser.FuncBlock) {
	if e == nil {
		return
	}
	// postorder
	o.inlineInExpr(e.Left, candidates)
	o.inlineInExpr(e.Right, candidates)
	for i := range e.Index {
		o.inlineInExpr(e.Index[i], candidates)
	}
	for i := range e.ListElems {
		o.inlineInExpr(e.ListElems[i], candidates)
	}
	for i := range e.MapElems {
		o.inlineInExpr(e.MapElems[i].Key, candidates)
		o.inlineInExpr(e.MapElems[i].Value, candidates)
	}
	if e.Call != nil {
		for _, a := range e.Call.Args {
			if a != nil && a.Value != nil {
				o.inlineInExpr(a.Value, candidates)
			}
		}
		if repl := o.tryInlineCall(e.Call, candidates); repl != nil {
			// 用 repl 替换 e 的内容，保留原 Father
			father := e.Father
			*e = *repl
			e.Father = father
			o.mark()
		}
	}
}

func (o *opt) tryInlineCall(cb *parser.CallBlock, candidates map[*parser.FuncBlock]*parser.FuncBlock) *parser.Expression {
	if cb == nil || cb.Func == nil {
		return nil
	}
	fb, ok := candidates[cb.Func]
	if !ok {
		return nil
	}
	if len(cb.Args) != len(fb.Args) {
		return nil
	}
	bodyNode := fb.Node
	if bodyNode == nil || len(bodyNode.Children) != 1 {
		return nil
	}
	rb, ok := bodyNode.Children[0].Value.(*parser.ReturnBlock)
	if !ok || len(rb.Value) != 1 || rb.Value[0] == nil {
		return nil
	}
	retExpr := rb.Value[0]

	// 参数使用检查：拒绝不安全替换形态（字段访问/索引/复合名/非纯多次使用）
	uses := map[string]int{}
	unsafe := map[string]bool{}
	for _, a := range fb.Args {
		if a != nil && a.Name != nil && a.Name.Length() == 1 {
			uses[a.Name.First()] = 0
		}
	}
	countParamUses(retExpr, uses, unsafe)
	for _, a := range fb.Args {
		if a == nil || a.Name == nil || a.Name.Length() != 1 {
			return nil
		}
		name := a.Name.First()
		if unsafe[name] {
			return nil
		}
		cnt := uses[name]
		if cnt == 0 {
			continue
		}
		argExpr := argExprForParam(cb, fb, a, name)
		if argExpr == nil {
			return nil
		}
		if cnt > 1 && !isPureExpr(argExpr) {
			return nil
		}
		if paramHasFieldAccess(retExpr, name) && !isSimpleVarExpr(argExpr) {
			return nil
		}
	}

	repl := cloneExpr(retExpr)
	for i, fa := range fb.Args {
		name := fa.Name.First()
		argExpr := argExprForParam(cb, fb, fa, name)
		if argExpr == nil {
			if i < len(cb.Args) && cb.Args[i] != nil {
				argExpr = cb.Args[i].Value
			}
		}
		if argExpr != nil {
			repl = substParam(repl, name, argExpr)
		}
	}
	repl.SetChecked(true)
	return repl
}

func argExprForParam(cb *parser.CallBlock, fb *parser.FuncBlock, fa *parser.ArgBlock, name string) *parser.Expression {
	for _, ca := range cb.Args {
		if ca != nil && ca.Name != nil && ca.Name.First() == name && ca.Value != nil {
			return ca.Value
		}
	}
	for i, a := range fb.Args {
		if a == fa && i < len(cb.Args) && cb.Args[i] != nil {
			return cb.Args[i].Value
		}
	}
	return nil
}

func countParamUses(e *parser.Expression, uses map[string]int, unsafe map[string]bool) {
	if e == nil {
		return
	}
	if e.Var != nil && e.Var.Name != nil && e.Var.Name.Length() >= 1 && e.Var.Value == nil {
		name := e.Var.Name.First()
		if _, ok := uses[name]; ok {
			uses[name]++
			// 安全形态：简单变量 t，或字段访问 t.f（实参为简单变量时可改写 Name）
			// 不安全：索引、调用、Separator 非空、或其它复杂形态
			hasIdx := false
			for _, ix := range e.Index {
				if ix != nil {
					hasIdx = true
					break
				}
			}
			if e.Separator != "" || hasIdx || e.Call != nil {
				unsafe[name] = true
			}
			// t.f.g 形式 Name 长度>2 也允许? 先保守允许 Length>=2；实参必须简单变量已在调用点检查
		}
	}
	if e.Var != nil && e.Var.Value != nil {
		countParamUses(e.Var.Value, uses, unsafe)
	}
	countParamUses(e.Left, uses, unsafe)
	countParamUses(e.Right, uses, unsafe)
	for _, ix := range e.Index {
		countParamUses(ix, uses, unsafe)
	}
	for _, le := range e.ListElems {
		countParamUses(le, uses, unsafe)
	}
	for _, me := range e.MapElems {
		countParamUses(me.Key, uses, unsafe)
		countParamUses(me.Value, uses, unsafe)
	}
	if e.Call != nil {
		for _, a := range e.Call.Args {
			if a != nil {
				countParamUses(a.Value, uses, unsafe)
			}
		}
	}
}

func paramHasFieldAccess(e *parser.Expression, name string) bool {
	if e == nil {
		return false
	}
	if e.Var != nil && e.Var.Value == nil && e.Var.Name != nil && e.Var.Name.Length() > 1 && e.Var.Name.First() == name {
		return true
	}
	if e.Var != nil && e.Var.Value != nil && paramHasFieldAccess(e.Var.Value, name) {
		return true
	}
	for _, ix := range e.Index {
		if paramHasFieldAccess(ix, name) { return true }
	}
	for _, le := range e.ListElems {
		if paramHasFieldAccess(le, name) { return true }
	}
	for _, me := range e.MapElems {
		if paramHasFieldAccess(me.Key, name) || paramHasFieldAccess(me.Value, name) { return true }
	}
	if e.Call != nil {
		for _, a := range e.Call.Args {
			if a != nil && paramHasFieldAccess(a.Value, name) { return true }
		}
	}
	return paramHasFieldAccess(e.Left, name) || paramHasFieldAccess(e.Right, name)
}


func substParam(e *parser.Expression, name string, arg *parser.Expression) *parser.Expression {
	if e == nil {
		return nil
	}
	if e.Var != nil && e.Var.Value == nil && e.Var.Name != nil && e.Var.Name.Length() >= 1 && e.Separator == "" && e.Var.Name.First() == name {
		hasIdx0 := false
		for _, ix := range e.Index { if ix != nil { hasIdx0 = true; break } }
		if e.Var.Name.Length() == 1 && !hasIdx0 && e.Call == nil {
			return cloneExpr(arg)
		}
		// 字段访问：t.sec，实参是简单变量 v => v.sec
		hasIdx := false
		for _, ix := range e.Index {
			if ix != nil { hasIdx = true; break }
		}
		if e.Var.Name.Length() > 1 && !hasIdx && e.Call == nil && isSimpleVarExpr(arg) {
			ne := cloneExpr(e)
			newName := make(parser.Name, 0, ne.Var.Name.Length())
			argName := arg.Var.Name[0]
			newName = append(newName, argName)
			for i := 1; i < len(ne.Var.Name); i++ {
				newName = append(newName, ne.Var.Name[i])
			}
			ne.Var.Name = newName
			ne.Var.Define = arg.Var.Define
			ne.Var.Offset = arg.Var.Offset
			ne.Var.IsGlobal = arg.Var.IsGlobal
			ne.Var.IsConst = arg.Var.IsConst
			ne.Var.Type = arg.Var.Type
			ne.Var.IsInitialized = arg.Var.IsInitialized
			ne.Var.Used = true
			ne.SetChecked(false)
			return ne
		}
	}
	if e.Var != nil && e.Var.Value != nil {
		e.Var.Value = substParam(e.Var.Value, name, arg)
	}
	e.Left = substParam(e.Left, name, arg)
	if e.Left != nil {
		e.Left.Father = e
	}
	e.Right = substParam(e.Right, name, arg)
	if e.Right != nil {
		e.Right.Father = e
	}
	for i := range e.Index {
		e.Index[i] = substParam(e.Index[i], name, arg)
		if e.Index[i] != nil {
			e.Index[i].Father = e
		}
	}
	for i := range e.ListElems {
		e.ListElems[i] = substParam(e.ListElems[i], name, arg)
	}
	for i := range e.MapElems {
		e.MapElems[i].Key = substParam(e.MapElems[i].Key, name, arg)
		e.MapElems[i].Value = substParam(e.MapElems[i].Value, name, arg)
	}
	if e.Call != nil {
		for _, a := range e.Call.Args {
			if a != nil && a.Value != nil {
				a.Value = substParam(a.Value, name, arg)
			}
		}
	}
	return e
}
func isDirectCallExpr(e *parser.Expression) bool {
	return e != nil && e.Call != nil && e.Separator == "" && e.Left == nil && e.Right == nil && e.Var == nil
}

func (o *opt) tryBlockInline(n *parser.Node, candidates map[*parser.FuncBlock]*parser.FuncBlock) []*parser.Node {
	if n == nil { return nil }
	vb, ok := n.Value.(*parser.VarBlock)
	if !ok { return nil }
	if !isDirectCallExpr(vb.Value) { return nil }
	call := vb.Value.Call
	if call.Func == nil { return nil }
	fb, ok2 := candidates[call.Func]
	if !ok2 {
		if call.Func.Name!=nil { ln:=call.Func.Name.Last(); if ln=="fromI64"||ln=="toCstring"||ln=="len" { println("[MISS]",ln) } }
		return nil
	}
	dbg := fb.Name!=nil && (fb.Name.Last()=="fromI64"||fb.Name.Last()=="toCstring"||fb.Name.Last()=="len")
	if len(fb.Node.Children) <= 1 { if dbg { println("[BI] single") }; return nil }
	if len(call.Args) != len(fb.Args) { if dbg { println("[BI] nargs") }; return nil }
	// build param->arg map, require pure args for multi-use
	uses := map[string]int{}
	unsafeP := map[string]bool{}
	for _, a := range fb.Args {
		if a != nil && a.Name != nil && a.Name.Length() == 1 { uses[a.Name.First()] = 0 }
	}
	for _, c := range fb.Node.Children { countParamUsesInNode(c, uses, unsafeP) }
	argMap := map[string]*parser.Expression{}
	for _, fa := range fb.Args {
		name := fa.Name.First()
		if unsafeP[name] { return nil }
		cnt := uses[name]
		argExpr := argExprForParam(call, fb, fa, name)
		if argExpr == nil { return nil }
		if cnt > 1 && !isPureExpr(argExpr) { return nil }
		if cnt > 0 { argMap[name] = argExpr }
	}
	// clone body
	var repls []*parser.Node
	remap := map[*parser.VarBlock]*parser.VarBlock{}
	for _, c := range fb.Node.Children {
		nc := cloneNodeDeep(c)
		collectVarRemap(c, nc, remap)
		repls = append(repls, nc)
	}
	for _, nc := range repls { fixupVarRemap(nc, remap) }
	for _, nc := range repls { substParamsInNode(nc, argMap) }
	// replace final ret with assignment to vb
	last := repls[len(repls)-1]
	rb, ok := last.Value.(*parser.ReturnBlock)
	if !ok || len(rb.Value) != 1 { return nil }
	retExpr := rb.Value[0]
	if vb.IsDefine {
		// keep define, assign ret
		defNode := &parser.Node{Value: &parser.VarBlock{Name: vb.Name, IsDefine: true, Type: vb.Type, Define: vb.Define, StartCursor: vb.StartCursor}, Father: n.Father}
		defVB := defNode.Value.(*parser.VarBlock)
		defVB.Define = parser.FindResult{Value: defVB, Type: parser.FindTypeVar, Node: defNode}
		asn := makeAssignVar(defVB, retExpr, vb.Type)
		asn.Father = n.Father
		newNodes := []*parser.Node{defNode}
		for _, r := range repls[:len(repls)-1] { r.Father = n.Father; newNodes = append(newNodes, r) }
		asn.Value.(*parser.VarBlock).Define = parser.FindResult{Value: defVB, Type: parser.FindTypeVar, Node: defNode}
		newNodes = append(newNodes, asn)
		repls = newNodes
	} else {
		// assign to existing var
		asn := &parser.Node{Value: &parser.VarBlock{Name: vb.Name, IsDefine: false, Type: vb.Type, Value: retExpr, Define: vb.Define}, Father: n.Father}
		newNodes := make([]*parser.Node, 0, len(repls))
		for _, r := range repls[:len(repls)-1] { r.Father = n.Father; newNodes = append(newNodes, r) }
		newNodes = append(newNodes, asn)
		repls = newNodes
	}
	for _, r := range repls { r.Father = n.Father; setFatherRec(r) }
	delete(candidates, fb)
	return repls
}

func setFatherRec(n *parser.Node) {
	if n == nil { return }
	for _, c := range n.Children { c.Father = n; setFatherRec(c) }
	if ib, ok := n.Value.(*parser.IfBlock); ok && ib.ElseBlock != nil { ib.ElseBlock.Father = n; setFatherRec(ib.ElseBlock) }
}

func countParamUsesInNode(n *parser.Node, uses map[string]int, unsafe map[string]bool) {
	if n == nil { return }
	switch v := n.Value.(type) {
	case *parser.VarBlock:
		if v.Value != nil { countParamUses(v.Value, uses, unsafe) }
	case *parser.ReturnBlock:
		for _, e := range v.Value { countParamUses(e, uses, unsafe) }
	case *parser.Expression:
		countParamUses(v, uses, unsafe)
	case *parser.CallBlock:
		for _, a := range v.Args { if a != nil { countParamUses(a.Value, uses, unsafe) } }
	case *parser.IfBlock:
		countParamUses(v.Condition, uses, unsafe)
	case *parser.ForBlock:
		if v.Init != nil { countParamUses(v.Init, uses, unsafe) }
		countParamUses(v.Condition, uses, unsafe); countParamUses(v.Increment, uses, unsafe); countParamUses(v.Range, uses, unsafe)
	}
	for _, c := range n.Children { countParamUsesInNode(c, uses, unsafe) }
	if ib, ok := n.Value.(*parser.IfBlock); ok && ib.ElseBlock != nil { countParamUsesInNode(ib.ElseBlock, uses, unsafe) }
}

func substParamsInNode(n *parser.Node, argMap map[string]*parser.Expression) {
	if n == nil { return }
	switch v := n.Value.(type) {
	case *parser.VarBlock:
		if v.Value != nil {
			for name, arg := range argMap { v.Value = substParam(v.Value, name, arg) }
		}
	case *parser.ReturnBlock:
		for i, e := range v.Value {
			for name, arg := range argMap { e = substParam(e, name, arg) }
			v.Value[i] = e
		}
	case *parser.Expression:
		for name, arg := range argMap { nv := substParam(v, name, arg); if nv != v { *v = *nv } }
	case *parser.CallBlock:
		for _, a := range v.Args { if a != nil && a.Value != nil { for name, arg := range argMap { a.Value = substParam(a.Value, name, arg) } } }
	case *parser.IfBlock:
		for name, arg := range argMap { v.Condition = substParam(v.Condition, name, arg) }
	case *parser.ForBlock:
		for name, arg := range argMap {
			if v.Init != nil { v.Init = substParam(v.Init, name, arg) }
			v.Condition = substParam(v.Condition, name, arg)
			v.Increment = substParam(v.Increment, name, arg)
			v.Range = substParam(v.Range, name, arg)
		}
	}
	for _, c := range n.Children { substParamsInNode(c, argMap) }
	if ib, ok := n.Value.(*parser.IfBlock); ok && ib.ElseBlock != nil { substParamsInNode(ib.ElseBlock, argMap) }
}

func cloneNodeDeep(n *parser.Node) *parser.Node {
	if n == nil { return nil }
	nc := *n
	nc.Children = nil
	nc.Father = nil
	// shallow clone value; expressions inside will be cloned by substParam/cloneExpr on use
	switch v := n.Value.(type) {
	case *parser.VarBlock:
		vb := *v
		if v.Value != nil { vb.Value = cloneExpr(v.Value) }
		vb.Offset = 0
		vb.MultiOffsets = nil
		nc.Value = &vb
		if vb.IsDefine {
			vb.Define = parser.FindResult{Value: &vb, Type: parser.FindTypeVar, Node: &nc}
		}
	case *parser.ReturnBlock:
		rb := *v
		rb.Value = make([]*parser.Expression, len(v.Value))
		for i, e := range v.Value { rb.Value[i] = cloneExpr(e) }
		nc.Value = &rb
	case *parser.Expression:
		nc.Value = cloneExpr(v)
	case *parser.CallBlock:
		cb := *v
		if len(v.Args) > 0 {
			cb.Args = make([]*parser.ArgBlock, len(v.Args))
			for i, a := range v.Args {
				if a == nil { continue }
				ac := *a
				if a.Value != nil { ac.Value = cloneExpr(a.Value) }
				cb.Args[i] = &ac
			}
		}
		nc.Value = &cb
	case *parser.IfBlock:
		ib := *v
		if v.Condition != nil { ib.Condition = cloneExpr(v.Condition) }
		nc.Value = &ib
	default:
		// conservative: keep as-is
		nc.Value = n.Value
	}
	for _, c := range n.Children {
		cc := cloneNodeDeep(c)
		cc.Father = &nc
		nc.Children = append(nc.Children, cc)
	}
	if ib, ok := n.Value.(*parser.IfBlock); ok && ib.ElseBlock != nil {
		ec := cloneNodeDeep(ib.ElseBlock)
		ec.Father = &nc
		if ib2, ok2 := nc.Value.(*parser.IfBlock); ok2 { ib2.ElseBlock = ec }
	}
	return &nc
}
func collectVarRemap(oldN, newN *parser.Node, remap map[*parser.VarBlock]*parser.VarBlock) {
	if oldN == nil || newN == nil { return }
	if ov, ok := oldN.Value.(*parser.VarBlock); ok {
		if nv, ok2 := newN.Value.(*parser.VarBlock); ok2 && ov.IsDefine {
			remap[ov] = nv
		}
	}
	for i := range oldN.Children {
		if i < len(newN.Children) { collectVarRemap(oldN.Children[i], newN.Children[i], remap) }
	}
	if oib, ok := oldN.Value.(*parser.IfBlock); ok {
		if nib, ok2 := newN.Value.(*parser.IfBlock); ok2 && oib.ElseBlock != nil && nib.ElseBlock != nil {
			collectVarRemap(oib.ElseBlock, nib.ElseBlock, remap)
		}
	}
}

func fixupVarRemap(n *parser.Node, remap map[*parser.VarBlock]*parser.VarBlock) {
	if n == nil || len(remap) == 0 { return }
	fixupExpr := func(e *parser.Expression) {}
	fixupExpr = func(e *parser.Expression) {
		if e == nil { return }
		if e.Var != nil {
			if dv, ok := e.Var.Define.Value.(*parser.VarBlock); ok {
				if nv, ok2 := remap[dv]; ok2 {
					e.Var.Define.Value = nv
					e.Var.Define.Node = nv.Define.Node
				}
			}
			if e.Var.Value != nil { fixupExpr(e.Var.Value) }
		}
		if e.Call != nil {
			for _, a := range e.Call.Args { if a != nil { fixupExpr(a.Value) } }
		}
		fixupExpr(e.Left); fixupExpr(e.Right)
		for _, ix := range e.Index { fixupExpr(ix) }
		for _, le := range e.ListElems { fixupExpr(le) }
		for _, me := range e.MapElems { fixupExpr(me.Key); fixupExpr(me.Value) }
	}
	switch v := n.Value.(type) {
	case *parser.VarBlock:
		if v.Value != nil { fixupExpr(v.Value) }
	case *parser.ReturnBlock:
		for _, e := range v.Value { fixupExpr(e) }
	case *parser.Expression:
		fixupExpr(v)
	case *parser.CallBlock:
		for _, a := range v.Args { if a != nil { fixupExpr(a.Value) } }
	case *parser.IfBlock:
		fixupExpr(v.Condition)
	case *parser.ForBlock:
		if v.Init != nil { fixupExpr(v.Init) }
		fixupExpr(v.Condition); fixupExpr(v.Increment); fixupExpr(v.Range)
	}
	for _, c := range n.Children { fixupVarRemap(c, remap) }
	if ib, ok := n.Value.(*parser.IfBlock); ok && ib.ElseBlock != nil { fixupVarRemap(ib.ElseBlock, remap) }
}
