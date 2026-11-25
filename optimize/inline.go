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
	candidates := map[*parser.FuncBlock]*parser.FuncBlock{}
	// 收集候选
	var collect func(*parser.Node)
	collect = func(n *parser.Node) {
		if n == nil {
			return
		}
		if fb, ok := n.Value.(*parser.FuncBlock); ok {
			if isInlineCandidate(fb, n) {
				candidates[fb] = fb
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
			prev := o.curFunc
			if fb.Name != nil {
				o.curFunc = fb.Name.String()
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
		for _, c := range n.Children {
			walk(c)
		}
		if ib, ok := n.Value.(*parser.IfBlock); ok && ib.ElseBlock != nil {
			walk(ib.ElseBlock)
		}
	}
	walk(root)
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
	if len(fb.BuildFlags) > 0 {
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
	// 取返回表达式
	// 找到 fb 对应 node? candidates key is fb; we need body. fb.Node? FuncBlock has Node? maybe
	bodyNode := fb.Node
	if bodyNode == nil {
		return nil
	}
	if len(bodyNode.Children) != 1 {
		return nil
	}
	rb, ok := bodyNode.Children[0].Value.(*parser.ReturnBlock)
	if !ok || len(rb.Value) != 1 || rb.Value[0] == nil {
		return nil
	}
	retExpr := rb.Value[0]

	// 参数使用次数检查
	uses := map[string]int{}
	countParamUses(retExpr, uses)
	for _, a := range fb.Args {
		name := a.Name.First()
		cnt := uses[name]
		if cnt == 0 {
			continue
		}
		// 找实参
		var argExpr *parser.Expression
		for _, ca := range cb.Args {
			if ca != nil && ca.Name != nil && ca.Name.First() == name {
				argExpr = ca.Value
				break
			}
		}
		if argExpr == nil {
			// 按位置匹配
			for i, fa := range fb.Args {
				if fa == a && i < len(cb.Args) && cb.Args[i] != nil {
					argExpr = cb.Args[i].Value
				}
			}
		}
		if argExpr == nil {
			return nil
		}
		if cnt > 1 && !isPureExpr(argExpr) {
			return nil
		}
	}

	// 替换
	repl := cloneExpr(retExpr)
	for i, fa := range fb.Args {
		name := fa.Name.First()
		var argExpr *parser.Expression
		if i < len(cb.Args) && cb.Args[i] != nil {
			argExpr = cb.Args[i].Value
		}
		// 也尝试按名匹配
		for _, ca := range cb.Args {
			if ca != nil && ca.Name != nil && ca.Name.First() == name && ca.Value != nil {
				argExpr = ca.Value
				break
			}
		}
		if argExpr != nil {
			repl = substParam(repl, name, argExpr)
		}
	}
	repl.SetChecked(true)
	return repl
}

func countParamUses(e *parser.Expression, uses map[string]int) {
	if e == nil {
		return
	}
	if e.Var != nil && e.Var.Name != nil && e.Var.Name.Length() == 1 && e.Separator == "" {
		uses[e.Var.Name.First()]++
	}
	if e.Var != nil && e.Var.Value != nil {
		countParamUses(e.Var.Value, uses)
	}
	countParamUses(e.Left, uses)
	countParamUses(e.Right, uses)
	for _, ix := range e.Index {
		countParamUses(ix, uses)
	}
	for _, le := range e.ListElems {
		countParamUses(le, uses)
	}
	for _, me := range e.MapElems {
		countParamUses(me.Key, uses)
		countParamUses(me.Value, uses)
	}
	if e.Call != nil {
		for _, a := range e.Call.Args {
			if a != nil {
				countParamUses(a.Value, uses)
			}
		}
	}
}

func substParam(e *parser.Expression, name string, arg *parser.Expression) *parser.Expression {
	if e == nil {
		return nil
	}
	if e.Var != nil && e.Var.Value == nil && e.Var.Name != nil && e.Var.Name.Length() == 1 && e.Separator == "" && e.Var.Name.First() == name {
		return cloneExpr(arg)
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
