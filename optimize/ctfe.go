package optimize

import (
	"cuteify/parser"
	typeSys "cuteify/type"
	"strings"
)

type ctfeValue struct {
	kind  uint8 // reuse cv* from facts.go
	i64   int64
	f64   float64
	b     bool
	str   string
	valid bool
}

func (v ctfeValue) known() bool { return v.valid }

type ctfeEnv struct {
	parent *ctfeEnv
	vars   map[string]ctfeValue
}

func newCTFEEnv(parent *ctfeEnv) *ctfeEnv {
	return &ctfeEnv{parent: parent, vars: map[string]ctfeValue{}}
}

func (e *ctfeEnv) get(name string) (ctfeValue, bool) {
	for cur := e; cur != nil; cur = cur.parent {
		if v, ok := cur.vars[name]; ok {
			return v, true
		}
	}
	return ctfeValue{}, false
}

func (e *ctfeEnv) set(name string, v ctfeValue) { e.vars[name] = v }
func (e *ctfeEnv) setLocal(name string, v ctfeValue) { e.vars[name] = v }

type ctfeResult struct {
	value ctfeValue
	ret   bool
	brk   bool
	cont  bool
	fail  bool
}

func ctfeOK(v ctfeValue) ctfeResult { v.valid = true; return ctfeResult{value: v} }
func ctfeVoid() ctfeResult          { return ctfeResult{} }
func ctfeFail() ctfeResult          { return ctfeResult{fail: true} }

type ctfeEngine struct {
	analysis *Analysis
	maxSteps int
	steps    int
	depth    int
	maxDepth int
}

func newCTFE(a *Analysis) *ctfeEngine { return &ctfeEngine{analysis: a, maxSteps: 100000, maxDepth: 64} }

func (eng *ctfeEngine) step() bool {
	eng.steps++
	return eng.steps <= eng.maxSteps
}

func (eng *ctfeEngine) evalCall(fi *FnInfo, args []ctfeValue) (ctfeValue, bool) {
	if fi == nil || fi.Func == nil || !fi.Evalable {
		return ctfeValue{}, false
	}
	if len(args) != len(fi.Func.Args) {
		return ctfeValue{}, false
	}
	if eng.depth >= eng.maxDepth {
		return ctfeValue{}, false
	}
	eng.depth++
	defer func() { eng.depth-- }()
	env := newCTFEEnv(nil)
	for i, arg := range fi.Func.Args {
		if arg.Name == nil || arg.Name.Length() != 1 {
			return ctfeValue{}, false
		}
		env.setLocal(arg.Name.First(), args[i])
	}
	res := eng.execNode(fi.Node, env)
	if !res.ret || !res.value.valid {
		// void function with no explicit return? allow void
		if len(fi.Func.Return) == 0 {
			return ctfeValue{valid: true, kind: cvNone}, true
		}
		return ctfeValue{}, false
	}
	return res.value, true
}

func (eng *ctfeEngine) execNode(n *parser.Node, env *ctfeEnv) ctfeResult {
	if n == nil || !eng.step() {
		return ctfeFail()
	}
	switch v := n.Value.(type) {
	case *parser.FuncBlock:
		return eng.execBlock(n.Children, env)
	case *parser.VarBlock:
		return eng.execVar(v, env)
	case *parser.Expression:
		val, ok := eng.evalExpr(v, env)
		if !ok {
			return ctfeFail()
		}
		// 赋值表达式已在 evalExpr 处理副作用
		_ = val
		return ctfeVoid()
	case *parser.ReturnBlock:
		if len(v.Value) == 0 {
			return ctfeResult{ret: true, value: ctfeValue{valid: true, kind: cvNone}}
		}
		val, ok := eng.evalExpr(v.Value[0], env)
		if !ok {
			return ctfeFail()
		}
		return ctfeResult{ret: true, value: val}
	case *parser.IfBlock:
		return eng.execIf(n, v, env)
	case *parser.ForBlock:
		return eng.execFor(n, v, env)
	case *parser.BreakBlock:
		return ctfeResult{brk: true}
	case *parser.ContinueBlock:
		return ctfeResult{cont: true}
	case *parser.ElseBlock:
		return eng.execBlock(n.Children, env)
		default:
		// 未知节点：保守失败
		return ctfeFail()
	}
}

func (eng *ctfeEngine) execBlock(children []*parser.Node, env *ctfeEnv) ctfeResult {
	for _, c := range children {
		r := eng.execNode(c, env)
		if r.fail || r.ret || r.brk || r.cont {
			return r
		}
	}
	return ctfeVoid()
}

func (eng *ctfeEngine) execVar(v *parser.VarBlock, env *ctfeEnv) ctfeResult {
	if v == nil || v.Name == nil || v.Name.Length() != 1 {
		return ctfeFail()
	}
	name := v.Name.First()
	if v.Value == nil {
		env.setLocal(name, zeroValue(v.Type))
		return ctfeResult{}
	}
	val, ok := eng.evalExpr(v.Value, env)
	if !ok {
		return ctfeFail()
	}
	env.setLocal(name, val)
	return ctfeVoid()
}

func zeroValue(t typeSys.Type) ctfeValue {
	if t == nil {
		return ctfeValue{valid: true, kind: cvInt}
	}
	if typeSys.CheckKind(t, "bool") {
		return ctfeValue{valid: true, kind: cvBool}
	}
	if typeSys.CheckKind(t, "string") {
		return ctfeValue{valid: true, kind: cvString, str: ""}
	}
	if typeSys.CheckKind(t, "f32") || typeSys.CheckKind(t, "f64") || typeSys.CheckKind(t, "float") {
		return ctfeValue{valid: true, kind: cvFloat}
	}
	return ctfeValue{valid: true, kind: cvInt}
}

func (eng *ctfeEngine) execIf(n *parser.Node, ib *parser.IfBlock, env *ctfeEnv) ctfeResult {
	cond, ok := eng.evalExpr(ib.Condition, env)
	if !ok {
		return ctfeFail()
	}
	b, ok := ctfeBool(cond)
	if !ok {
		return ctfeFail()
	}
	if b {
		return eng.execBlock(n.Children, newCTFEEnv(env))
	}
	if ib.Else && ib.ElseBlock != nil {
		// ElseBlock 节点：children 为 else-if 的嵌套 IfBlock 或 plain else 语句
		return eng.execNode(ib.ElseBlock, env)
	}
	return ctfeVoid()
}

func (eng *ctfeEngine) execFor(n *parser.Node, fb *parser.ForBlock, env *ctfeEnv) ctfeResult {
	loopEnv := newCTFEEnv(env)
	if fb.Init != nil {
		if _, ok := eng.evalExpr(fb.Init, loopEnv); !ok {
			return ctfeFail()
		}
	}
	for i := 0; i < 100000 && eng.step(); i++ {
		if fb.Condition != nil {
			cond, ok := eng.evalExpr(fb.Condition, loopEnv)
			if !ok { return ctfeFail() }
			b, ok := ctfeBool(cond)
			if !ok { return ctfeFail() }
			if !b { break }
		}
		r := eng.execBlock(n.Children, newCTFEEnv(loopEnv))
		if r.fail || r.ret { return r }
		if r.brk { break }
		// cont just continues
		if fb.Increment != nil {
			if _, ok := eng.evalExpr(fb.Increment, loopEnv); !ok { return ctfeFail() }
		}
		if fb.Condition == nil && fb.Increment == nil && fb.Init == nil && fb.Range == nil {
			// while(true)-style without explicit condition form? be safe
			if !r.cont && !r.brk && !r.ret { /* continue */ }
		}
	}
	return ctfeVoid()
}

func ctfeBool(v ctfeValue) (bool, bool) {
	if !v.valid { return false, false }
	if v.kind == cvBool { return v.b, true }
	return false, false
}

func ctfeInt(v ctfeValue) (int64, bool) {
	if !v.valid { return 0, false }
	switch v.kind {
	case cvInt:
		return v.i64, true
	case cvFloat:
		return int64(v.f64), true
	}
	return 0, false
}

func ctfeFloat(v ctfeValue) (float64, bool) {
	if !v.valid { return 0, false }
	switch v.kind {
	case cvFloat:
		return v.f64, true
	case cvInt:
		return float64(v.i64), true
	}
	return 0, false
}

func (eng *ctfeEngine) evalExpr(e *parser.Expression, env *ctfeEnv) (ctfeValue, bool) {
	if e == nil || !eng.step() {
		return ctfeValue{}, false
	}
	// const literal
	if e.IsConst() {
		return constToCTFE(e), true
	}
	// simple var read
	if e.Separator == "" && e.Var != nil && e.Var.Value == nil && e.Var.Name != nil && e.Var.Name.Length() == 1 {
		v, ok := env.get(e.Var.Name.First())
		return v, ok
	}
	// Var with Value (assignment/define form in expression)
	if e.Var != nil && e.Var.Value != nil && e.Var.Name != nil && e.Var.Name.Length() == 1 {
		val, ok := eng.evalExpr(e.Var.Value, env)
		if !ok { return ctfeValue{}, false }
		env.setLocal(e.Var.Name.First(), val)
		return val, true
	}
	// call
	if e.Call != nil {
		return eng.evalCallExpr(e.Call, env)
	}
	// assignment
	if e.Separator == "=" || isCompoundAssign(e.Separator) || e.Separator == "++" || e.Separator == "--" {
		return eng.evalAssign(e, env)
	}
	// unary
	if e.Left == nil && e.Right != nil {
		r, ok := eng.evalExpr(e.Right, env)
		if !ok { return ctfeValue{}, false }
		return evalUnary(e.Separator, r)
	}
	// binary
	if e.Left != nil && e.Right != nil {
		// short circuit
		if e.Separator == "&&" {
			l, ok := eng.evalExpr(e.Left, env)
			if !ok { return ctfeValue{}, false }
			lb, ok := ctfeBool(l)
			if !ok { return ctfeValue{}, false }
			if !lb { return ctfeValue{valid:true, kind:cvBool, b:false}, true }
			r, ok := eng.evalExpr(e.Right, env)
			if !ok { return ctfeValue{}, false }
			rb, ok := ctfeBool(r)
			if !ok { return ctfeValue{}, false }
			return ctfeValue{valid:true, kind:cvBool, b:rb}, true
		}
		if e.Separator == "||" {
			l, ok := eng.evalExpr(e.Left, env)
			if !ok { return ctfeValue{}, false }
			lb, ok := ctfeBool(l)
			if !ok { return ctfeValue{}, false }
			if lb { return ctfeValue{valid:true, kind:cvBool, b:true}, true }
			r, ok := eng.evalExpr(e.Right, env)
			if !ok { return ctfeValue{}, false }
			rb, ok := ctfeBool(r)
			if !ok { return ctfeValue{}, false }
			return ctfeValue{valid:true, kind:cvBool, b:rb}, true
		}
		l, ok := eng.evalExpr(e.Left, env)
		if !ok { return ctfeValue{}, false }
		r, ok := eng.evalExpr(e.Right, env)
		if !ok { return ctfeValue{}, false }
		return evalBinary(e.Separator, l, r)
	}
	return ctfeValue{}, false
}

func constToCTFE(e *parser.Expression) ctfeValue {
	if e.Type != nil && typeSys.CheckKind(e.Type, "bool") {
		return ctfeValue{valid: true, kind: cvBool, b: e.Bool}
	}
	if e.Type != nil && typeSys.CheckKind(e.Type, "string") {
		return ctfeValue{valid: true, kind: cvString, str: e.StringVal}
	}
	if e.Type != nil && (typeSys.CheckKind(e.Type, "f32") || typeSys.CheckKind(e.Type, "f64") || typeSys.CheckKind(e.Type, "float")) {
		return ctfeValue{valid: true, kind: cvFloat, f64: e.Num}
	}
	if e.IsConst() {
		return ctfeValue{valid: true, kind: cvInt, i64: int64(e.Num)}
	}
	return ctfeValue{}
}

func (eng *ctfeEngine) evalAssign(e *parser.Expression, env *ctfeEnv) (ctfeValue, bool) {
	name := assignedName(e)
	if name == "" {
		// 可能是 Var.Value 形式的简单变量
		if e.Var != nil && e.Var.Name != nil && e.Var.Name.Length() == 1 && e.Var.Value != nil {
			name = e.Var.Name.First()
			val, ok := eng.evalExpr(e.Var.Value, env)
			if !ok { return ctfeValue{}, false }
			env.set(name, val)
			return val, true
		}
		return ctfeValue{}, false
	}
	if e.Separator == "++" {
		cur, ok := env.get(name)
		if !ok { return ctfeValue{}, false }
		nv, ok := addOne(cur, 1)
		if !ok { return ctfeValue{}, false }
		env.set(name, nv)
		return nv, true
	}
	if e.Separator == "--" {
		cur, ok := env.get(name)
		if !ok { return ctfeValue{}, false }
		nv, ok := addOne(cur, -1)
		if !ok { return ctfeValue{}, false }
		env.set(name, nv)
		return nv, true
	}
	rv, ok := eng.evalExpr(e.Right, env)
	if !ok { return ctfeValue{}, false }
	if e.Separator == "=" {
		env.set(name, rv)
		return rv, true
	}
	// compound
	cur, ok := env.get(name)
	if !ok { return ctfeValue{}, false }
	op := strings.TrimSuffix(e.Separator, "=")
	nv, ok := evalBinary(op, cur, rv)
	if !ok { return ctfeValue{}, false }
	env.set(name, nv)
	return nv, true
}

func addOne(v ctfeValue, delta int64) (ctfeValue, bool) {
	switch v.kind {
	case cvInt:
		return ctfeValue{valid: true, kind: v.kind, i64: v.i64 + delta}, true
	case cvFloat:
		return ctfeValue{valid: true, kind: cvFloat, f64: v.f64 + float64(delta)}, true
	}
	return ctfeValue{}, false
}

func evalUnary(op string, r ctfeValue) (ctfeValue, bool) {
	switch op {
	case "!":
		b, ok := ctfeBool(r)
		if !ok { return ctfeValue{}, false }
		return ctfeValue{valid: true, kind: cvBool, b: !b}, true
	case "-":
		if r.kind == cvFloat { return ctfeValue{valid: true, kind: cvFloat, f64: -r.f64}, true }
		if r.kind == cvInt || r.kind == cvInt { return ctfeValue{valid: true, kind: r.kind, i64: -r.i64}, true }
	case "+":
		return r, r.valid
	case "~":
		if r.kind == cvInt || r.kind == cvInt { return ctfeValue{valid: true, kind: r.kind, i64: ^r.i64}, true }
	}
	return ctfeValue{}, false
}

func evalBinary(op string, l, r ctfeValue) (ctfeValue, bool) {
	if !l.valid || !r.valid { return ctfeValue{}, false }
	// string
	if l.kind == cvString || r.kind == cvString {
		if op == "+" && l.kind == cvString && r.kind == cvString {
			return ctfeValue{valid: true, kind: cvString, str: l.str + r.str}, true
		}
		if l.kind == cvString && r.kind == cvString {
			switch op {
			case "==":
				return ctfeValue{valid: true, kind: cvBool, b: l.str == r.str}, true
			case "!=":
				return ctfeValue{valid: true, kind: cvBool, b: l.str != r.str}, true
			case "<":
				return ctfeValue{valid: true, kind: cvBool, b: l.str < r.str}, true
			case ">":
				return ctfeValue{valid: true, kind: cvBool, b: l.str > r.str}, true
			case "<=":
				return ctfeValue{valid: true, kind: cvBool, b: l.str <= r.str}, true
			case ">=":
				return ctfeValue{valid: true, kind: cvBool, b: l.str >= r.str}, true
			}
		}
		return ctfeValue{}, false
	}
	// bool
	if l.kind == cvBool && r.kind == cvBool {
		switch op {
		case "==":
			return ctfeValue{valid: true, kind: cvBool, b: l.b == r.b}, true
		case "!=":
			return ctfeValue{valid: true, kind: cvBool, b: l.b != r.b}, true
		case "&&":
			return ctfeValue{valid: true, kind: cvBool, b: l.b && r.b}, true
		case "||":
			return ctfeValue{valid: true, kind: cvBool, b: l.b || r.b}, true
		}
		return ctfeValue{}, false
	}
	// float
	if l.kind == cvFloat || r.kind == cvFloat {
		lf, lok := ctfeFloat(l)
		rf, rok := ctfeFloat(r)
		if !lok || !rok { return ctfeValue{}, false }
		switch op {
		case "+":
			return ctfeValue{valid: true, kind: cvFloat, f64: lf + rf}, true
		case "-":
			return ctfeValue{valid: true, kind: cvFloat, f64: lf - rf}, true
		case "*":
			return ctfeValue{valid: true, kind: cvFloat, f64: lf * rf}, true
		case "/":
			if rf == 0 { return ctfeValue{}, false }
			return ctfeValue{valid: true, kind: cvFloat, f64: lf / rf}, true
		case "==":
			return ctfeValue{valid: true, kind: cvBool, b: lf == rf}, true
		case "!=":
			return ctfeValue{valid: true, kind: cvBool, b: lf != rf}, true
		case "<":
			return ctfeValue{valid: true, kind: cvBool, b: lf < rf}, true
		case ">":
			return ctfeValue{valid: true, kind: cvBool, b: lf > rf}, true
		case "<=":
			return ctfeValue{valid: true, kind: cvBool, b: lf <= rf}, true
		case ">=":
			return ctfeValue{valid: true, kind: cvBool, b: lf >= rf}, true
		}
		return ctfeValue{}, false
	}
	// int
	li, lok := ctfeInt(l)
	ri, rok := ctfeInt(r)
	if !lok || !rok { return ctfeValue{}, false }
	switch op {
	case "+":
		return ctfeValue{valid: true, kind: cvInt, i64: li + ri}, true
	case "-":
		return ctfeValue{valid: true, kind: cvInt, i64: li - ri}, true
	case "*":
		return ctfeValue{valid: true, kind: cvInt, i64: li * ri}, true
	case "/":
		if ri == 0 { return ctfeValue{}, false }
		return ctfeValue{valid: true, kind: cvInt, i64: li / ri}, true
	case "%":
		if ri == 0 { return ctfeValue{}, false }
		return ctfeValue{valid: true, kind: cvInt, i64: li % ri}, true
	case "&":
		return ctfeValue{valid: true, kind: cvInt, i64: li & ri}, true
	case "|":
		return ctfeValue{valid: true, kind: cvInt, i64: li | ri}, true
	case "^":
		return ctfeValue{valid: true, kind: cvInt, i64: li ^ ri}, true
	case "<<":
		if ri < 0 || ri > 63 { return ctfeValue{}, false }
		return ctfeValue{valid: true, kind: cvInt, i64: li << uint(ri)}, true
	case ">>":
		if ri < 0 || ri > 63 { return ctfeValue{}, false }
		return ctfeValue{valid: true, kind: cvInt, i64: li >> uint(ri)}, true
	case "==":
		return ctfeValue{valid: true, kind: cvBool, b: li == ri}, true
	case "!=":
		return ctfeValue{valid: true, kind: cvBool, b: li != ri}, true
	case "<":
		return ctfeValue{valid: true, kind: cvBool, b: li < ri}, true
	case ">":
		return ctfeValue{valid: true, kind: cvBool, b: li > ri}, true
	case "<=":
		return ctfeValue{valid: true, kind: cvBool, b: li <= ri}, true
	case ">=":
		return ctfeValue{valid: true, kind: cvBool, b: li >= ri}, true
	}
	return ctfeValue{}, false
}

func (eng *ctfeEngine) evalCallExpr(c *parser.CallBlock, env *ctfeEnv) (ctfeValue, bool) {
	if c == nil || c.Func == nil || c.Func.Name == nil {
		return ctfeValue{}, false
	}
	if c.IsRC || c.IsBuiltinNewAlloc() {
		return ctfeValue{}, false
	}
	key := c.Func.Name.String()
	fi := eng.analysis.Funcs[key]
	if fi == nil || !fi.Evalable {
		return ctfeValue{}, false
	}
	if len(c.Args) != len(fi.Func.Args) {
		return ctfeValue{}, false
	}
	args := make([]ctfeValue, 0, len(c.Args))
	for _, a := range c.Args {
		if a == nil || a.Value == nil { return ctfeValue{}, false }
		v, ok := eng.evalExpr(a.Value, env)
		if !ok { return ctfeValue{}, false }
		args = append(args, v)
	}
	return eng.evalCall(fi, args)
}

func ctfeToExpr(v ctfeValue, t typeSys.Type) *parser.Expression {
	if !v.valid { return nil }
	switch v.kind {
	case cvBool:
		return mkBool(v.b, t)
	case cvString:
		if t == nil { t = typeSys.GetSystemType("string") }
		e := &parser.Expression{StringVal: v.str, Type: t}
		e.SetChecked(true)
		return e
	case cvFloat:
		if t == nil { t = typeSys.GetSystemType("f64") }
		e := &parser.Expression{Num: v.f64, Type: t}
		e.SetChecked(true)
		return e
	case cvInt:
		if t == nil { t = typeSys.GetSystemType("int") }
		e := &parser.Expression{Num: float64(v.i64), Type: t}
		e.SetChecked(true)
		return e
	default:
		return nil
	}
}

func (o *opt) ctfeCall(e *parser.Expression, eng *ctfeEngine) *parser.Expression {
	if e == nil || e.Call == nil || eng == nil {
		return nil
	}
	c := e.Call
	if c.Func == nil || c.Func.Name == nil {
		return nil
	}
	fi := eng.analysis.Funcs[c.Func.Name.String()]
	if fi == nil || !fi.Evalable {
		return nil
	}
	// 参数必须全部可求值为常量
	args := make([]ctfeValue, 0, len(c.Args))
	for _, a := range c.Args {
		if a == nil || a.Value == nil { return nil }
		if !a.Value.IsConst() { return nil }
		args = append(args, constToCTFE(a.Value))
	}
	if len(args) != len(fi.Func.Args) {
		return nil
	}
	val, ok := eng.evalCall(fi, args)
	if !ok { return nil }
	return ctfeToExpr(val, e.Type)
}

func (o *opt) ctfeReplace(n *parser.Node, eng *ctfeEngine) {
	if n == nil || eng == nil {
		return
	}
	switch v := n.Value.(type) {
	case *parser.FuncBlock:
		prev := o.curFunc
		if v.Name != nil {
			o.curFunc = v.Name.String()
		}
		for _, c := range n.Children {
			o.ctfeReplace(c, eng)
		}
		o.curFunc = prev
		return
	case *parser.VarBlock:
		if v.Value != nil {
			v.Value = o.ctfeReplaceExpr(v.Value, eng)
		}
	case *parser.Expression:
		repl := o.ctfeReplaceExpr(v, eng)
		if repl != v {
			n.Value = repl
		}
	case *parser.ReturnBlock:
		for i, e := range v.Value {
			v.Value[i] = o.ctfeReplaceExpr(e, eng)
		}
	case *parser.IfBlock:
		if v.Condition != nil {
			v.Condition = o.ctfeReplaceExpr(v.Condition, eng)
		}
	case *parser.ForBlock:
		if v.Init != nil { v.Init = o.ctfeReplaceExpr(v.Init, eng) }
		if v.Condition != nil { v.Condition = o.ctfeReplaceExpr(v.Condition, eng) }
		if v.Increment != nil { v.Increment = o.ctfeReplaceExpr(v.Increment, eng) }
		if v.Range != nil { v.Range = o.ctfeReplaceExpr(v.Range, eng) }
	case *parser.CallBlock:
		o.ctfeReplaceCall(v, eng)
	case *parser.SwitchBlock:
		if v.Target != nil { v.Target = o.ctfeReplaceExpr(v.Target, eng) }
	case *parser.CaseBlock:
		for i, e := range v.Values { v.Values[i] = o.ctfeReplaceExpr(e, eng) }
	case *parser.ElseBlock:
		if v.IfCondition != nil { v.IfCondition = o.ctfeReplaceExpr(v.IfCondition, eng) }
	}
	for _, c := range n.Children {
		o.ctfeReplace(c, eng)
	}
	if ib, ok := n.Value.(*parser.IfBlock); ok && ib.ElseBlock != nil {
		o.ctfeReplace(ib.ElseBlock, eng)
	}
}

func (o *opt) ctfeReplaceCall(c *parser.CallBlock, eng *ctfeEngine) {
	if c == nil { return }
	for _, a := range c.Args {
		if a != nil && a.Value != nil { a.Value = o.ctfeReplaceExpr(a.Value, eng) }
	}
	for _, a := range c.VariadicArgs {
		if a != nil && a.Value != nil { a.Value = o.ctfeReplaceExpr(a.Value, eng) }
	}
}

func (o *opt) ctfeReplaceExpr(e *parser.Expression, eng *ctfeEngine) *parser.Expression {
	if e == nil { return nil }
	// 先递归子表达式
	if e.Left != nil { e.Left = o.ctfeReplaceExpr(e.Left, eng); if e.Left != nil { e.Left.Father = e } }
	if e.Right != nil { e.Right = o.ctfeReplaceExpr(e.Right, eng); if e.Right != nil { e.Right.Father = e } }
	for i := range e.Index { e.Index[i] = o.ctfeReplaceExpr(e.Index[i], eng) }
	for i := range e.ListElems { e.ListElems[i] = o.ctfeReplaceExpr(e.ListElems[i], eng) }
	for i := range e.MapElems {
		e.MapElems[i].Key = o.ctfeReplaceExpr(e.MapElems[i].Key, eng)
		e.MapElems[i].Value = o.ctfeReplaceExpr(e.MapElems[i].Value, eng)
	}
	if e.Var != nil && e.Var.Value != nil { e.Var.Value = o.ctfeReplaceExpr(e.Var.Value, eng) }
	if e.Call != nil {
		o.ctfeReplaceCall(e.Call, eng)
		if repl := o.ctfeCall(e, eng); repl != nil {
			o.mark()
			return repl
		}
	}
	return e
}

func (o *opt) refreshAnalysis(root *parser.Node, eng *ctfeEngine) {
	if o.analysis == nil || len(o.dirtyFuncs) == 0 {
		o.analysis = BuildAnalysis(root)
		eng.analysis = o.analysis
		eng.steps = 0
		o.dirtyFuncs = map[string]bool{}
		return
	}
	// 增量：仅重算脏函数及其调用者；结构变更较大时回退全量。
	if len(o.dirtyFuncs) > len(o.analysis.Funcs)/2 {
		o.analysis = BuildAnalysis(root)
		eng.analysis = o.analysis
		eng.steps = 0
		o.dirtyFuncs = map[string]bool{}
		return
	}
	for k := range o.dirtyFuncs {
		o.analysis.MarkDirty(k)
	}
	o.analysis.RecomputeDirty()
	eng.analysis = o.analysis
	eng.steps = 0
	o.dirtyFuncs = map[string]bool{}
}
