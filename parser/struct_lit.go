// 结构体字面量 P{field: expr, ...}
//
// 语义：按字段声明顺序把实参传给 new(P, ...)（栈内结构体槽 + 零值）。
// 与 Go 的组合字面量不同，P{} 在本编译器里总是堆对象：直接 lowering 成
// 内建 new 调用，再由 GC 逃逸分析决定释放点。
//
// 实现限制（v1）：
//   - 字段按名称匹配，声明顺序无关；
//   - 未提供的字段按零值填充；
//   - 匿名嵌入字段不支持字面量初始化（需要逐字段路径）。
package parser

import (
	"cuteify/lexer"
	typeSys "cuteify/type"
)

// parseStructLiteral 尝试把 P{field: expr, ...} 解析为等价的 new(P, ...) 调用。
// 若 name 已解析为非结构体类型，返回 nil（调用者回退到普通变量引用/表达式）。
// 若 name 暂时无法解析（同包前向引用/循环依赖），但语法是 NAME{...}，
// 则解析为 deferred struct literal，待 Check 时回填为实际结构体类型。
func (p *Parser) parseStructLiteral(name Name) *Expression {
	st := lookupStructTypeByName(p, name)

	saved := p.Lexer.Cursor
	open := p.Lexer.Next()
	if open.Type != lexer.SEPARATOR || open.Value != "{" {
		p.Lexer.SetCursor(saved)
		return nil
	}
	p.Lexer.SetCursor(saved)

	if isKnownNonStructType(p, name) {
		return nil
	}
	if !looksLikeStructLitBody(p, saved) {
		return nil
	}

	if st != nil {
		// Re-consume '{' for structLiteralFromType.
		p.Lexer.SetCursor(saved)
		open = p.Lexer.Next()
		if open.Type != lexer.SEPARATOR || open.Value != "{" {
			p.Lexer.SetCursor(saved)
			return nil
		}
		return structLiteralFromType(p, st)
	}

	// Unknown type at parse time. Parse as deferred struct literal to support forward refs/cycles.
	p.Lexer.SetCursor(saved)
	return p.parseDeferredStructLiteral(name)
}

func looksLikeStructLitBody(p *Parser, braceCursor int) bool {
	saved := p.Lexer.Cursor
	p.Lexer.SetCursor(braceCursor)
	open := p.Lexer.Next()
	if open.Type != lexer.SEPARATOR || open.Value != "{" {
		p.Lexer.SetCursor(saved)
		return false
	}
	for {
		tok := p.Lexer.Next()
		if tok.IsEmpty() {
			p.Lexer.SetCursor(saved)
			return false
		}
		if tok.Type == lexer.SEPARATOR {
			switch tok.Value {
			case "}", "\n", "\r", ";", ",":
				if tok.Value == "}" {
					p.Lexer.SetCursor(saved)
					return true
				}
				continue
			default:
				p.Lexer.SetCursor(saved)
				return false
			}
		}
		if tok.Type != lexer.NAME && !isKeywordNameToken(tok.Type) {
			p.Lexer.SetCursor(saved)
			return false
		}
		colon := p.Lexer.Next()
		p.Lexer.SetCursor(saved)
		return colon.Type == lexer.SEPARATOR && colon.Value == ":"
	}
}

// tryParseGenericStructLiteral 尝试解析泛型结构体字面量 Box[T]{...}。
// name 必须是已登记的泛型结构体模板；否则返回 nil（调用者走原有分支）。
func (p *Parser) tryParseGenericStructLiteral(name Name) *Expression {
	tmpl := lookupGenericStructTemplate(p, name.String())
	if tmpl == nil {
		return nil
	}
	saved := p.Lexer.Cursor
	token := p.Lexer.Next()
	if token.Type != lexer.SEPARATOR || token.Value != "[" {
		p.Lexer.SetCursor(saved)
		return nil
	}
	p.Lexer.SetCursor(saved)
	args := p.parseGenericArgList()
	if args == nil {
		return nil
	}
	st := instantiateGenericStruct(tmpl, args)
	if st == nil {
		p.Error.MissError("Type Error", p.Lexer.Cursor,
			"generic struct '"+tmpl.TypeName+"' expects "+itoa(len(tmpl.TypeParams))+" type arguments, got "+itoa(len(args)))
		return nil
	}
	open := p.Lexer.Next()
	if open.Type != lexer.SEPARATOR || open.Value != "{" {
		p.Error.MissError("Syntax Error", p.Lexer.Cursor,
			"expected '{' after generic type arguments of '"+tmpl.TypeName+"'")
		return nil
	}
	return structLiteralFromType(p, st)
}

// parseDeferredStructLiteral parses P{field: expr, ...} when P is not yet resolved.
// It creates a new(P, ...) call with named args and DeferredType markers; Check lowers it later.
func (p *Parser) parseDeferredStructLiteral(name Name) *Expression {
	saved := p.Lexer.Cursor
	open := p.Lexer.Next()
	if open.Type != lexer.SEPARATOR || open.Value != "{" {
		p.Lexer.SetCursor(saved)
		return nil
	}

	pairs := map[string]*Expression{}
	for {
		token := p.Lexer.Next()
		if token.IsEmpty() {
			p.Error.MissError("Struct Error", p.Lexer.Cursor, "unexpected EOF in struct literal")
		}
		if token.Type == lexer.SEPARATOR {
			switch token.Value {
			case "}":
				goto done
			case "\n", "\r", ";", ",":
				continue
			default:
				p.Error.MissError("Struct Error", token.Cursor, "expected field name in struct literal, got '"+token.Value+"'")
			}
		}
		if token.Type != lexer.NAME && !isKeywordNameToken(token.Type) {
			p.Error.MissError("Struct Error", token.Cursor, "expected field name in struct literal")
		}
		fieldName := token.Value
		colon := p.Lexer.Next()
		if colon.Type != lexer.SEPARATOR || colon.Value != ":" {
			p.Error.MissError("Struct Error", colon.Cursor, "expected ':' after field name '"+fieldName+"' in struct literal")
		}
		value := parseFieldValue(p)
		if value == nil {
			p.Error.MissError("Struct Error", p.Lexer.Cursor, "expected value for field '"+fieldName+"' in struct literal")
		}
		pairs[fieldName] = value
	}
done:

	dt := typeSys.NewDeferredType(name.String(), saved, p.Error.Path)
	callBlock := &CallBlock{Name: NewName("new"), NewType: dt, Lit: dt}
	for fname, v := range pairs {
		arg := &ArgBlock{Value: v, Name: NewName(fname), Type: v.Type}
		callBlock.Args = append(callBlock.Args, arg)
	}
	exp := &Expression{Call: callBlock, Type: dt}
	return exp
}

// structLiteralFromType 解析结构体字面量字段并构造对应的 new(T, ...) 调用。
// 调用前游标已位于 '{' 之后。
func structLiteralFromType(p *Parser, st *typeSys.StructType) *Expression {
	// 字段名 → 值表达式
	pairs := map[string]*Expression{}
	for {
		token := p.Lexer.Next()
		if token.IsEmpty() {
			p.Error.MissError("Struct Error", p.Lexer.Cursor, "unexpected EOF in struct literal")
		}
		if token.Type == lexer.SEPARATOR {
			switch token.Value {
			case "}":
				goto done
			case "\n", "\r", ";", ",":
				continue
			default:
				p.Error.MissError("Struct Error", token.Cursor, "expected field name in struct literal, got '"+token.Value+"'")
			}
		}
		if token.Type != lexer.NAME && !isKeywordNameToken(token.Type) {
			p.Error.MissError("Struct Error", token.Cursor, "expected field name in struct literal")
		}
		fieldName := token.Value
		colon := p.Lexer.Next()
		if colon.Type != lexer.SEPARATOR || colon.Value != ":" {
			p.Error.MissError("Struct Error", colon.Cursor, "expected ':' after field name '"+fieldName+"' in struct literal")
		}
		value := parseFieldValue(p)
		if value == nil {
			p.Error.MissError("Struct Error", colon.Cursor, "invalid value for field '"+fieldName+"' in struct literal")
		}
		pairs[fieldName] = value
	}
done:

	// 按字段声明顺序组装 new 调用实参
	callBlock := &CallBlock{Name: NewName("new"), NewType: st, Lit: st}
	for i := range st.StructFields {
		f := st.StructFields[i]
		if f.IsAnon {
			p.Error.MissError("Struct Error", p.Lexer.Cursor, "anonymous embedded field '"+f.ParentName+"' cannot be initialized in struct literal")
		}
		v, ok := pairs[f.Name]
		if !ok {
			continue // 零值字段：new(P) 已经零填充过
		}
		arg := &ArgBlock{Value: v, Name: NewName(f.Name), Type: v.Type}
		callBlock.Args = append(callBlock.Args, arg)
	}

	// 未知字段名报错
	for name := range pairs {
		found := false
		for i := range st.StructFields {
			if st.StructFields[i].Name == name {
				found = true
				break
			}
		}
		if !found {
			p.Error.MissError("Struct Error", p.Lexer.Cursor, "unknown field '"+name+"' in struct literal")
		}
	}

	_ = callBlock
	_ = pairs
	exp := &Expression{Call: callBlock, Type: st}
	return exp
}

// lookupStructTypeByName 从全局类型注册表/作用域查找结构体类型。
// 与 Find 不同，这里不要求进入作用域树（字面量通常在函数体内使用）。
func lookupStructTypeByName(p *Parser, name Name) *typeSys.StructType {
	if name.Length() != 1 {
		return nil
	}
	nameStr := name.String()
	results := p.Find(NewName(nameStr), FindTypeType)
	for _, r := range results {
		if r.Value == nil {
			continue
		}
		switch t := r.Value.(type) {
		case *typeSys.StructType:
			return t
		default:
			// TypeBlock 以 (*TypeBlock) 注册时，走 Type()
			if tb, ok := r.Value.(*TypeBlock); ok {
				if st, ok := tb.Type().(*typeSys.StructType); ok {
					return st
				}
			}
		}
	}
	return nil
}

func isKnownNonStructType(p *Parser, name Name) bool {
	// If it resolves as a var/func/arg, it's definitely not a struct literal type.
	if res := p.Find(name, FindTypeVar|FindTypeFunc|FindTypeArg); len(res) > 0 {
		return true
	}
	results := p.Find(name, FindTypeType)
	for _, r := range results {
		if r.Value == nil {
			continue
		}
		switch v := r.Value.(type) {
		case *typeSys.StructType:
			return false
		case *TypeBlock:
			if _, ok := v.Type().(*typeSys.StructType); ok {
				return false
			}
			return true
		case typeSys.Type:
			if _, ok := v.(*typeSys.StructType); ok {
				return false
			}
			return true
		default:
			return true
		}
	}
	return false
}

// parseFieldValue 解析字段值，遇到顶层 ',' 或 '}' 停止。
// startCursor 必须位于值的第一个 token。
func parseFieldValue(p *Parser) *Expression {
	c := p.Lexer.Cursor
	stop := findValueStop(p)
	if stop <= c {
		return nil
	}
	p.Lexer.SetCursor(c)
	return p.ParseExp(stop)
}

// findValueStop 扫描顶层 ',' 或 '}'（深度优先于嵌套的括号/花括号/列表/map/string）。
// 返回停止符的光标位置（即值的结束位置）。
func findValueStop(p *Parser) int {
	depth := 0
	for {
		token := p.Lexer.Next()
		if token.IsEmpty() {
			return p.Lexer.Cursor
		}
		switch token.Value {
		case "(", "[", "{":
			depth++
		case ")", "]", "}":
			if depth == 0 {
				return token.Cursor
			}
			depth--
		case ",", "\n", "\r", ";":
			if depth == 0 {
				return token.Cursor
			}
		}
	}
}
// derefIfStructLiteralTo 结构体字面量 P{...} 期望的目标是值语义 P 时：
// 把 v 包成 deref（*v），copy 堆临时槽的值。期待 *P 或非结构体时原样返回 v ——
// 绝不帮用户提升 *P → P（语言语义禁止隐式指针→值提升/隐式分配）。
func derefIfStructLiteralTo(v *Expression, target typeSys.Type) *Expression {
	if v == nil || target == nil || v.Type == nil {
		return v
	}
	st, ok := target.(*typeSys.StructType)
	if !ok || st == nil {
		return v
	}
	if v.Call == nil || v.Call.Lit == nil {
		return v
	}
	litSt, ok := v.Call.Lit.(*typeSys.StructType)
	if !ok || litSt == nil {
		return v
	}
	if litSt != st {
		return v
	}
	// 包装为 deref：*v，读取堆中结构体槽
	return &Expression{
		Separator: "*",
		Right:     v,
		Type:      st,
	}
}
// findEnclosingFuncRet 向上遍历作用域找 enclosing FuncBlock 的返回类型列表（找不到返回 nil）。
func findEnclosingFuncRet(p *Parser) []typeSys.Type {
	for block := p.ThisBlock; block != nil; block = block.Father {
		if fb, ok := block.Value.(*FuncBlock); ok {
			return fb.Return
		}
	}
	return nil
}
