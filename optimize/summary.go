package optimize

import (
	"cuteify/gc"
	"cuteify/parser"
	typeSys "cuteify/type"
)

// FnInfo 跨函数摘要：供优化器传播/CTFE 使用。
// 与 gc.FnSummary 互补；重分析时可按函数失效。
type FnInfo struct {
	Key          string
	Func         *parser.FuncBlock
	Node         *parser.Node
	Pure         bool // 无副作用、无全局读写、无堆分配、无未知调用
	Evalable     bool // 可编译期求值（Pure 且参数/返回可表示）
	HasHeap      bool
	HasGlobalRW  bool
	HasUnknown   bool
	ReadsGlobal  bool
	WritesGlobal bool
	Calls        []string
	CalledBy     []string
	Dirty        bool
}

type Analysis struct {
	Funcs   map[string]*FnInfo
	ByBlock map[*parser.FuncBlock]*FnInfo
}

func BuildAnalysis(root *parser.Node) *Analysis {
	a := &Analysis{Funcs: map[string]*FnInfo{}, ByBlock: map[*parser.FuncBlock]*FnInfo{}}
	a.collect(root)
	a.seedFromGC()
	a.compute()
	return a
}

func (a *Analysis) seedFromGC() {
	if gc.AnalyzedRoot() == nil {
		return
	}
	for key, fi := range a.Funcs {
		fs := gc.Table[key]
		if fs == nil {
			continue
		}
		// 复用 GC 跨函数摘要的重分析结果
		if fs.HasHeapAllocs {
			fi.HasHeap = true
		}
		if fs.HasGlobalOwnStore {
			fi.HasGlobalRW = true
			fi.WritesGlobal = true
		}
		if len(fs.CallsAny) > 0 {
			fi.HasUnknown = true
		}
	}
}

func (a *Analysis) collect(n *parser.Node) {
	if n == nil {
		return
	}
	if fb, ok := n.Value.(*parser.FuncBlock); ok && fb.Name != nil {
		key := fb.Name.String()
		if _, exists := a.Funcs[key]; !exists {
			fi := &FnInfo{Key: key, Func: fb, Node: n}
			a.Funcs[key] = fi
			a.ByBlock[fb] = fi
		}
	}
	for _, c := range n.Children {
		a.collect(c)
	}
}

func (a *Analysis) compute() {
	// 初始扫描：局部事实
	for _, fi := range a.Funcs {
		a.scanLocal(fi)
	}
	// 不动点：传播纯度/可求值
	for i := 0; i < 32; i++ {
		changed := false
		for _, fi := range a.Funcs {
			oldPure, oldEval := fi.Pure, fi.Evalable
			a.propagate(fi)
			if fi.Pure != oldPure || fi.Evalable != oldEval {
				changed = true
			}
		}
		if !changed {
			break
		}
	}
	// calledBy
	for _, fi := range a.Funcs {
		fi.CalledBy = fi.CalledBy[:0]
	}
	for _, fi := range a.Funcs {
		for _, c := range fi.Calls {
			if callee := a.Funcs[c]; callee != nil {
				callee.CalledBy = append(callee.CalledBy, fi.Key)
			}
		}
	}
}

func (a *Analysis) scanLocal(fi *FnInfo) {
	fb := fi.Func
	if fb == nil {
		return
	}
	// 保守：泛型/匿名/env/方法/外部链接暂不 CTFE
	if len(fb.TypeParams) > 0 || fb.Anon || fb.EnvParam {
		fi.HasUnknown = true
	}
	for _, bf := range fb.BuildFlags {
		if bf.Ignore {
			continue
		}
		if bf.Type == "link" || bf.Type == "syscall" || bf.Type == "asm" {
			fi.HasUnknown = true
		}
	}
	// 扫描函数体
	var walk func(*parser.Node)
	walk = func(n *parser.Node) {
		if n == nil {
			return
		}
		switch v := n.Value.(type) {
		case *parser.CallBlock:
			a.scanCall(fi, v)
		case *parser.Expression:
			a.scanExpr(fi, v)
		case *parser.VarBlock:
			if v.IsGlobal {
				if v.Value != nil {
					fi.WritesGlobal = true
					fi.HasGlobalRW = true
				}
			}
			if v.Value != nil {
				a.scanExpr(fi, v.Value)
			}
		case *parser.ReturnBlock:
			for _, e := range v.Value {
				a.scanExpr(fi, e)
			}
		}
		for _, c := range n.Children {
			walk(c)
		}
		if ib, ok := n.Value.(*parser.IfBlock); ok && ib.ElseBlock != nil {
			walk(ib.ElseBlock)
		}
	}
	walk(fi.Node)
}

func (a *Analysis) scanCall(fi *FnInfo, c *parser.CallBlock) {
	if c == nil {
		return
	}
	if c.IsRC || c.IsBuiltinNewAlloc() {
		fi.HasHeap = true
	}
	if c.Func != nil && c.Func.Name != nil {
		key := c.Func.Name.String()
		fi.Calls = append(fi.Calls, key)
	} else {
		fi.HasUnknown = true
	}
	for _, arg := range c.Args {
		if arg != nil && arg.Value != nil {
			a.scanExpr(fi, arg.Value)
		}
	}
	for _, arg := range c.VariadicArgs {
		if arg != nil && arg.Value != nil {
			a.scanExpr(fi, arg.Value)
		}
	}
}

func (a *Analysis) scanExpr(fi *FnInfo, e *parser.Expression) {
	if e == nil {
		return
	}
	if e.Call != nil {
		a.scanCall(fi, e.Call)
	}
	if e.Var != nil && e.Var.IsGlobal {
		fi.ReadsGlobal = true
		fi.HasGlobalRW = true
		if e.Var.Value != nil {
			fi.WritesGlobal = true
		}
	}
	// 全局写/地址相关保守处理
	if e.Separator == "&" && e.Right != nil && e.Right.Var != nil && e.Right.Var.IsGlobal {
		fi.ReadsGlobal = true
		fi.HasGlobalRW = true
	}
	if e.Separator == "=" || isCompoundAssign(e.Separator) || e.Separator == "++" || e.Separator == "--" {
		if nameIsGlobalLHS(e) {
			fi.WritesGlobal = true
			fi.HasGlobalRW = true
		}
	}
	a.scanExpr(fi, e.Left)
	a.scanExpr(fi, e.Right)
	for _, ix := range e.Index {
		a.scanExpr(fi, ix)
	}
	for _, le := range e.ListElems {
		a.scanExpr(fi, le)
	}
	for _, me := range e.MapElems {
		a.scanExpr(fi, me.Key)
		a.scanExpr(fi, me.Value)
	}
}

func nameIsGlobalLHS(e *parser.Expression) bool {
	if e == nil {
		return false
	}
	if e.Var != nil && e.Var.IsGlobal {
		return true
	}
	if e.Left != nil && e.Left.Var != nil && e.Left.Var.IsGlobal && e.Left.Var.Name != nil && e.Left.Var.Name.Length() >= 1 {
		return true
	}
	return false
}

func (a *Analysis) propagate(fi *FnInfo) {
	fi.Pure = !fi.HasHeap && !fi.HasGlobalRW && !fi.HasUnknown && !fi.ReadsGlobal && !fi.WritesGlobal
	fi.Evalable = fi.Pure
	if !fi.Evalable {
		return
	}
	// 所有调用必须可求值
	for _, ck := range fi.Calls {
		callee := a.Funcs[ck]
		if callee == nil {
			fi.Pure = false
			fi.Evalable = false
			return
		}
		if !callee.Evalable {
			fi.Evalable = false
			// Pure 允许调用 pure 但不可 CTFE 的？保守：要求 callee pure
			if !callee.Pure {
				fi.Pure = false
			}
			return
		}
	}
	// 参数和返回值必须是可表示的标量/字符串/无复杂堆类型
	if !a.funcTypeEvaluatable(fi.Func) {
		fi.Evalable = false
	}
}

func (a *Analysis) funcTypeEvaluatable(fb *parser.FuncBlock) bool {
	for _, arg := range fb.Args {
		if !typeEvaluatable(arg.Type) {
			return false
		}
	}
	for _, r := range fb.Return {
		if !typeEvaluatable(r) {
			return false
		}
	}
	return true
}

func typeEvaluatable(t typeSys.Type) bool {
	if t == nil {
		return true
	}
	k := t.Kind()
	switch k {
	case "int", "uint", "i8", "i16", "i32", "i64", "u8", "u16", "u32", "u64", "byte", "rune", "f32", "f64", "float", "bool", "string", "void":
		return true
	default:
		return false
	}
}

func (a *Analysis) MarkDirty(key string) {
	fi := a.Funcs[key]
	if fi == nil || fi.Dirty {
		return
	}
	fi.Dirty = true
	// 调用者可能因 callee 摘要变化而变化
	for _, caller := range fi.CalledBy {
		a.MarkDirty(caller)
	}
}

func (a *Analysis) RecomputeDirty() {
	for i := 0; i < 32; i++ {
		changed := false
		for _, fi := range a.Funcs {
			if !fi.Dirty {
				continue
			}
			// 重新扫描局部事实
			fi.HasHeap = false
			fi.HasGlobalRW = false
			fi.HasUnknown = false
			fi.ReadsGlobal = false
			fi.WritesGlobal = false
			fi.Calls = fi.Calls[:0]
			a.scanLocal(fi)
			fi.Dirty = false
			changed = true
		}
		if !changed {
			break
		}
		// 重新传播
		for j := 0; j < 32; j++ {
			propChanged := false
			for _, fi := range a.Funcs {
				oldPure, oldEval := fi.Pure, fi.Evalable
				a.propagate(fi)
				if fi.Pure != oldPure || fi.Evalable != oldEval {
					propChanged = true
				}
			}
			if !propChanged {
				break
			}
		}
		a.rebuildCalledBy()
	}
}

func (a *Analysis) rebuildCalledBy() {
	for _, fi := range a.Funcs {
		fi.CalledBy = fi.CalledBy[:0]
	}
	for _, fi := range a.Funcs {
		for _, c := range fi.Calls {
			if callee := a.Funcs[c]; callee != nil {
				callee.CalledBy = append(callee.CalledBy, fi.Key)
			}
		}
	}
}
