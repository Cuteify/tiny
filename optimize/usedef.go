package optimize

import "cuteify/parser"

// UseDefInfo 收集局部变量使用/定义/取址信息，用于保守 DSE/传播。
type UseDefInfo struct {
	Defs      map[string]int  // 变量名 -> 定义/赋值次数
	Uses      map[string]int  // 变量名 -> 读取次数
	AddrTaken map[string]bool // &x / 隐式取址
	InLoop    map[string]bool // 在循环内被赋值
	Global    map[string]bool // 全局或非局部
}

func collectUseDef(root *parser.Node) *UseDefInfo {
	info := &UseDefInfo{
		Defs:      map[string]int{},
		Uses:      map[string]int{},
		AddrTaken: map[string]bool{},
		InLoop:    map[string]bool{},
		Global:    map[string]bool{},
	}
	var walk func(*parser.Node, int)
	walk = func(n *parser.Node, loopDepth int) {
		if n == nil {
			return
		}
		switch v := n.Value.(type) {
		case *parser.VarBlock:
			name := varName(v)
			if name != "" {
				if v.IsDefine {
					info.Defs[name]++
					if loopDepth > 0 {
						info.InLoop[name] = true
					}
				} else {
					info.Defs[name]++ // 赋值也算 def
					if loopDepth > 0 {
						info.InLoop[name] = true
					}
				}
				if v.IsGlobal {
					info.Global[name] = true
				}
			}
			if v.Value != nil {
				walkExprUseDef(v.Value, info, loopDepth)
			}
		case *parser.Expression:
			walkExprUseDef(v, info, loopDepth)
		case *parser.ReturnBlock:
			for _, e := range v.Value {
				walkExprUseDef(e, info, loopDepth)
			}
		case *parser.CallBlock:
			walkCallUseDef(v, info, loopDepth)
		case *parser.IfBlock:
			walkExprUseDef(v.Condition, info, loopDepth)
		case *parser.ForBlock:
			if v.Init != nil {
				walkExprUseDef(v.Init, info, loopDepth)
			}
			if v.Condition != nil {
				walkExprUseDef(v.Condition, info, loopDepth)
			}
			if v.Increment != nil {
				walkExprUseDef(v.Increment, info, loopDepth)
			}
			if v.Range != nil {
				walkExprUseDef(v.Range, info, loopDepth)
			}
			for _, rn := range v.RangeNames {
				if n := varName(rn); n != "" {
					info.Defs[n]++
					info.InLoop[n] = true
				}
			}
			for _, c := range n.Children {
				walk(c, loopDepth+1)
			}
			if ib, ok := n.Value.(*parser.IfBlock); ok && ib.ElseBlock != nil {
				walk(ib.ElseBlock, loopDepth)
			}
			return
		case *parser.SwitchBlock:
			walkExprUseDef(v.Target, info, loopDepth)
		case *parser.CaseBlock:
			for _, e := range v.Values {
				walkExprUseDef(e, info, loopDepth)
			}
		}
		for _, c := range n.Children {
			walk(c, loopDepth)
		}
		if ib, ok := n.Value.(*parser.IfBlock); ok && ib.ElseBlock != nil {
			walk(ib.ElseBlock, loopDepth)
		}
	}
	walk(root, 0)
	return info
}

func walkCallUseDef(c *parser.CallBlock, info *UseDefInfo, loopDepth int) {
	if c == nil {
		return
	}
	for _, a := range c.Args {
		if a != nil && a.Value != nil {
			walkExprUseDef(a.Value, info, loopDepth)
		}
	}
	for _, a := range c.VariadicArgs {
		if a != nil && a.Value != nil {
			walkExprUseDef(a.Value, info, loopDepth)
		}
	}
}

func walkExprUseDef(e *parser.Expression, info *UseDefInfo, loopDepth int) {
	if e == nil {
		return
	}
	// 取址 &x
	if e.Separator == "&" && e.Right != nil {
		if e.Right.Var != nil && e.Right.Var.Name != nil && e.Right.Var.Name.Length() == 1 {
			info.AddrTaken[e.Right.Var.Name.First()] = true
		}
	}
	// 赋值目标计为 def，不计 use（简单变量）
	if e.Separator == "=" || isCompoundAssign(e.Separator) || e.Separator == "++" || e.Separator == "--" {
		if name := assignedName(e); name != "" {
			// 复合赋值/++/-- 也读取
			if e.Separator != "=" {
				info.Uses[name]++
			}
			info.Defs[name]++
			if loopDepth > 0 {
				info.InLoop[name] = true
			}
			// 右侧是 use
			if e.Right != nil {
				walkExprUseDef(e.Right, info, loopDepth)
			}
			if e.Left != nil && e.Separator != "=" && e.Separator != "++" && e.Separator != "--" {
				// 复合赋值左侧已计数
			} else if e.Left != nil && e.Separator == "=" {
				// 左侧可能是索引/字段：其中变量是 use
				walkExprUseDefLeft(e.Left, info, loopDepth)
			}
			return
		}
	}
	// Var 形式赋值/定义：x = y 或 a.b = y
	if e.Var != nil && e.Var.Value != nil {
		name := varName(e.Var)
		if name != "" && !e.Var.IsDefine {
			info.Defs[name]++
			if loopDepth > 0 {
				info.InLoop[name] = true
			}
		} else if name != "" && e.Var.IsDefine {
			info.Defs[name]++
			if loopDepth > 0 {
				info.InLoop[name] = true
			}
		}
		if e.Var.Name != nil && e.Var.Name.Length() > 1 {
			// 字段/索引基对象被读取
			info.Uses[e.Var.Name.First()]++
		}
		walkExprUseDef(e.Var.Value, info, loopDepth)
		// Var.Value 已处理，不再按普通读取计数
		if e.Call != nil {
			walkCallUseDef(e.Call, info, loopDepth)
		}
		walkExprUseDef(e.Left, info, loopDepth)
		walkExprUseDef(e.Right, info, loopDepth)
		for _, ix := range e.Index {
			walkExprUseDef(ix, info, loopDepth)
		}
		for _, le := range e.ListElems {
			walkExprUseDef(le, info, loopDepth)
		}
		for _, me := range e.MapElems {
			walkExprUseDef(me.Key, info, loopDepth)
			walkExprUseDef(me.Value, info, loopDepth)
		}
		return
	}
	if e.Var != nil && e.Var.Name != nil && e.Var.Name.Length() >= 1 {
		info.Uses[e.Var.Name.First()]++
	}
	if e.Call != nil {
		walkCallUseDef(e.Call, info, loopDepth)
	}
	walkExprUseDef(e.Left, info, loopDepth)
	walkExprUseDef(e.Right, info, loopDepth)
	for _, ix := range e.Index {
		walkExprUseDef(ix, info, loopDepth)
	}
	for _, le := range e.ListElems {
		walkExprUseDef(le, info, loopDepth)
	}
	for _, me := range e.MapElems {
		walkExprUseDef(me.Key, info, loopDepth)
		walkExprUseDef(me.Value, info, loopDepth)
	}
}

func walkExprUseDefLeft(e *parser.Expression, info *UseDefInfo, loopDepth int) {
	if e == nil {
		return
	}
	// 对于 a[i]=x, a 和 i 是读取；对 a.b=x, a 是读取
	if e.Var != nil && e.Var.Name != nil && e.Var.Name.Length() >= 1 {
		// 首段变量被读（用于定位对象）
		info.Uses[e.Var.Name.First()]++
	}
	if e.Call != nil {
		walkCallUseDef(e.Call, info, loopDepth)
	}
	// 索引表达式的 index 部分是读
	for _, ix := range e.Index {
		walkExprUseDef(ix, info, loopDepth)
	}
	if e.Left != nil {
		walkExprUseDefLeft(e.Left, info, loopDepth)
	}
	if e.Right != nil {
		walkExprUseDef(e.Right, info, loopDepth)
	}
}
