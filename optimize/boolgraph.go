package optimize

import (
	"cuteify/parser"
	typeSys "cuteify/type"
	"fmt"
)

// atomKey 为表达式生成稳定原子键，用于布尔事实图节点。
// 只对可安全标识的简单表达式生成键；复杂/有副作用表达式返回空串。
func atomKey(e *parser.Expression) string {
	if e == nil {
		return ""
	}
	if e.IsConst() {
		return constAtom(e)
	}
	if e.Var != nil && e.Var.Value == nil && e.Var.Name != nil && e.Var.Name.Length() == 1 && e.Separator == "" {
		return "var:" + e.Var.Name.First()
	}
	// 简单比较作为原子：x == 0, x != nil 等
	if e.Separator == "==" || e.Separator == "!=" || e.Separator == "<" || e.Separator == ">" || e.Separator == "<=" || e.Separator == ">=" {
		lk := atomKey(e.Left)
		rk := atomKey(e.Right)
		if lk != "" && rk != "" {
			return "cmp:" + lk + e.Separator + rk
		}
	}
	if e.Separator == "!" && e.Right != nil {
		k := atomKey(e.Right)
		if k != "" {
			return "!" + k
		}
	}
	return ""
}

func constAtom(e *parser.Expression) string {
	if e.Type == nil {
		return ""
	}
	k := e.Type.Kind()
	if k == "bool" {
		if e.Bool {
			return "bool:true"
		}
		return "bool:false"
	}
	if k == "string" {
		return "str:" + e.StringVal
	}
	if e.ConstNil {
		return "nil"
	}
	switch k {
	case "int", "i64", "i32", "i16", "i8", "u64", "u32", "u16", "u8", "byte", "uint":
		return fmt.Sprintf("int:%d", int64(e.Num))
	case "f64", "f32", "float":
		return fmt.Sprintf("float:%v", e.Num)
	}
	return ""
}

// evalCondByFacts 用布尔事实图求值条件表达式。
func evalCondByFacts(e *parser.Expression, facts *BoolGraph) (constVal, bool) {
	if e == nil || facts == nil {
		return constVal{}, false
	}
	// 直接原子查找
	if k := atomKey(e); k != "" {
		if v, ok := facts.lookup(k); ok {
			return v, true
		}
		// !atom
		if len(k) > 0 && k[0] == '!' {
			if v, ok := facts.lookup(k[1:]); ok && v.kind == cvBool {
				return boolConst(!v.b), true
			}
		}
	}
	// 变量作为 bool 条件
	if e.Var != nil && e.Var.Value == nil && e.Var.Name != nil && e.Var.Name.Length() == 1 && e.Separator == "" {
		if e.Type != nil && typeSys.CheckKind(e.Type, "bool") {
			if v, ok := facts.lookup("var:" + e.Var.Name.First()); ok {
				return v, true
			}
		}
	}
	// 递归逻辑组合
	switch e.Separator {
	case "!":
		if v, ok := evalCondByFacts(e.Right, facts); ok && v.kind == cvBool {
			return boolConst(!v.b), true
		}
	case "&&":
		l, lok := evalCondByFacts(e.Left, facts)
		r, rok := evalCondByFacts(e.Right, facts)
		if lok && l.kind == cvBool && !l.b {
			return boolConst(false), true
		}
		if rok && r.kind == cvBool && !r.b {
			// 仅当左侧纯时安全；调用方一般用于分支裁剪，保守要求左纯
			if isPureExpr(e.Left) {
				return boolConst(false), true
			}
		}
		if lok && rok && l.kind == cvBool && r.kind == cvBool {
			return boolConst(l.b && r.b), true
		}
	case "||":
		l, lok := evalCondByFacts(e.Left, facts)
		r, rok := evalCondByFacts(e.Right, facts)
		if lok && l.kind == cvBool && l.b {
			if isPureExpr(e.Right) {
				return boolConst(true), true
			}
		}
		if rok && r.kind == cvBool && r.b {
			if isPureExpr(e.Left) {
				return boolConst(true), true
			}
		}
		if lok && rok && l.kind == cvBool && r.kind == cvBool {
			return boolConst(l.b || r.b), true
		}
	case "==", "!=":
		lv, lok := exprConstVal(e.Left, facts)
		rv, rok := exprConstVal(e.Right, facts)
		if lok && rok {
			if eq, ok := constEqual(lv, rv); ok {
				res := eq
				if e.Separator == "!=" {
					res = !res
				}
				return boolConst(res), true
			}
		}
	}
	return constVal{}, false
}

func exprConstVal(e *parser.Expression, facts *BoolGraph) (constVal, bool) {
	if e == nil {
		return constVal{}, false
	}
	if e.IsConst() {
		cv := constFromExpr(e)
		if cv.known() {
			return cv, true
		}
	}
	if e.Var != nil && e.Var.Value == nil && e.Var.Name != nil && e.Var.Name.Length() == 1 && e.Separator == "" {
		if v, ok := facts.lookup("var:" + e.Var.Name.First()); ok {
			return v, true
		}
	}
	if k := atomKey(e); k != "" {
		if v, ok := facts.lookup(k); ok {
			return v, true
		}
	}
	return constVal{}, false
}

func constEqual(a, b constVal) (bool, bool) {
	if a.kind != b.kind {
		// int/float 数值比较
		if (a.kind == cvInt || a.kind == cvFloat) && (b.kind == cvInt || b.kind == cvFloat) {
			af := a.f64
			if a.kind == cvInt {
				af = float64(a.i64)
			}
			bf := b.f64
			if b.kind == cvInt {
				bf = float64(b.i64)
			}
			return af == bf, true
		}
		return false, false
	}
	switch a.kind {
	case cvBool:
		return a.b == b.b, true
	case cvInt:
		return a.i64 == b.i64, true
	case cvFloat:
		return a.f64 == b.f64, true
	case cvString:
		return a.s == b.s, true
	case cvNil:
		return true, true
	}
	return false, false
}

// applyCondFacts 将条件在指定分支(truthy)下的事实写入布尔图。
// 这是“布尔图方法”的核心：把条件表达式分解为原子节点，并在图中加入蕴含/取值。
func applyCondFacts(e *parser.Expression, truthy bool, facts *BoolGraph) {
	if e == nil || facts == nil {
		return
	}
	k := atomKey(e)

	switch e.Separator {
	case "!":
		applyCondFacts(e.Right, !truthy, facts)
		return
	case "&&":
		if truthy {
			// A && B 为真 => A 真 且 B 真
			applyCondFacts(e.Left, true, facts)
			applyCondFacts(e.Right, true, facts)
		} else {
			// A && B 为假 => A真蕴含B假, B真蕴含A假 (简单蕴含边)
			addImplicationFromCond(e.Left, true, e.Right, false, facts)
			addImplicationFromCond(e.Right, true, e.Left, false, facts)
		}
		return
	case "||":
		if !truthy {
			// A || B 为假 => A 假 且 B 假
			applyCondFacts(e.Left, false, facts)
			applyCondFacts(e.Right, false, facts)
		} else {
			// A || B 为真 => A假蕴含B真, B假蕴含A真
			addImplicationFromCond(e.Left, false, e.Right, true, facts)
			addImplicationFromCond(e.Right, false, e.Left, true, facts)
		}
		return
	case "==":
		if truthy {
			// x == C
			applyEqualityFact(e.Left, e.Right, facts)
			applyEqualityFact(e.Right, e.Left, facts)
		} else {
			// x != C 时记录不等原子
			if k != "" {
				facts.set(k, boolConst(false))
			}
		}
		return
	case "!=":
		if !truthy {
			applyEqualityFact(e.Left, e.Right, facts)
			applyEqualityFact(e.Right, e.Left, facts)
		} else {
			if k != "" {
				facts.set(k, boolConst(true))
			}
			// x != true => x false
			if isBoolConst(e.Right) {
				if name := simpleVarName(e.Left); name != "" {
					facts.set("var:"+name, boolConst(!e.Right.Bool))
				}
			}
			if isBoolConst(e.Left) {
				if name := simpleVarName(e.Right); name != "" {
					facts.set("var:"+name, boolConst(!e.Left.Bool))
				}
			}
		}
		return
	}

	// 普通 bool 原子
	if k != "" {
		facts.set(k, boolConst(truthy))
	}
	if e.Var != nil && e.Var.Value == nil && e.Var.Name != nil && e.Var.Name.Length() == 1 && e.Separator == "" {
		if e.Type != nil && typeSys.CheckKind(e.Type, "bool") {
			facts.set("var:"+e.Var.Name.First(), boolConst(truthy))
		}
	}
}

func applyEqualityFact(lhs, rhs *parser.Expression, facts *BoolGraph) {
	name := simpleVarName(lhs)
	if name == "" {
		return
	}
	if rhs.IsConst() {
		cv := constFromExpr(rhs)
		if cv.known() {
			facts.set("var:"+name, cv)
			if cv.kind == cvBool {
				facts.set("var:"+name, cv)
			}
		}
		return
	}
	// x == y，两变量简单等价：y已知则传播到x
	rname := simpleVarName(rhs)
	if rname != "" {
		if v, ok := facts.lookup("var:" + rname); ok {
			facts.set("var:"+name, v)
		}
		// 建立蕴含边：y==true -> x==true
		facts.addImplication("var:"+rname, true, "var:"+name, boolConst(true))
		facts.addImplication("var:"+rname, false, "var:"+name, boolConst(false))
	}
}

func addImplicationFromCond(from *parser.Expression, fromTrue bool, to *parser.Expression, toTrue bool, facts *BoolGraph) {
	fk := atomKey(from)
	if fk == "" {
		if n := simpleVarName(from); n != "" && from.Type != nil && typeSys.CheckKind(from.Type, "bool") {
			fk = "var:" + n
		}
	}
	tk := atomKey(to)
	if fk == "" || tk == "" {
		// 支持简单 bool 变量目标
		if tk == "" {
			if n := simpleVarName(to); n != "" && to.Type != nil && typeSys.CheckKind(to.Type, "bool") {
				tk = "var:" + n
			}
		}
	}
	if fk == "" || tk == "" {
		return
	}
	facts.addImplication(fk, fromTrue, tk, boolConst(toTrue))
}

func simpleVarName(e *parser.Expression) string {
	if e == nil || e.Var == nil || e.Var.Value != nil || e.Var.Name == nil || e.Var.Name.Length() != 1 || e.Separator != "" {
		return ""
	}
	return e.Var.Name.First()
}

// constFromFacts 查询布尔事实图，若表达式已知常量则返回替换节点。
func (o *opt) constFromFacts(e *parser.Expression, facts *BoolGraph) *parser.Expression {
	if e == nil || facts == nil || e.IsConst() {
		return nil
	}
	// 只替换纯简单原子：避免替换有副作用/复杂表达式
	if e.Separator == "" && e.Var != nil && e.Var.Value == nil && e.Var.Name != nil && e.Var.Name.Length() == 1 {
		if cv, ok := facts.lookup("var:" + e.Var.Name.First()); ok && cv.known() {
			return constValToExpr(cv, e.Type)
		}
	}
	// 条件表达式整体可求值
	if e.Type != nil && typeSys.CheckKind(e.Type, "bool") {
		if cv, ok := evalCondByFacts(e, facts); ok && cv.kind == cvBool {
			// 仅替换纯表达式
			if isPureExpr(e) {
				return mkBool(cv.b, e.Type)
			}
		}
	}
	return nil
}

func constValToExpr(cv constVal, t typeSys.Type) *parser.Expression {
	switch cv.kind {
	case cvBool:
		return mkBool(cv.b, t)
	case cvInt:
		return mkNum(float64(cv.i64), t)
	case cvFloat:
		return mkNum(cv.f64, t)
	case cvString:
		return mkStr(cv.s, t)
	case cvNil:
		e := &parser.Expression{ConstNil: true, Type: t}
		e.SetChecked(true)
		return e
	}
	return nil
}
