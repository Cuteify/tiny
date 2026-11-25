package optimize

import (
	"cuteify/parser"
)

// constCopyPropagate 在直线块上做保守常量/拷贝传播。
// 无 CFG：遇到循环/条件分支时递归进入子作用域，分支后保守失效被子作用域修改的变量。
func (o *opt) constCopyPropagate(root *parser.Node) {
	var walkFn func(*parser.Node)
	walkFn = func(n *parser.Node) {
		if n == nil {
			return
		}
		if fb, ok := n.Value.(*parser.FuncBlock); ok {
			prev := o.curFunc
			if fb.Name != nil {
				o.curFunc = fb.Name.String()
			}
			info := collectUseDef(n)
			env := newPropEnv(nil, info)
			o.propBlock(n, env, info)
			o.curFunc = prev
			return
		}
		for _, c := range n.Children {
			walkFn(c)
		}
	}
	walkFn(root)
}

type propEnv struct {
	parent *propEnv
	consts map[string]constVal // var -> const
	copies map[string]string   // var -> var
	defs   map[string]bool
	info   *UseDefInfo
}

func newPropEnv(parent *propEnv, info *UseDefInfo) *propEnv {
	return &propEnv{parent: parent, consts: map[string]constVal{}, copies: map[string]string{}, defs: map[string]bool{}, info: info}
}

func (e *propEnv) getConst(name string) (constVal, bool) {
	for cur := e; cur != nil; cur = cur.parent {
		if v, ok := cur.consts[name]; ok {
			return v, true
		}
		if cp, ok := cur.copies[name]; ok {
			return cur.getConst(cp)
		}
		if cur.defs[name] {
			return constVal{}, false
		}
	}
	return constVal{}, false
}

func (e *propEnv) getCopy(name string) (string, bool) {
	for cur := e; cur != nil; cur = cur.parent {
		if cp, ok := cur.copies[name]; ok {
			return cp, true
		}
		if cur.defs[name] {
			return "", false
		}
	}
	return "", false
}

func (e *propEnv) invalidate(name string) {
	if name == "" {
		return
	}
	e.defs[name] = true
	delete(e.consts, name)
	delete(e.copies, name)
	// 失效依赖该 name 的拷贝
	for cur := e; cur != nil; cur = cur.parent {
		for k, v := range cur.copies {
			if v == name {
				delete(cur.copies, k)
			}
		}
		for k, cv := range cur.consts {
			_ = k
			_ = cv
		}
	}
}

func (e *propEnv) invalidateBarrier() {
	// 调用/未知副作用：失效全局和取址变量
	for cur := e; cur != nil; cur = cur.parent {
		for k := range cur.consts {
			if e.info == nil || e.info.Global[k] || e.info.AddrTaken[k] {
				delete(cur.consts, k)
			}
		}
		for k, v := range cur.copies {
			if e.info == nil || e.info.Global[k] || e.info.AddrTaken[k] || e.info.Global[v] || e.info.AddrTaken[v] {
				delete(cur.copies, k)
			}
		}
	}
}

func (o *opt) propBlock(n *parser.Node, env *propEnv, info *UseDefInfo) {
	for i, c := range n.Children {
		o.propNode(c, env, info)
		// 如果子节点是控制流，保守失效其修改的变量
		if _, ok := c.Value.(*parser.IfBlock); ok {
			mod := map[string]bool{}
			collectAllDefsNode(c, mod)
			for m := range mod {
				env.invalidate(m)
			}
		}
		if _, ok := c.Value.(*parser.ForBlock); ok {
			mod := map[string]bool{}
			collectAllDefsNode(c, mod)
			for m := range mod {
				env.invalidate(m)
			}
		}
		if _, ok := c.Value.(*parser.SwitchBlock); ok {
			mod := map[string]bool{}
			collectAllDefsNode(c, mod)
			for m := range mod {
				env.invalidate(m)
			}
		}
		_ = i
	}
}

func (o *opt) propNode(n *parser.Node, env *propEnv, info *UseDefInfo) {
	if n == nil {
		return
	}
	switch v := n.Value.(type) {
	case *parser.VarBlock:
		o.propExprInVar(v, env)
		name := varName(v)
		if name != "" {
			env.invalidate(name)
			if v.IsDefine && !v.IsGlobal && !v.IsConst && info != nil && !info.AddrTaken[name] && !info.Global[name] {
				if v.Value != nil && v.Value.IsConst() && isScalarConst(v.Value) {
					env.consts[name] = constFromExpr(v.Value)
					delete(env.defs, name)
				} else if v.Value != nil && isSimpleVarExpr(v.Value) {
					src := v.Value.Var.Name.First()
					if src != name {
						env.copies[name] = src
						delete(env.defs, name)
					}
				}
			}
		}
	case *parser.Expression:
		repl := o.propExpr(v, env)
		if repl != v {
			n.Value = repl
			v = repl
		}
		// 赋值更新环境
		o.updateEnvFromExpr(v, env, info)
	case *parser.ReturnBlock:
		for i, e := range v.Value {
			v.Value[i] = o.propExpr(e, env)
		}
	case *parser.CallBlock:
		o.propCall(v, env)
		env.invalidateBarrier()
	case *parser.IfBlock:
		if v.Condition != nil {
			v.Condition = o.propExpr(v.Condition, env)
		}
		// then
		thenEnv := newPropEnv(env, info)
		for _, c := range n.Children {
			o.propNode(c, thenEnv, info)
		}
		if v.Else && v.ElseBlock != nil {
			elseEnv := newPropEnv(env, info)
			o.propNode(v.ElseBlock, elseEnv, info)
		}
		mod := map[string]bool{}
		collectAllDefsNode(n, mod)
		for m := range mod {
			env.invalidate(m)
		}
	case *parser.ForBlock:
		if v.Init != nil {
			v.Init = o.propExpr(v.Init, env)
			o.updateEnvFromExpr(v.Init, env, info)
		}
		if v.Range != nil {
			v.Range = o.propExpr(v.Range, env)
		}
		// 循环体保守：失效所有被修改的变量
		mod := map[string]bool{}
		collectAllDefsNode(n, mod)
		for _, rn := range v.RangeNames {
			if name := varName(rn); name != "" {
				mod[name] = true
			}
		}
		for m := range mod {
			env.invalidate(m)
		}
		bodyEnv := newPropEnv(env, info)
		if v.Condition != nil {
			v.Condition = o.propExpr(v.Condition, bodyEnv)
		}
		for _, c := range n.Children {
			o.propNode(c, bodyEnv, info)
		}
		if v.Increment != nil {
			v.Increment = o.propExpr(v.Increment, bodyEnv)
		}
	case *parser.SwitchBlock:
		if v.Target != nil {
			v.Target = o.propExpr(v.Target, env)
		}
		mod := map[string]bool{}
		collectAllDefsNode(n, mod)
		for m := range mod {
			env.invalidate(m)
		}
		for _, c := range n.Children {
			o.propNode(c, newPropEnv(env, info), info)
		}
	case *parser.CaseBlock:
		for i, e := range v.Values {
			v.Values[i] = o.propExpr(e, env)
		}
		for _, c := range n.Children {
			o.propNode(c, env, info)
		}
	case *parser.ElseBlock:
		if v.IfCondition != nil {
			v.IfCondition = o.propExpr(v.IfCondition, env)
		}
		for _, c := range n.Children {
			o.propNode(c, env, info)
		}
	default:
		for _, c := range n.Children {
			o.propNode(c, env, info)
		}
	}
}

func (o *opt) propExprInVar(v *parser.VarBlock, env *propEnv) {
	if v.Value != nil {
		v.Value = o.propExpr(v.Value, env)
	}
}

func (o *opt) propCall(c *parser.CallBlock, env *propEnv) {
	if c == nil {
		return
	}
	for _, a := range c.Args {
		if a != nil && a.Value != nil {
			a.Value = o.propExpr(a.Value, env)
		}
	}
	for _, a := range c.VariadicArgs {
		if a != nil && a.Value != nil {
			a.Value = o.propExpr(a.Value, env)
		}
	}
}

func (o *opt) propExpr(e *parser.Expression, env *propEnv) *parser.Expression {
	if e == nil {
		return nil
	}
	// 先替换叶子变量（不替换赋值目标）
	isAssign := e.Separator == "=" || isCompoundAssign(e.Separator) || e.Separator == "++" || e.Separator == "--"
	if e.Separator == "" && e.Var != nil && e.Var.Value == nil && e.Var.Name != nil && e.Var.Name.Length() == 1 {
		name := e.Var.Name.First()
		if cv, ok := env.getConst(name); ok {
			if repl := constValToExpr(cv, e.Type); repl != nil {
				o.mark()
				return repl
			}
		}
		if src, ok := env.getCopy(name); ok {
			if cv, ok2 := env.getConst(src); ok2 {
				if repl := constValToExpr(cv, e.Type); repl != nil {
					o.mark()
					return repl
				}
			}
		}
	}

	if e.Left != nil && !isAssign {
		e.Left = o.propExpr(e.Left, env)
		if e.Left != nil {
			e.Left.Father = e
		}
	} else if e.Left != nil && isAssign {
		// 赋值左侧：只处理索引/字段子表达式，不替换根变量
		o.propExprLHS(e.Left, env)
	}
	if e.Right != nil {
		e.Right = o.propExpr(e.Right, env)
		if e.Right != nil {
			e.Right.Father = e
		}
	}
	for i := range e.Index {
		if e.Index[i] != nil {
			e.Index[i] = o.propExpr(e.Index[i], env)
			if e.Index[i] != nil {
				e.Index[i].Father = e
			}
		}
	}
	for i := range e.ListElems {
		e.ListElems[i] = o.propExpr(e.ListElems[i], env)
	}
	for i := range e.MapElems {
		e.MapElems[i].Key = o.propExpr(e.MapElems[i].Key, env)
		e.MapElems[i].Value = o.propExpr(e.MapElems[i].Value, env)
	}
	if e.Var != nil && e.Var.Value != nil {
		e.Var.Value = o.propExpr(e.Var.Value, env)
	}
	if e.Call != nil {
		o.propCall(e.Call, env)
		env.invalidateBarrier()
	}
	return e
}

func (o *opt) propExprLHS(e *parser.Expression, env *propEnv) {
	if e == nil {
		return
	}
	// 不替换根变量名，只传播索引/字段访问中的子表达式
	if e.Var != nil && e.Var.Value != nil {
		e.Var.Value = o.propExpr(e.Var.Value, env)
		return
	}
	if e.Separator == "" && e.Var != nil {
		// 简单变量或字段基：传播索引
		for i := range e.Index {
			e.Index[i] = o.propExpr(e.Index[i], env)
		}
		return
	}
	// 复杂 LHS（如 (*p).f）保守处理
	if e.Left != nil {
		e.Left = o.propExpr(e.Left, env)
	}
	if e.Right != nil {
		e.Right = o.propExpr(e.Right, env)
	}
	for i := range e.Index {
		e.Index[i] = o.propExpr(e.Index[i], env)
	}
}

func (o *opt) updateEnvFromExpr(e *parser.Expression, env *propEnv, info *UseDefInfo) {
	if e == nil {
		return
	}
	if e.Var != nil && e.Var.Value != nil {
		name := varName(e.Var)
		if name != "" {
			env.invalidate(name)
			if !e.Var.IsDefine && !e.Var.IsGlobal && info != nil && !info.AddrTaken[name] && !info.Global[name] {
				if e.Var.Value.IsConst() && isScalarConst(e.Var.Value) {
					env.consts[name] = constFromExpr(e.Var.Value)
					delete(env.defs, name)
				} else if isSimpleVarExpr(e.Var.Value) {
					src := e.Var.Value.Var.Name.First()
					if src != name {
						env.copies[name] = src
						delete(env.defs, name)
					}
				}
			}
		}
		return
	}
	if e.Separator == "=" || isCompoundAssign(e.Separator) || e.Separator == "++" || e.Separator == "--" {
		name := assignedName(e)
		if name != "" {
			env.invalidate(name)
			if e.Separator == "=" && e.Right != nil && info != nil && !info.AddrTaken[name] && !info.Global[name] {
				if e.Right.IsConst() && isScalarConst(e.Right) {
					env.consts[name] = constFromExpr(e.Right)
					delete(env.defs, name)
				} else if isSimpleVarExpr(e.Right) {
					src := e.Right.Var.Name.First()
					if src != name {
						env.copies[name] = src
						delete(env.defs, name)
					}
				}
			}
			return
		}
	}
}

func isSimpleVarExpr(e *parser.Expression) bool {
	return e != nil && e.Separator == "" && e.Var != nil && e.Var.Name != nil && e.Var.Name.Length() == 1 && e.Call == nil
}
