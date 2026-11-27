package optimize

import (
	"cuteify/parser"
	typeSys "cuteify/type"
	"math"
	"strings"
)

func (o *opt) foldExpr(e *parser.Expression, facts *BoolGraph) *parser.Expression {
	if e == nil {
		return nil
	}
	// 先递归折叠子节点
	if e.Left != nil {
		e.Left = o.foldExpr(e.Left, facts)
		if e.Left != nil {
			e.Left.Father = e
		}
	}
	if e.Right != nil {
		e.Right = o.foldExpr(e.Right, facts)
		if e.Right != nil {
			e.Right.Father = e
		}
	}
	for i := range e.Index {
		if e.Index[i] != nil {
			e.Index[i] = o.foldExpr(e.Index[i], facts)
			if e.Index[i] != nil {
				e.Index[i].Father = e
			}
		}
	}
	for i, le := range e.ListElems {
		e.ListElems[i] = o.foldExpr(le, facts)
		if e.ListElems[i] != nil {
			e.ListElems[i].Father = e
		}
	}
	for i := range e.MapElems {
		e.MapElems[i].Key = o.foldExpr(e.MapElems[i].Key, facts)
		e.MapElems[i].Value = o.foldExpr(e.MapElems[i].Value, facts)
	}
	if e.Call != nil {
		o.foldCall(e.Call, facts)
	}

	// 全局常量/只读全局内联
	if repl := o.foldGlobalConst(e); repl != nil {
		o.mark()
		return repl
	}

	// 布尔事实图查询：已知变量/原子常量直接替换
	if facts != nil {
		if repl := o.constFromFacts(e, facts); repl != nil {
			o.mark()
			return repl
		}
	}

	// 常量折叠
	if folded, ok := foldConstExpr(e); ok {
		o.mark()
		return folded
	}
	// 布尔/代数简化
	if simp, ok := simplifyExpr(e); ok {
		o.mark()
		return simp
	}
	return e
}

func (o *opt) foldCall(c *parser.CallBlock, facts *BoolGraph) {
	if c == nil {
		return
	}
	for _, a := range c.Args {
		if a != nil && a.Value != nil {
			a.Value = o.foldExpr(a.Value, facts)
		}
	}
	for _, a := range c.VariadicArgs {
		if a != nil && a.Value != nil {
			a.Value = o.foldExpr(a.Value, facts)
		}
	}
}

func foldConstExpr(e *parser.Expression) (*parser.Expression, bool) {
	if e == nil || e.Separator == "" {
		return nil, false
	}
	// 一元
	if e.Left == nil && e.Right != nil && e.Right.IsConst() {
		return foldUnary(e.Separator, e.Right, e.Type)
	}
	// 二元
	if e.Left != nil && e.Right != nil && e.Left.IsConst() && e.Right.IsConst() {
		return foldBinary(e.Separator, e.Left, e.Right, e.Type)
	}
	return nil, false
}

func foldUnary(op string, r *parser.Expression, outType typeSys.Type) (*parser.Expression, bool) {
	switch op {
	case "!":
		if isBoolConst(r) {
			return mkBool(!r.Bool, outType), true
		}
	case "-":
		if isNumConst(r) {
			return mkNum(-r.Num, outType), true
		}
	case "~":
		if isIntLikeConst(r) {
			v := int64(r.Num)
			return mkNum(float64(^v), outType), true
		}
	}
	return nil, false
}

func foldBinary(op string, l, r *parser.Expression, outType typeSys.Type) (*parser.Expression, bool) {
	// bool 逻辑
	if op == "&&" || op == "||" {
		if isBoolConst(l) && isBoolConst(r) {
			if op == "&&" {
				return mkBool(l.Bool && r.Bool, outType), true
			}
			return mkBool(l.Bool || r.Bool, outType), true
		}
	}
	// 比较
	switch op {
	case "==", "!=", "<", ">", "<=", ">=":
		if isBoolConst(l) && isBoolConst(r) {
			return mkBool(compareBool(op, l.Bool, r.Bool), outType), true
		}
		if isNumConst(l) && isNumConst(r) {
			return mkBool(compareNum(op, l.Num, r.Num), outType), true
		}
		if isStrConst(l) && isStrConst(r) {
			return mkBool(compareStr(op, l.StringVal, r.StringVal), outType), true
		}
		if l.ConstNil && r.ConstNil {
			if op == "==" {
				return mkBool(true, outType), true
			}
			if op == "!=" {
				return mkBool(false, outType), true
			}
		}
	}
	// 字符串拼接
	if op == "+" && isStrConst(l) && isStrConst(r) {
		return mkStr(l.StringVal+r.StringVal, outType), true
	}
	// 数值算术
	if isNumConst(l) && isNumConst(r) {
		if res, ok := foldNumBinary(op, l.Num, r.Num, outType); ok {
			return res, true
		}
	}
	return nil, false
}

func foldNumBinary(op string, a, b float64, outType typeSys.Type) (*parser.Expression, bool) {
	isInt := isIntType(outType)
	switch op {
	case "+":
		return mkNum(a+b, outType), true
	case "-":
		return mkNum(a-b, outType), true
	case "*":
		return mkNum(a*b, outType), true
	case "/":
		if b == 0 {
			return nil, false
		}
		if isInt {
			return mkNum(float64(int64(a)/int64(b)), outType), true
		}
		return mkNum(a/b, outType), true
	case "%":
		if b == 0 {
			return nil, false
		}
		return mkNum(float64(int64(a)%int64(b)), outType), true
	case "&":
		return mkNum(float64(int64(a)&int64(b)), outType), true
	case "|":
		return mkNum(float64(int64(a)|int64(b)), outType), true
	case "^":
		if isInt {
			return mkNum(float64(int64(a)^int64(b)), outType), true
		}
		return mkNum(math.Pow(a, b), outType), true
	case "<<":
		return mkNum(float64(int64(a)<<uint64(int64(b))), outType), true
	case ">>":
		return mkNum(float64(int64(a)>>uint64(int64(b))), outType), true
	}
	return nil, false
}

func compareNum(op string, a, b float64) bool {
	switch op {
	case "==":
		return a == b
	case "!=":
		return a != b
	case "<":
		return a < b
	case ">":
		return a > b
	case "<=":
		return a <= b
	case ">=":
		return a >= b
	}
	return false
}

func compareBool(op string, a, b bool) bool {
	switch op {
	case "==":
		return a == b
	case "!=":
		return a != b
	}
	return false
}

func compareStr(op string, a, b string) bool {
	switch op {
	case "==":
		return a == b
	case "!=":
		return a != b
	case "<":
		return a < b
	case ">":
		return a > b
	case "<=":
		return a <= b
	case ">=":
		return a >= b
	}
	return false
}

func simplifyExpr(e *parser.Expression) (*parser.Expression, bool) {
	if e == nil || e.Separator == "" {
		return nil, false
	}
	// bool short-circuit/algebra: only fold when dropping the other side is pure
	if e.Separator == "&&" {
		if isBoolConst(e.Left) {
			if e.Left.Bool {
				return e.Right, true // true && x => x
			}
			if isPureExpr(e.Right) {
				return mkBool(false, e.Type), true // false && x => false
			}
		}
		if isBoolConst(e.Right) {
			if e.Right.Bool {
				return e.Left, true // x && true => x
			}
			if isPureExpr(e.Left) {
				return mkBool(false, e.Type), true // x && false => false
			}
		}
	}
	if e.Separator == "||" {
		if isBoolConst(e.Left) {
			if e.Left.Bool {
				if isPureExpr(e.Right) {
					return mkBool(true, e.Type), true // true || x => true
				}
			} else {
				return e.Right, true // false || x => x
			}
		}
		if isBoolConst(e.Right) {
			if e.Right.Bool {
				if isPureExpr(e.Left) {
					return mkBool(true, e.Type), true // x || true => true
				}
			} else {
				return e.Left, true // x || false => x
			}
		}
	}
	// !!x / double negation not safe to fold structurally without purity check in general; skip
	// bool compare identities
	if e.Separator == "==" || e.Separator == "!=" {
		if isBoolConst(e.Right) && e.Left != nil && e.Left.Type != nil && typeSys.CheckKind(e.Left.Type, "bool") {
			if isPureExpr(e.Left) {
				// x == true => x, x == false => !x, x != true => !x, x != false => x
				want := e.Right.Bool
				if e.Separator == "!=" {
					want = !want
				}
				if want {
					return e.Left, true
				}
				neg := &parser.Expression{Separator: "!", Right: e.Left, Type: e.Type}
				neg.SetChecked(true)
				e.Left.Father = neg
				return neg, true
			}
		}
		if isBoolConst(e.Left) && e.Right != nil && e.Right.Type != nil && typeSys.CheckKind(e.Right.Type, "bool") {
			if isPureExpr(e.Right) {
				want := e.Left.Bool
				if e.Separator == "!=" {
					want = !want
				}
				if want {
					return e.Right, true
				}
				neg := &parser.Expression{Separator: "!", Right: e.Right, Type: e.Type}
				neg.SetChecked(true)
				e.Right.Father = neg
				return neg, true
			}
		}
	}

	// numeric identities
	if isNumConst(e.Right) {
		switch e.Separator {
		case "+":
			if e.Right.Num == 0 {
				return e.Left, true
			}
		case "-":
			if e.Right.Num == 0 {
				return e.Left, true
			}
		case "*":
			if e.Right.Num == 1 {
				return e.Left, true
			}
			if e.Right.Num == 0 && isPureExpr(e.Left) {
				return mkNum(0, e.Type), true
			}
		case "/":
			if e.Right.Num == 1 {
				return e.Left, true
			}
		}
	}
	if isNumConst(e.Left) {
		switch e.Separator {
		case "+":
			if e.Left.Num == 0 {
				return e.Right, true
			}
		case "*":
			if e.Left.Num == 1 {
				return e.Right, true
			}
			if e.Left.Num == 0 && isPureExpr(e.Right) {
				return mkNum(0, e.Type), true
			}
		}
	}
	return nil, false
}

func isPureExpr(e *parser.Expression) bool {
	if e == nil {
		return true
	}
	if e.Call != nil {
		return false
	}
	if e.Var != nil {
		// 变量读取一般纯；但 Var.Value!=nil 表示赋值/定义表达式，非纯
		if e.Var.Value != nil {
			return false
		}
		return true
	}
	if e.Separator == "++" || e.Separator == "--" || e.Separator == "=" || strings.HasSuffix(e.Separator, "=") {
		return false
	}
	if e.Separator == "[]" && e.Left != nil && e.Right == nil {
		// index read, generally pure
	}
	if !isPureExpr(e.Left) || !isPureExpr(e.Right) {
		return false
	}
	for _, ix := range e.Index {
		if !isPureExpr(ix) {
			return false
		}
	}
	for _, le := range e.ListElems {
		if !isPureExpr(le) {
			return false
		}
	}
	for _, me := range e.MapElems {
		if !isPureExpr(me.Key) || !isPureExpr(me.Value) {
			return false
		}
	}
	return true
}

func isBoolConst(e *parser.Expression) bool {
	return e != nil && e.IsConst() && e.Type != nil && typeSys.CheckKind(e.Type, "bool")
}
func isNumConst(e *parser.Expression) bool {
	if e == nil || !e.IsConst() || e.Type == nil {
		return false
	}
	return typeSys.CheckKind(e.Type, "int") || typeSys.CheckKind(e.Type, "i64") || typeSys.CheckKind(e.Type, "i32") || typeSys.CheckKind(e.Type, "i16") || typeSys.CheckKind(e.Type, "i8") || typeSys.CheckKind(e.Type, "u64") || typeSys.CheckKind(e.Type, "u32") || typeSys.CheckKind(e.Type, "u16") || typeSys.CheckKind(e.Type, "u8") || typeSys.CheckKind(e.Type, "byte") || typeSys.CheckKind(e.Type, "f64") || typeSys.CheckKind(e.Type, "f32") || typeSys.CheckKind(e.Type, "float")
}
func isIntLikeConst(e *parser.Expression) bool {
	if e == nil || !e.IsConst() || e.Type == nil {
		return false
	}
	k := e.Type.Kind()
	switch k {
	case "int", "i64", "i32", "i16", "i8", "u64", "u32", "u16", "u8", "byte", "uint", "ptr":
		return true
	}
	return false
}
func isStrConst(e *parser.Expression) bool {
	return e != nil && e.IsConst() && e.Type != nil && typeSys.CheckKind(e.Type, "string")
}
func isIntType(t typeSys.Type) bool {
	if t == nil {
		return false
	}
	k := t.Kind()
	switch k {
	case "int", "i64", "i32", "i16", "i8", "u64", "u32", "u16", "u8", "byte", "uint":
		return true
	}
	return false
}

func mkBool(v bool, t typeSys.Type) *parser.Expression {
	if t == nil {
		t = typeSys.GetSystemType("bool")
	}
	e := &parser.Expression{Bool: v, Type: t}
	e.SetChecked(true)
	return e
}
func mkNum(v float64, t typeSys.Type) *parser.Expression {
	if t == nil {
		t = typeSys.GetSystemType("int")
	}
	e := &parser.Expression{Num: v, Type: t}
	e.SetChecked(true)
	return e
}
func mkStr(v string, t typeSys.Type) *parser.Expression {
	if t == nil {
		t = typeSys.GetSystemType("string")
	}
	e := &parser.Expression{StringVal: v, Type: t}
	e.SetChecked(true)
	return e
}
