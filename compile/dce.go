package compile

import (
	"cuteify/parser"
	"sort"
	"strings"
)

// dceRoots 返回不应被引用计数传播禁用的根函数集合。
func (c *Compiler) isDCERoot(fb *parser.FuncBlock) bool {
	if fb == nil || fb.Name == nil {
		return false
	}
	if fb.Name.String() == "main" {
		return true
	}
	// build export
	for _, bf := range fb.BuildFlags {
		if bf.Type == "export" && bf.Export != "" && !bf.Ignore {
			return true
		}
	}
	// runtime helpers emitted directly by codegen: only keep truly unconditional ones.
	// rc/alloc/free helpers are marked after DCE based on reachability/LLR needs.
	// build link providers: codegen may emit raw call to alias (e.g. __string_len/cap).
	for _, bf := range fb.BuildFlags {
		if bf.Type == "link" && bf.Link != "" && !bf.Ignore {
			if (bf.Link == "__string_len" || bf.Link == "__string_cap") && c.stringSyms != nil && c.stringSyms[bf.Link] {
				return true
			}
		}
	}
	return false
}

// collectFuncNodes 收集 AST 中所有 FuncBlock -> Node 映射。
func collectFuncNodes(node *parser.Node, out map[*parser.FuncBlock]*parser.Node) {
	if node == nil {
		return
	}
	if fb, ok := node.Value.(*parser.FuncBlock); ok && fb != nil {
		out[fb] = node
	}
	for _, ch := range node.Children {
		collectFuncNodes(ch, out)
	}
}

// collectCallees 扫描函数体，返回直接引用的 callee 集合（去重）。
func collectCallees(body *parser.Node, resolve ...func(*parser.CallBlock) *parser.FuncBlock) []*parser.FuncBlock {
	var res func(*parser.CallBlock) *parser.FuncBlock
	if len(resolve) > 0 { res = resolve[0] }
	seen := map[*parser.FuncBlock]bool{}
	var out []*parser.FuncBlock
	var walk func(*parser.Node)
	walk = func(n *parser.Node) {
		if n == nil {
			return
		}
		switch v := n.Value.(type) {
		case *parser.CallBlock:
			if v.Func == nil && res != nil {
				if fb := res(v); fb != nil { v.Func = fb }
			}
			if v.Func != nil && !seen[v.Func] {
				seen[v.Func] = true
				out = append(out, v.Func)
			}
			for _, a := range v.Args {
				if a != nil && a.Value != nil {
					walkExprCallees(a.Value, seen, &out, res)
				}
			}
			for _, a := range v.VariadicArgs {
				if a != nil && a.Value != nil {
					walkExprCallees(a.Value, seen, &out, res)
				}
			}
		case *parser.Expression:
			walkExprCallees(v, seen, &out, res)
		case *parser.VarBlock:
			// 函数值引用：VarBlock.Define 指向 FuncBlock 或通过 Value 表达式
			if v.Define.Value != nil {
				if fb, ok := v.Define.Value.(*parser.FuncBlock); ok && fb != nil && !seen[fb] {
					seen[fb] = true
					out = append(out, fb)
				}
			}
			if v.Value != nil {
				walkExprCallees(v.Value, seen, &out, res)
			}
		case *parser.ReturnBlock:
			for _, e := range v.Value {
				if e != nil {
					walkExprCallees(e, seen, &out, res)
				}
			}
		case *parser.IfBlock:
			if v.Condition != nil {
				walkExprCallees(v.Condition, seen, &out, res)
			}
			if v.ElseBlock != nil {
				walk(v.ElseBlock)
			}
		case *parser.ForBlock:
			if v.Condition != nil {
				walkExprCallees(v.Condition, seen, &out, res)
			}
			if v.Init != nil {
				walkExprCallees(v.Init, seen, &out, res)
			}
			if v.Increment != nil {
				walkExprCallees(v.Increment, seen, &out, res)
			}
			if v.Range != nil {
				walkExprCallees(v.Range, seen, &out, res)
			}
		case *parser.SwitchBlock:
			if v.Target != nil {
				walkExprCallees(v.Target, seen, &out, res)
			}
		case *parser.CaseBlock:
			for _, e := range v.Values {
				if e != nil {
					walkExprCallees(e, seen, &out, res)
				}
			}
		case *parser.DeferBlock:
			if v.Call != nil {
				if v.Call.Func != nil && !seen[v.Call.Func] {
					seen[v.Call.Func] = true
					out = append(out, v.Call.Func)
				}
				for _, a := range v.Call.Args {
					if a != nil && a.Value != nil {
						walkExprCallees(a.Value, seen, &out, res)
					}
				}
			}
		case *parser.ElseBlock:
			if v.IfCondition != nil {
				walkExprCallees(v.IfCondition, seen, &out, res)
			}
		case *parser.ArgBlock:
			if v.Default != nil {
				walkExprCallees(v.Default, seen, &out, res)
			}
			if v.Value != nil {
				walkExprCallees(v.Value, seen, &out, res)
			}
		}
		for _, ch := range n.Children {
			walk(ch)
		}
	}
	// walk the function node itself (its children are body)
	if body != nil {
		for _, ch := range body.Children {
			walk(ch)
		}
		// also the node value may be a funcblock with args defaults etc; skip
	}
	return out
}

func walkExprCallees(e *parser.Expression, seen map[*parser.FuncBlock]bool, out *[]*parser.FuncBlock, res func(*parser.CallBlock) *parser.FuncBlock) {
	if e == nil {
		return
	}
	// CallBlock as expression node?
	if e.Call != nil {
		if e.Call.Func == nil && res != nil {
			if fb := res(e.Call); fb != nil { e.Call.Func = fb }
		}
		if e.Call.Func != nil && !seen[e.Call.Func] {
			seen[e.Call.Func] = true
			*out = append(*out, e.Call.Func)
		}
		for _, a := range e.Call.Args {
			if a != nil && a.Value != nil {
				walkExprCallees(a.Value, seen, out, res)
			}
		}
	}
	if e.Left != nil {
		walkExprCallees(e.Left, seen, out, res)
	}
	if e.Right != nil {
		walkExprCallees(e.Right, seen, out, res)
	}
	for _, ix := range e.Index {
		if ix != nil {
			walkExprCallees(ix, seen, out, res)
		}
	}
	for _, le := range e.ListElems {
		if le != nil {
			walkExprCallees(le, seen, out, res)
		}
	}
	for _, me := range e.MapElems {
		if me.Key != nil {
			walkExprCallees(me.Key, seen, out, res)
		}
		if me.Value != nil {
			walkExprCallees(me.Value, seen, out, res)
		}
	}
	// function value reference as identifier
	if e.Var != nil && e.Var.Define.Value != nil {
		if fb, ok := e.Var.Define.Value.(*parser.FuncBlock); ok && fb != nil && !seen[fb] {
			seen[fb] = true
			*out = append(*out, fb)
		}
	}
	// 匿名函数（闭包）
	if e.Anon != nil && !seen[e.Anon] {
		seen[e.Anon] = true
		*out = append(*out, e.Anon)
	}
}

// propagateDead 按用户算法：函数计数为 0 时，沿其调用依次减 1；减到 0 继续传播。
func (c *Compiler) propagateDead(fb *parser.FuncBlock, funcNodes map[*parser.FuncBlock]*parser.Node, dead map[*parser.FuncBlock]bool) {
	if fb == nil || dead[fb] || c.isDCERoot(fb) {
		return
	}
	if fb.Useful > 0 {
		return
	}
	dead[fb] = true
	body := funcNodes[fb]
	if body == nil {
		body = fb.Node
	}
	callees := collectCallees(body)
	for _, callee := range callees {
		if callee == nil || dead[callee] || c.isDCERoot(callee) {
			continue
		}
		callee.Useful--
		if callee.Useful <= 0 {
			c.propagateDead(callee, funcNodes, dead)
		}
	}
}

// runDCE 执行 mark-and-sweep DCE。应在顶层编译、check/预标记完成后调用。
// 从根集合（main/export/codegen 直接发射/runtime helper）出发沿调用边标记可达，
// 不可达函数 Useful 置 0，由后端跳过发射。比引用计数递减更稳健，避免重复 Check
// 导致 Useful 膨胀。
func (c *Compiler) runDCE(root *parser.Node) {
	if root == nil {
		return
	}
	funcNodes := map[*parser.FuncBlock]*parser.Node{}
	collectFuncNodes(root, funcNodes)

	allFuncs := map[*parser.FuncBlock]bool{}
	for fb := range funcNodes {
		allFuncs[fb] = true
	}
	var queue []*parser.FuncBlock
	for fb := range funcNodes {
		queue = append(queue, fb)
	}
	byLast := map[string][]*parser.FuncBlock{}
	byFull := map[string]*parser.FuncBlock{}
	for fb := range allFuncs {
		if fb == nil || fb.Name == nil { continue }
		full := fb.Name.String()
		if _, exists := byFull[full]; !exists { byFull[full] = fb }
		byLast[fb.Name.Last()] = append(byLast[fb.Name.Last()], fb)
	}
	for k := range byLast {
		cands := byLast[k]
		sort.Slice(cands, func(i, j int) bool { return cands[i].Name.String() < cands[j].Name.String() })
		byLast[k] = cands
	}
	resolveDangling := func(cb *parser.CallBlock) *parser.FuncBlock {
		if cb == nil || cb.Name.IsEmpty() { return nil }
		if fb := byFull[cb.Name.String()]; fb != nil { return fb }
		last := cb.Name.Last()
		cands := byLast[last]
		if len(cands) == 1 { return cands[0] }
		if len(cands) > 1 {
			// prefer exact suffix match on full name
			callStr := cb.Name.String()
			for _, fb := range cands {
				if strings.HasSuffix(fb.Name.String(), callStr) { return fb }
			}
			return cands[0]
		}
		return nil
	}

	for i := 0; i < len(queue); i++ {
		body := funcNodes[queue[i]]
		if body == nil {
			body = queue[i].Node
		}
		for _, callee := range collectCallees(body, resolveDangling) {
			if callee != nil && !allFuncs[callee] {
				allFuncs[callee] = true
				queue = append(queue, callee)
			}
		}
	}

	reachable := map[*parser.FuncBlock]bool{}
	var work []*parser.FuncBlock
	enqueue := func(fb *parser.FuncBlock) {
		if fb == nil || reachable[fb] {
			return
		}
		reachable[fb] = true
		work = append(work, fb)
	}
	for fb := range allFuncs {
		if c.isDCERoot(fb) {
			enqueue(fb)
		}
	}
	for i := 0; i < len(work); i++ {
		fb := work[i]
		body := funcNodes[fb]
		if body == nil {
			body = fb.Node
		}
		callees := collectCallees(body, resolveDangling)
		for _, callee := range callees {
			enqueue(callee)
		}
	}

	for fb := range allFuncs {
		if reachable[fb] {
			if fb.Useful <= 0 {
				fb.Useful = 1
			}
		} else {
			fb.Useful = 0
		}
	}

}


// resurrectFromSpecialization marks a newly-created generic specialization and its
// transitive callees as reachable. DCE runs before monomorphization, so functions
// only reachable from specializations may have been incorrectly marked dead.
func (c *Compiler) resurrectFromSpecialization(fb *parser.FuncBlock) {
	if fb == nil {
		return
	}
	// Build a simple name resolver for dangling calls (same problem as DCE: Func==nil at scan time).
	byLast := map[string][]*parser.FuncBlock{}
	byFull := map[string]*parser.FuncBlock{}
	var fbList []*parser.FuncBlock
	if c.Ctx != nil && c.Ctx.FuncBlockCacheOK {
		fbList = c.Ctx.FuncBlockCache
	} else {
		// fallback: scan root
		root := (*parser.Node)(nil)
		if c.Ctx != nil { root = c.Ctx.Now }
		for root != nil && root.Father != nil { root = root.Father }
		if root != nil {
			var walkNodes func(*parser.Node)
			walkNodes = func(n *parser.Node) {
				if n == nil { return }
				if f, ok := n.Value.(*parser.FuncBlock); ok && f != nil { fbList = append(fbList, f) }
				for _, ch := range n.Children { walkNodes(ch) }
			}
			walkNodes(root)
		}
	}
	for _, f := range fbList {
		if f == nil || f.Name == nil { continue }
		full := f.Name.String()
		if _, exists := byFull[full]; !exists { byFull[full] = f }
		byLast[f.Name.Last()] = append(byLast[f.Name.Last()], f)
	}
	for k := range byLast {
		cands := byLast[k]
		sort.Slice(cands, func(i, j int) bool { return cands[i].Name.String() < cands[j].Name.String() })
		byLast[k] = cands
	}
	resolveDangling := func(cb *parser.CallBlock) *parser.FuncBlock {
		if cb == nil || cb.Name.IsEmpty() { return nil }
		if f := byFull[cb.Name.String()]; f != nil { return f }
		last := cb.Name.Last()
		cands := byLast[last]
		if len(cands) == 1 { return cands[0] }
		if len(cands) > 1 {
			callStr := cb.Name.String()
			for _, f := range cands {
				if strings.HasSuffix(f.Name.String(), callStr) { return f }
			}
			return cands[0]
		}
		return nil
	}

	seen := map[*parser.FuncBlock]bool{}
	var walk func(*parser.FuncBlock)
	walk = func(f *parser.FuncBlock) {
		if f == nil || seen[f] {
			return
		}
		seen[f] = true
		if IsGenericFunction(f) && !c.isDCERoot(f) {
			return
		}
		if f.Useful <= 0 {
			f.Useful = 1
		}
		body := f.Node
		if body == nil {
			return
		}
		for _, callee := range collectCallees(body, resolveDangling) {
			walk(callee)
		}
	}
	walk(fb)
}
