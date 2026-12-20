package parser

import (
	"cuteify/lexer"
	typeSys "cuteify/type"
	"cuteify/utils"
	"fmt"
	"strconv"
	"strings"
)

// Expression 表示表达式AST节点
type Expression struct {
	Call      *CallBlock     // 函数调用块，非nil时表示调用表达式
	Num       float64        // 数值常量（整数和浮点数统一用float64存储）
	Separator string         // 运算符
	Right     *Expression    // 右操作数（二元运算的右子、一元运算的唯一子节点）
	Left      *Expression    // 左操作数（二元运算的左子）
	Father    *Expression    // 父表达式节点，用于向上遍历
	Var       *VarBlock      // 变量引用，非nil时表示变量表达式
	StringVal string         // 字符串常量值
	Bool      bool           // 布尔常量值
	ConstBool bool           // 是否为常量布尔（当前未使用，预留）
	ConstNil  bool           // 是否为常量 nil
	Type      typeSys.Type   // 表达式的数据类型，由Check阶段推导
	checked   bool           // 是否已通过语义检查，防止重复检查
	stmt      bool           // 该表达式位于语句位置（非值位置），void 调用合法
	Index     [3]*Expression // 列表索引
	IndexSlice bool          // Index 是否来自切片 a[lo:hi:step]（含省略端点的情形）
	ListElems []*Expression  // 列表字面量元素，Separator="list_lit"时有效
	// 映射字面量键值对（Separator="map_lit" 时有效）。
	MapElems  []MapEntry      // {key: value, ...}
	Anon      *FuncBlock     // 匿名函数（闭包），非nil时表示 fn(...) R { ... } 字面量
	// 索引表达式的后缀字段访问（a[i].x / m[k].x）：字段偏移与最终类型挂在
	// 最内层 "[]" 节点上，代码生成算完元素地址后据此读字段；表达式本身
	// 的 Type 仍是最终字段类型。
	FieldOffset      int
	FieldType        typeSys.Type
	FieldDeref       bool // 元素本身是指针：先取 [元素地址] 的指针再按偏移读
	FieldDerefOffset int  // 解引用指针所在的位置（相对元素地址）
}

// SetStmt 标记该表达式位于语句位置（如 `slices.set[T](...)` 这样的裸调用语句）。
// 语句位置的 void 调用没有返回值是合法的；值位置（赋值右侧、ret、if 条件）仍会报错。
func (exp *Expression) SetStmt() {
	exp.stmt = true
}

// SetChecked 设置表达式的检查状态
func (exp *Expression) SetChecked(v bool) {
	exp.checked = v
}

// String 返回表达式的字符串表示
func (exp *Expression) String() (buf string) {
	if exp.Left != nil {
		buf += exp.Left.String()
	}

	if exp.Right != nil {
		buf += exp.Right.String()
	}

	if exp.Separator != "" {
		buf += fmt.Sprint(exp.Separator)
	} else {
		buf += exp.valueString()
	}

	buf += " "
	if exp.Father == nil {
		buf = "Exp[" + buf[:len(buf)-1] + "]"
	}
	return buf
}

func (exp *Expression) valueString() string {
	if exp.Var != nil {
		return fmt.Sprint(exp.Var.Name)
	}
	if exp.Call != nil {
		return fmt.Sprintf("%s(%d)", exp.Call.Name, len(exp.Call.Args))
	}
	if exp.StringVal != "" {
		return fmt.Sprintf("\"%s\"", exp.StringVal)
	}
	if typeSys.CheckType(exp.Type, typeSys.GetSystemType("bool")) {
		if exp.Bool {
			return "true"
		}
		return "false"
	}
	return fmt.Sprint(exp.Num)
}

// Print 打印表达式的字符串表示（仅根节点）
func (exp *Expression) Print() {
	if exp.Father == nil {
		fmt.Println(exp.String())
	}
}

func (e *Expression) Insert(exp *Expression) {
	e.Right = exp
	exp.Father = e
}

func (e *Expression) SetLeft(exp *Expression) {
	e.Left = exp
	exp.Father = e
}

func (e *Expression) BeParent(exp *Expression) {
	if e.Father != nil {
		exp.Father = e.Father // 新父节点继承原父，否则后续同优先级爬链断链丢叶
		e.Father.Right = exp
	}
	e.Father = exp
	exp.Left = e
}

// opTable 运算符优先级表
var opTable = map[string]int{
	"=":  0,
	"||": 1,
	"&&": 2,
	"==": 3,
	"!=": 3,
	"<":  4,
	">":  4,
	"<=": 4,
	">=": 4,
	"|":  5,
	"^":  6,
	"&":  7,
	"~":  8,
	"!":  8,
	"<<": 9,
	">>": 9,
	"+":  10,
	"-":  10,
	"*":  11,
	"/":  11,
	"%":  11,
	"[]": 100,
	// "."：字段访问树节点（ps[i].x、a[i].x + N 等）。优先级与 "[]"
	// 同级——让插入链在高优先级下把跟节点推进 BeParent，不让 "+" 等
	// 二元运算把 "." 节点 mangle 成带嵌挂子节点的新形状。
	".":  100,
	// 复合赋值运算符
	"+=":  12,
	"-=":  12,
	"*=":  12,
	"/=":  12,
	"%=":  12,
	"^=":  12,
	"&=":  12,
	"|=":  12,
	"<<=": 12,
	">>=": 12,
	// 自增自减运算符
	"++": 13,
	"--": 13,
}

// opMethodMap 二元运算符到结构体方法名的映射，用于运算符重载解析。
// 当左操作数是自定义类型时，编译器会查找 TypeName.methodName 方法。
var opMethodMap = map[string]string{
	"+":    "add",
	"-":    "sub",
	"*":    "mul",
	"/":    "div",
	"%":    "mod",
	"^":    "pow",
	"==":   "eq",
	"!=":   "ne",
	"<":    "lt",
	">":    "gt",
	"<=":   "le",
	">=":   "ge",
	"&":    "band",
	"|":    "bor",
	"<<":   "shl",
	">>":   "shr",
	"[]":   "get",
	"[]=":  "set",
	"[::]": "slice",
}

// unaryOpMethodMap 一元运算符到结构体方法名的映射，用于运算符重载解析。
var unaryOpMethodMap = map[string]string{
	"-": "neg",
	"!": "not",
	"~": "bnot",
}

// IsConst 判断表达式是否为编译期常量。条件：无变量引用、无函数调用、
func (exp *Expression) IsConst() bool {
	return exp.Var == nil && exp.Call == nil && exp.Separator == ""
}

func (p *Parser) ParseExp(stopCursor int) *Expression {
	if p.Lexer.Cursor >= stopCursor {
		return nil
	}

	// 迭代变量
	var root, current *Expression
	justEnterBracket := false
	justClosedBracket := false
	var bracketRoot *Expression
	var bracketStack []*Expression // 括号外层的 current
	var rootStack []*Expression    // 括号前的外层 root
	bracketCount := 0

	// 迭代解析表达式
	for p.Lexer.Cursor < stopCursor {
		exp := p.getExp(stopCursor)

		if exp == nil {
			break
		}

		if exp.Separator == "(" {
			bracketCount++
			bracketStack = append(bracketStack, current)
			rootStack = append(rootStack, root)
			// 括号内独立解析：current 与 root 从头开始
			current = nil
			root = nil
			justEnterBracket = true
			justClosedBracket = false
			continue
		}

		if exp.Separator == ")" {
			if bracketCount <= 0 {
				p.Error.MissError("Expression Error", p.Lexer.Cursor, "expected ')'")
				return nil
			}
			if current == nil {
				p.Error.MissError("Expression Error", p.Lexer.Cursor, "empty parentheses")
				return nil
			}
			bracketCount--
			outer := bracketStack[len(bracketStack)-1]
			bracketStack = bracketStack[:len(bracketStack)-1]
			savedRoot := rootStack[len(rootStack)-1]
			rootStack = rootStack[:len(rootStack)-1]

			// 定位括号根：向上走到 Father 为 nil 或等于括号外层节点
			for current.Father != nil && current.Father != outer {
				current = current.Father
			}
			bracketRoot = current
			if outer != nil && bracketRoot.Father == nil {
				// 括号内容作为整体挂到外层节点上
				outer.Insert(bracketRoot)
				current = outer
				root = savedRoot
			} else {
				// 括号根独立（或已挂在外层），当前指向括号根
				current = bracketRoot
				root = bracketRoot
			}
			justClosedBracket = true
			justEnterBracket = false
			continue
		}

		if root == nil {
			if exp.Separator == "[" {
				// Check if this is a Go-style list literal []type{...}
				if p.isListLitAfterBracket() {
					exp = p.handleListLit()
					if exp == nil {
						return nil
					}
				} else {
					// Bare '[' at start of expression is invalid
					p.Error.MissError("Expression Error", p.Lexer.Cursor, "unexpected '['")
					return nil
				}
			}
			root = exp
			current = root
			continue
		}

		isRoot := current == root

		if exp.Separator == "[" {
			// Check if this is a list literal (when current needs a right operand)
			if current.Separator != "" && current.Right == nil {
				if p.isListLitAfterBracket() {
					exp = p.handleListLit()
					if exp == nil {
						return nil
					}
					current.Insert(exp)
					continue
				}
			}
			exp = p.handleIndex()
			// 插入
			if current.Separator == "" || current.Separator == "[]" {
				// 当前节点不是运算符，需要把当前节点插入到exp的右子节点，然后把exp作为当前节点
				// 相当于BeParent反过来的操作
				exp.Insert(current)
				if isRoot {
					root = exp
				}
				current = exp
			} else {
				if current.Right == nil {
					if current.Left == nil {
						p.Error.MissError("Expression Error", p.Lexer.Cursor, "expected left operand")
						return nil
					}
					exp.Insert(current.Left)
					current.SetLeft(exp)
				} else {
					// 需要把原本的右子节点作为exp的右子节点
					exp.Insert(current.Right)
					// 把原本右子节点换位exp
					current.Insert(exp)
				}
			}
			continue
		}
		if current.Separator != "" && exp.Separator != "" {
			if justClosedBracket {
				// 刚关闭括号：括号根作为整体操作数参与运算。
				// 若括号根挂在外部节点上（如 a-(b+c)*d），按优先级决定挂接：
				//   新运算符优先级更高 → 取代父节点的右子（括号组成为其左子）；
				//   优先级不高于父节点 → 左结合：从父节点上溯到优先级更低的祖先再挂接，
				//   否则 A * (B) / C 会被错误解析成 A * (B / C)。
				// 若括号根独立（如 (a+b)*c、(x-y)/z），运算符成为其父（上溯 + BeParent）。
				if bracketRoot != nil && bracketRoot.Father != nil {
					father := bracketRoot.Father
					if opTable[father.Separator] < opTable[exp.Separator] {
						exp.SetLeft(bracketRoot)
						father.Insert(exp)
					} else {
						current = father
						for current.Father != nil && opTable[current.Father.Separator] >= opTable[exp.Separator] {
							current = current.Father
						}
						current.BeParent(exp)
					}
				} else {
					for current.Father != nil && opTable[current.Father.Separator] >= opTable[exp.Separator] {
						current = current.Father
					}
					current.BeParent(exp)
				}
				justClosedBracket = false
				justEnterBracket = false
				current = exp
				if current.Right == root || current.Left == root {
					root = current
				}
				continue
			}
			// 如果括号是根节点，应该把括号的优先级做到最高
			if (opTable[current.Separator] < opTable[exp.Separator] || justEnterBracket) && current.Left != nil {
				// 等价于BeParent，但是无法确定Right是否存在，所以手动处理
				if current.Right != nil {
					exp.SetLeft(current.Right)
				}
				current.Insert(exp)
			} else if current.Right == nil {
				current.Insert(exp) // 二元后跟随一元运算符的情况
			} else {
				// 左结合：新运算符优先级不高于当前链时，上溯到优先级更低（或根）的祖先处挂接，
				// 避免 `a*b + c/d - e/f + g` 这类链式运算被错误归组为 `a*b + (c/d - (e/f + g))`
				for current.Father != nil && opTable[current.Father.Separator] >= opTable[exp.Separator] {
					current = current.Father
				}
				current.BeParent(exp)
			}
			justEnterBracket = false // 增加进入括号的计数
			// TODO：错误返回导致ROOT被覆盖
			current = exp
		} else if current.Separator == "" && exp.Separator != "" {
			// 括号组（叶子，如 (b)）刚被消费为左操作数，标记不再有效
			justClosedBracket = false
			// ++ and -- after a value are postfix operators (no right operand needed)
			if exp.Separator == "++" || exp.Separator == "--" {
				exp.SetLeft(current)
				current = exp
				// Don't expect right operand, continue to next token
				if isRoot && current.Father == root {
					root = current
				}
				continue
			}
			exp.SetLeft(current)     // 把当前节点插入到exp的左子节点
			current = exp            // 把exp作为当前节点
			justEnterBracket = false // 增加进入括号的计数
		} else if current.Separator != "" && exp.Separator == "" {
			justClosedBracket = false // 右操作数已消费，括号标记失效
			current.Insert(exp)
		} else {
			p.Error.MissError("Expression Error", p.Lexer.Cursor, "unexpected token: "+utils.MakeVisible(exp.Separator))
			return nil
		}
		if current.Right == root || current.Left == root {
			root = current
		}
	}

	// 表达式完整性检查
	if bracketCount != 0 {
		p.Error.MissError("Expression Error", p.Lexer.Cursor, "expected ')'")
		return nil
	}

	if current != nil && current.Separator != "" && current.Right == nil {
		// ++, -- can be postfix; list_lit / array_lit / map_lit is a complete literal
		if current.Separator != "++" && current.Separator != "--" &&
			current.Separator != "list_lit" && current.Separator != "array_lit" &&
			current.Separator != "map_lit" {
			p.Error.MissError("Expression Error", p.Lexer.Cursor, "expected right operand")
			return nil
		}
	}

	return root
}

// parseNumberLiteral 把词法层的数字字面量转换为 float64 常量。
// 语言内部数值统一存 float64；整数进制前缀与下划线在这里剥离。
func parseNumberLiteral(lit string) (float64, error) {
	s := strings.ReplaceAll(lit, "_", "")
	lower := strings.ToLower(s)
	base := 0
	digits := ""
	switch {
	case strings.HasPrefix(lower, "0x"):
		base, digits = 16, s[2:]
	case strings.HasPrefix(lower, "0b"):
		base, digits = 2, s[2:]
	case strings.HasPrefix(lower, "0o"):
		base, digits = 8, s[2:]
	case len(s) > 1 && s[0] == '0' && isOctalDigits(s[1:]):
		// C 风格前导零八进制（如文件模式 0644）
		base, digits = 8, s[1:]
	}
	if base != 0 {
		u, err := strconv.ParseUint(digits, base, 64)
		if err != nil {
			return 0, err
		}
		return float64(u), nil
	}
	return strconv.ParseFloat(s, 64)
}

// isFloatLiteral 判断十进制数字字面量是否带小数点或指数。
// 十六/二/八进制的数字里可能出现 e，不能按指数误判。
func isFloatLiteral(lit string) bool {
	s := strings.ReplaceAll(lit, "_", "")
	lower := strings.ToLower(s)
	if strings.HasPrefix(lower, "0x") || strings.HasPrefix(lower, "0b") || strings.HasPrefix(lower, "0o") {
		return false
	}
	if strings.ContainsAny(s, ".") {
		return true
	}
	return strings.ContainsAny(s, "eE")
}

func isOctalDigits(s string) bool {
	if s == "" {
		return false
	}
	for i := 0; i < len(s); i++ {
		if s[i] < '0' || s[i] > '7' {
			return false
		}
	}
	return true
}

// parseCharLiteral 把字符字面量内容（不含引号）解析为码点数值。
// 支持 Go 风格转义；当前语言没有 rune 类型，字符常量按 int 处理。
func parseCharLiteral(content string) (int, error) {
	if content == "" {
		return 0, fmt.Errorf("empty character literal")
	}
	quoted := "'" + content + "'"
	s, err := strconv.Unquote(quoted)
	if err != nil {
		return 0, err
	}
	runes := []rune(s)
	if len(runes) != 1 {
		return 0, fmt.Errorf("character literal must contain exactly one character")
	}
	return int(runes[0]), nil
}

// hexDigitVal 解析一个十六进制数字位（0-9a-fA-F），失败返回 0,false。
func hexDigitVal(c byte) (int, bool) {
	switch {
	case c >= '0' && c <= '9':
		return int(c - '0'), true
	case c >= 'a' && c <= 'f':
		return int(c-'a') + 10, true
	case c >= 'A' && c <= 'F':
		return int(c-'A') + 10, true
	}
	return 0, false
}

// unescapeCuteString 解析双引号解释型字符串字面量里的转义序列：
//   \\ \" \' \n \r \t \0 \xHH（2 位十六进制）
// 其余 \X 一律报错（避免静默退化为反斜杠+X 造成混淆）。
// 原始字符串（反引号 RAW）不调用此函数，仍为原样保留。
func unescapeCuteString(s string) (string, error) {
	var buf []byte
	for i := 0; i < len(s); i++ {
		if s[i] != '\\' {
			buf = append(buf, s[i])
			continue
		}
		if i+1 >= len(s) {
			return "", fmt.Errorf("unterminated escape sequence at end of string literal")
		}
		i++
		switch s[i] {
		case '\\':
			buf = append(buf, '\\')
		case '"':
			buf = append(buf, '"')
		case '\'':
			buf = append(buf, '\'')
		case 'n':
			buf = append(buf, 10)
		case 'r':
			buf = append(buf, 13)
		case 't':
			buf = append(buf, 9)
		case '0':
			buf = append(buf, 0)
		case 'x':
			if i+2 >= len(s) {
				return "", fmt.Errorf("\\x requires exactly 2 hex digits")
			}
			hi, ok1 := hexDigitVal(s[i+1])
			lo, ok2 := hexDigitVal(s[i+2])
			if !ok1 || !ok2 {
				return "", fmt.Errorf("\\x requires exactly 2 hex digits, got %q%q", s[i+1], s[i+2])
			}
			buf = append(buf, byte(hi<<4|lo))
			i += 2
		default:
			return "", fmt.Errorf("unknown escape sequence \\%c in string literal", s[i])
		}
	}
	return string(buf), nil
}

func (p *Parser) getExp(stopCursor int) *Expression {
	code := p.Lexer.Next()
	if code.IsEmpty() {
		return nil
	}

	if p.Lexer.Cursor > stopCursor {
		p.Lexer.SetCursor(code.Cursor)
		return nil
	}

	switch code.Type {
	case lexer.NUMBER:
		num, err := parseNumberLiteral(code.Value)
		if err != nil {
			p.Error.MissError("Expression Error", p.Lexer.Cursor, err.Error())
			return nil
		}
		exp := &Expression{Num: num}
		// 字面量写法决定类型：带小数点或指数的按 f64（即使值恰好是整数，
		// 如 1.0 / 0.0 需要走 IEEE 浮点除法得到 inf），否则按整数。
		if isFloatLiteral(code.Value) || exp.Num != float64(int(exp.Num)) {
			exp.Type = typeSys.GetSystemType("f64")
		} else {
			// 值超出 int32 范围时使用 i64，避免 x86 上 mov DWORD[mem], imm 溢出
			if exp.Num > 2147483647 || exp.Num < -2147483648 {
				exp.Type = typeSys.GetSystemType("i64")
			} else {
				exp.Type = typeSys.GetSystemType("int")
			}
		}
		return exp

	case lexer.FUNC:
		// 匿名函数 / 闭包：f := fn(x: int) int { ... }
		// 解析为 FuncBlock + 表达式标记；提升/改写/环境分配在函数解析结束时统一做。
		return p.parseAnonFunc()

	case lexer.CHAR:
		r, err := parseCharLiteral(code.Value)
		if err != nil {
			p.Error.MissError("Expression Error", p.Lexer.Cursor, err.Error())
			return nil
		}
		return &Expression{
			Num:  float64(r),
			Type: typeSys.GetSystemType("int"),
		}

	case lexer.STRING, lexer.RAW:
		val := code.Value
		if code.Type == lexer.STRING {
			udec, err := unescapeCuteString(val)
			if err != nil {
				p.Error.MissError("Expression Error", p.Lexer.Cursor, err.Error())
				return nil
			}
			val = udec
		}
		return &Expression{
			StringVal: val,
			Type:      typeSys.GetSystemType("string"),
		}

	case lexer.BOOL:
		// nil 是空指针常量（词法归入 BOOL 关键字）。
		// 类型取系统 ptr：这样它才能赋给 ptr / *T 形参、实参，
		// 并参与指针比较；codegen 的 val() 里 ConstNil 分支优先返回 "0"。
		if code.Value == "nil" {
			return &Expression{
				ConstBool: true,
				ConstNil:  true,
				Type:      typeSys.GetSystemType("ptr"),
			}
		}
		return &Expression{
			ConstBool: true,
			Bool:      code.Value == "true",
			Type:      typeSys.GetSystemType("bool"),
		}

	case lexer.NAME:
		p.Lexer.SetCursor(code.Cursor)
		return p.handleName()
	case lexer.SEPARATOR:
		if code.Value == "\n" || code.Value == ";" || code.Value == "\r" || code.Value == "}" {
			p.Lexer.SetCursor(code.Cursor)
			return nil
		}
		return &Expression{Separator: code.Value}
	}

	p.Error.MissError("Expression Error", code.Cursor, "unexpected token: "+code.Value)
	return nil
}

// isGenericCallAhead 判断光标处（停在 '[' 上）是否为泛型调用 f[T](...)。
// 只有扫描到配对的 ']' 且其后紧跟 '(' 才成立；否则视为普通索引 arr[i]。
// 无论结果如何都不消费 token（defer 恢复游标）。方括号内只放行类型表达式
// 成分（名称、'*'、'.'、嵌套方括号），出现运算符/换行/赋值即判定为索引，
// 从而区分 f[int](x) 与 arr[i] = x。
func (p *Parser) isGenericCallAhead() bool {
	saved := p.Lexer.Cursor
	defer p.Lexer.SetCursor(saved)

	depth := 0
	for {
		token := p.Lexer.Next()
		if token.IsEmpty() {
			return false
		}
		if token.Type != lexer.SEPARATOR {
			if token.Type == lexer.NAME || token.Type == lexer.NUMBER {
				// 类型表达式成分：f[int](x)、f[T, U](x)、sizeof[[3]int]()
				continue
			}
			// 字符串常量等其余非 NAME/SEPARATOR 记号：仍是非法的泛型实参
			return false
		}
		switch token.Value {
		case "[":
			depth++
		case "]":
			depth--
			if depth == 0 {
				next := p.Lexer.Next()
				return next.Type == lexer.SEPARATOR && next.Value == "("
			}
		case "*", ".", ",":
			// 类型表达式成分：*T、pkg.Type、f[T, U](x) 的逗号分隔
		default:
			return false
		}
	}
}

func (p *Parser) handleName() *Expression {
	nameStart := p.Lexer.Cursor
	name, _ := p.ParseName(false)
	exp := &Expression{}

	// map[K]V{k: v, ...} 字面量：'map' 是普通 NAME，以 [ 起头快速判定
	if name.Length() == 1 && name[0].Name == "map" {
		saved := p.Lexer.Cursor
		if p.isMapLitAhead() {
			return p.handleMapLit()
		}
		p.Lexer.SetCursor(saved)
	}

	// 尝试匹配(
	token := p.Lexer.Next()
	p.Lexer.SetCursor(token.Cursor)
	if token.Type == lexer.SEPARATOR {
		switch token.Value {
		case "(":
			callBlock := &CallBlock{Name: name}
			if name.String() == "new" || name.String() == "newRC" {
				callBlock.ParseNew(p)
			} else {
				callBlock.ParseCall(p)
			}
			exp.Call = callBlock
			if callBlock.NewType != nil {
				exp.Type = typeSys.MakePointer(callBlock.NewType)
			}
			return exp
		case "{":
			// 结构体字面量 P{field: expr, ...} —— 按字段声明顺序 lowering 为 new(P, ...)
			if lit := p.parseStructLiteral(name); lit != nil {
				return lit
			}
		case "[":
			// 泛型结构体字面量 Box[T]{...}。
			if lit := p.tryParseGenericStructLiteral(name); lit != nil {
				return lit
			}
			// 泛型调用 f[T, U](args)：只有配对 ']' 之后紧跟 '(' 才是类型参数列表。
			// 否则保持变量引用原样返回，交回 ParseExp 走 handleIndex 处理普通索引。
			if p.isGenericCallAhead() {
				callBlock := &CallBlock{Name: name}
				p.Lexer.Skip('[')
				for {
					t := p.parseTypeRef()
					if t == nil {
						p.Error.MissError("Syntax Error", p.Lexer.Cursor,
							"expected type in generic type arguments")
						break
					}
					callBlock.NewTypes = append(callBlock.NewTypes, t)
					peek := p.Lexer.Next()
					if peek.Type == lexer.SEPARATOR && peek.Value == "," {
						continue
					}
					p.Lexer.SetCursor(peek.Cursor)
					break
				}
				p.Lexer.Skip(']')
				if len(callBlock.NewTypes) == 1 {
					// 单类型实参：保留 NewType，兼容既有读取点（IsBuiltinNewAlloc 等）
					callBlock.NewType = callBlock.NewTypes[0]
				}
				callBlock.ParseCall(p)
				exp.Call = callBlock
				return exp
			}
		case "=", ":=", "+=", "-=", "*=", "/=", "%=", "^=", "&=", "|=", "<<=", ">>=":
			// 在解引用语句（*p = v）中，"=" 必须留在表达式树中作为运算符
			if p.PreventNameAssign && token.Value == "=" {
				p.Lexer.SetCursor(token.Cursor)
				break
			}
			block := &VarBlock{}
			// 把指针放到name之前
			p.Lexer.SetCursor(nameStart)
			block.ParseVar(p)
			exp.Var = block
			p.AddChild(&Node{Value: block, Ignore: true})
			return exp
		case "++", "--":
			// 后缀自增/自减是表达式运算符，不是变量声明；交回表达式解析器处理。
			p.Lexer.SetCursor(token.Cursor)
			break
		}
	}

	// 写入变量引用
	exp.Var = &VarBlock{Name: name}
	exp.Var.ParseDefine(p)
	return exp
}

func (p *Parser) handleIndex() *Expression {
	// 状态机解析 [start:end:step]
	index := [3]*Expression{}
	state := 0 // 0=start, 1=end, 2=step
	sawColon := false
	bracketDepth := 1
	// startCursor tracks the start of the current expression within brackets
	// Cursor is already past '[' when handleIndex is called
	startCursor := p.Lexer.Cursor

	for bracketDepth > 0 {
		token := p.Lexer.Next()
		if token.IsEmpty() {
			p.Error.MissError("Expression Error", p.Lexer.Cursor, "expected ']'")
			return nil
		}

		if token.Type == lexer.SEPARATOR {
			switch token.Value {
			case "[":
				bracketDepth++
				continue
			case "]":
				bracketDepth--
				if bracketDepth == 0 {
					// 解析最后一个表达式（如果有）
					if startCursor < token.Cursor {
						p.Lexer.SetCursor(startCursor)
						exp := p.ParseExp(token.Cursor)
						if exp != nil {
							index[state] = exp
						}
					}
					// Advance cursor past the closing ']'
					p.Lexer.SetCursor(token.EndCursor)
					return &Expression{
						Separator:  "[]",
						Index:      index,
						IndexSlice: sawColon,
					}
				}
				continue
			case ":":
				if bracketDepth == 1 {
					sawColon = true
					if startCursor < token.Cursor {
						p.Lexer.SetCursor(startCursor)
						exp := p.ParseExp(token.Cursor)
						if exp != nil {
							index[state] = exp
						}
					}
					state++
					if state > 2 {
						p.Error.MissError("Expression Error", p.Lexer.Cursor, "too many ':' in index")
						return nil
					}
					// 跳过 ':'，推进游标避免重复读取
					p.Lexer.SetCursor(token.EndCursor)
					startCursor = p.Lexer.Cursor
					continue
				}
			}
		}
	}

	return &Expression{
		Separator:  "[]",
		Index:      index,
		IndexSlice: sawColon,
	}
}

// isListLitAfterBracket checks if we're at a Go-style list literal `[]type{...}`.
// Assumes cursor is positioned AFTER the opening `[` (already consumed).
// Returns true if next tokens are `]` then a type name then `{`.
// 也识别定长数组字面量 `[N]type{...}`（`[` 后是长度常量）。
func (p *Parser) isListLitAfterBracket() bool {
	savedCursor := p.Lexer.Cursor
	defer p.Lexer.SetCursor(savedCursor)

	// Must be `]`（空列表），或长度常量 `N]`（定长数组）
	first := p.Lexer.Next()
	if first.Type == lexer.NUMBER {
		if _, err := strconv.Atoi(first.Value); err != nil {
			return false
		}
		closer := p.Lexer.Next()
		if closer.Type != lexer.SEPARATOR || closer.Value != "]" {
			return false
		}
	} else if first.Type == lexer.SEPARATOR && first.Value == "]" {
		// 空列表 `[]T{...}`
	} else {
		return false
	}

	// 后面可以是任意类型表达式（`*T`、`[]T`、`[N]T`、`map[K]V`、嵌套组合等），
	// 以深度计数跟踪内层 '['，遇到匹配的 '{'（深度 0）才确认是列表字面量。
	depth := 0
	for {
		token := p.Lexer.Next()
		if token.IsEmpty() {
			return false
		}
		if token.Type == lexer.SEPARATOR {
			switch token.Value {
			case "[":
				depth++
				continue
			case "]":
				depth--
				if depth < 0 {
					return false
				}
				continue
			case "*", ",", " ", "\t":
				continue
			case "{":
				if depth == 0 {
					return true
				}
				return false
			}
			return false
		}
		if token.Type == lexer.NAME || token.Type == lexer.NUMBER {
			continue
		}
		return false
	}
}

func (p *Parser) handleListLit() *Expression {
	// Parse []type{elem1, elem2, ...}
	// Cursor is positioned after the opening '[' (already consumed by getExp)

	// Consume "]"（定长数组字面量则为长度常量 + "]"）
	arrayLen := 0
	token := p.Lexer.Next()
	if token.Type == lexer.NUMBER {
		n, atoiErr := strconv.Atoi(token.Value)
		if atoiErr != nil {
			p.Error.MissError("Expression Error", p.Lexer.Cursor, "bad array length")
			return nil
		}
		arrayLen = n
		closer := p.Lexer.Next()
		if closer.Type != lexer.SEPARATOR || closer.Value != "]" {
			p.Error.MissError("Expression Error", p.Lexer.Cursor, "expected ']'")
			return nil
		}
	} else if token.Type == lexer.SEPARATOR && token.Value == "]" {
		// 空列表 `[]T{...}`
	} else {
		p.Error.MissError("Expression Error", p.Lexer.Cursor, "expected ']'")
		return nil
	}

	// Parse type annotation
	elemType := p.parseTypeAnnotation()
	if elemType == nil {
		p.Error.MissError("Expression Error", p.Lexer.Cursor, "expected type after ']'")
		return nil
	}

	// Consume "{"
	token = p.Lexer.Next()
	if token.Type != lexer.SEPARATOR || token.Value != "{" {
		p.Error.MissError("Expression Error", p.Lexer.Cursor, "expected '{'")
		return nil
	}

	// Parse {elem1, elem2, ...}
	elems := p.parseBraceList()
	if elems == nil {
		return nil
	}

	// [N]T{...} → 定长数组字面量
	if arrayLen > 0 {
		return &Expression{
			Separator: "array_lit",
			ListElems: elems,
			Type:      typeSys.NewArray(elemType, arrayLen),
		}
	}

	return &Expression{
		Separator: "list_lit",
		ListElems: elems,
		Type:      typeSys.NewList(elemType),
	}
}

// parseBraceList parses {elem1, elem2, ...} and returns the list of expressions
func (p *Parser) parseBraceList() []*Expression {
	elems := []*Expression{}
	braceDepth := 1
	startCursor := p.Lexer.Cursor

	for braceDepth > 0 {
		token := p.Lexer.Next()
		if token.IsEmpty() {
			p.Error.MissError("Expression Error", p.Lexer.Cursor, "expected '}'")
			return nil
		}

		if token.Type == lexer.SEPARATOR {
			switch token.Value {
			case "{":
				braceDepth++
				continue
			case "}":
				braceDepth--
				if braceDepth == 0 {
					// Parse last element if any
					if startCursor < token.Cursor {
						p.Lexer.SetCursor(startCursor)
						exp := p.ParseExp(token.Cursor)
						if exp != nil {
							elems = append(elems, exp)
						}
					}
					p.Lexer.SetCursor(token.Cursor + 1)
					return elems
				}
				continue
			case ",":
				if braceDepth == 1 {
					if startCursor < token.Cursor {
						p.Lexer.SetCursor(startCursor)
						exp := p.ParseExp(token.Cursor)
						if exp != nil {
							elems = append(elems, exp)
						}
					}
					startCursor = p.Lexer.Cursor
					continue
				}
			}
		}
	}

	return elems
}
