package gc

import (
	"sort"
	"strings"

	"cuteify/parser"
	"cuteify/type"
)

// analyzer 全程序摘要分析器。
// 输入为包合并、Check 重试完成之后的根 AST；
// 输出写入 Table（键 = 函数全路径名）。
type analyzer struct {
	fns   map[string]*parser.FuncBlock // 全路径名 → 定义块
	nodes map[string]*parser.Node      // 全路径名 → 函数体节点（Children 即语句）
	// 工作表：每函数“返回值携带拥有指针”与“体内有无 any 调用”的当前态，
	// 迭代至不动点后再落盘到 Table。
	retOwned map[string]bool
	retEsc   map[string]Escape
	anyCalls map[string][]string
	changed  bool
	// localCache 函数体 → 局部变量名 → 所有权来源。用于识别 `ret result`
	// 这类“返回局部变量”的拥有型返回值；按 body 指针缓存，不动点迭代内复用。
	localCache map[*parser.Node]map[string]*retOwnInfo
	// localBusy 递归保护：局部变量初始化表达式可能互相引用。
	localBusy map[*parser.Node]map[string]bool
	// calleeView 收紧阶段使用的被调摘要快照；nil 表示直接读 Table。
	calleeView map[string]*FnSummary
}

// analyzeBackend 遍历根 AST，构建全程序函数摘要（不动点迭代后写入 Table）。
// 必须在 package 合并与 rootNode.Check() 之后调用。
func analyzeBackend(root *parser.Node) {
	Table = map[string]*FnSummary{}
	LLRResults = map[string]*LLRResult{}
	a := newAnalyzer(root)
	a.computeSummaries()
	a.computeLLR()
	lastAnalyzer = a
}

// lastAnalyzer 最近一次分析器（用于增量/LLR 重算）。
var lastAnalyzer *analyzer

func newAnalyzer(root *parser.Node) *analyzer {
	a := &analyzer{
		fns:        map[string]*parser.FuncBlock{},
		nodes:      map[string]*parser.Node{},
		retOwned:   map[string]bool{},
		retEsc:     map[string]Escape{},
		anyCalls:   map[string][]string{},
		localCache: map[*parser.Node]map[string]*retOwnInfo{},
		localBusy:  map[*parser.Node]map[string]bool{},
	}
	a.collectFuncs(root)
	return a
}

func (a *analyzer) computeSummaries() {
	// 初始化每函数摘要骨架
	for key, fb := range a.fns {
		fs := &FnSummary{Name: key}
		for i, ag := range fb.Args {
			if owningType(ag.Type) {
				ps := fs.EnsureParam(i)
				ps.Index = i
				ps.Mode = ModeRead
				ps.Escape = EscNone
			}
		}
		if len(fb.Return) > 0 && owningType(fb.Return[0]) {
			fs.RetOwned = true
			fs.RetEscape = EscCaller
			fs.RetKind = RetUnknown
		}
		Table[key] = fs
		a.retOwned[key] = fs.RetOwned
		a.retEsc[key] = fs.RetEscape
		a.anyCalls[key] = nil
	}

	// 不动点迭代：参数逃逸沿调用边反向传播
	for {
		a.changed = false
		a.localCache = map[*parser.Node]map[string]*retOwnInfo{}
		a.localBusy = map[*parser.Node]map[string]bool{}
		for key, fb := range a.fns {
			a.analyzeBody(key, fb, a.nodes[key])
		}
		if !a.changed {
			break
		}
	}
	a.tightenParams()
	a.finalizeSummaries()
}

func (a *analyzer) finalizeSummaries() {
	keys := make([]string, 0, len(Table))
	for k := range Table {
		keys = append(keys, k)
	}
	sort.Strings(keys)
	for _, k := range keys {
		fs := Table[k]
		if esc, ok := a.retEsc[k]; ok {
			fs.RetEscape = esc
		}
		sort.Slice(fs.Params, func(i, j int) bool { return fs.Params[i].Index < fs.Params[j].Index })
	}
}

func (a *analyzer) computeLLR() {
	markFieldAliasStructs(a.fns, a.nodes)
	LLRResults = map[string]*LLRResult{}
	for fnKey, fb := range a.fns {
		fs := Table[fnKey]
		if fs == nil {
			continue
		}
		body := a.nodes[fnKey]
		res := ComputeLLR(fnKey, fb, fs, body)
		LLRResults[fnKey] = res
	}
}

// AnalyzeSummaries 仅计算跨函数摘要（不计算 LLR）。用于优化器与 GC 共享重分析。
func AnalyzeSummaries(root *parser.Node) {
	if root == nil {
		return
	}
	Table = map[string]*FnSummary{}
	LLRResults = map[string]*LLRResult{}
	a := newAnalyzer(root)
	a.computeSummaries()
	lastAnalyzer = a
	analyzedRoot = root
	llrDone = false
}

// AnalyzeLLR 在已有摘要基础上计算 LLR。需先 AnalyzeSummaries/Analyze。
func AnalyzeLLR(root *parser.Node) {
	if root == nil || lastAnalyzer == nil {
		return
	}
	lastAnalyzer.computeLLR()
	analyzedRoot = root
	llrDone = true
}

// calleeSummary 返回被调函数摘要。收紧阶段优先使用快照，避免“重置当前
// 参数 → 调用方读到零值”导致的欠近似。
func (a *analyzer) calleeSummary(key string) *FnSummary {
	if a.calleeView != nil {
		if fs := a.calleeView[key]; fs != nil {
			return fs
		}
	}
	return Table[key]
}

// tightenParams 以“快照 + 重置重算”的 Jacobi 方式重算参数摘要。
// 原不动点只做单调提升；RetKind 从 Unknown 收紧为 Fresh 后，早期误提升的
// 参数需要回落。每轮用上一轮摘要作为被调视图，当前摘要从初始态重算，
// 因此参数值只会逐轮下降，最终收敛。
func (a *analyzer) tightenParams() {
	for round := 0; round < 32; round++ {
		prev := make(map[string]*FnSummary, len(Table))
		for k, fs := range Table {
			cp := *fs
			cp.Params = append([]ParamSummary(nil), fs.Params...)
			prev[k] = &cp
		}
		for _, fs := range Table {
			for i := range fs.Params {
				fs.Params[i].Escape = EscNone
				fs.Params[i].Mode = ModeRead
			}
		}
		a.localCache = map[*parser.Node]map[string]*retOwnInfo{}
		a.localBusy = map[*parser.Node]map[string]bool{}
		a.calleeView = prev
		for key, fb := range a.fns {
			a.analyzeBody(key, fb, a.nodes[key])
		}
		a.calleeView = nil
		if paramsEqual(Table, prev) {
			return
		}
	}
}

// paramsEqual 比较当前摘要与快照的参数集合是否一致。
func paramsEqual(cur, prev map[string]*FnSummary) bool {
	for k, cf := range cur {
		pf := prev[k]
		if pf == nil || len(cf.Params) != len(pf.Params) {
			return false
		}
		for i := range cf.Params {
			if cf.Params[i] != pf.Params[i] {
				return false
			}
		}
	}
	return true
}

// collectFuncs 递归收集全树 FuncBlock。
func (a *analyzer) collectFuncs(n *parser.Node) {
	if n == nil {
		return
	}
	if fb, ok := n.Value.(*parser.FuncBlock); ok && fb.Name != nil {
		key := fb.Name.String()
		if _, dup := a.fns[key]; !dup {
			a.fns[key] = fb
			a.nodes[key] = n
		}
	}
	for _, ch := range n.Children {
		a.collectFuncs(ch)
	}
}

// analyzeBody 流不敏感扫描单个函数体，更新其摘要；有变化置 changed。
func (a *analyzer) analyzeBody(key string, fb *parser.FuncBlock, body *parser.Node) {
	fs := Table[key]
	if fs == nil {
		return
	}
	// scanExpr 统一处理表达式位置：传播堆分配标志与被调参数逃逸。
	// 条件/增量/初始化/右值等位置都不是 AST 子节点，必须显式扫描，
	// 否则条件里的 owning 调用既不会让 HasHeapAllocs 变真，也不会传播逃逸。
	scanExpr := func(e *parser.Expression) {
		if e == nil {
			return
		}
		if !fs.HasHeapAllocs && exprAllocates(e) {
			fs.HasHeapAllocs = true
			a.changed = true
		}
		walkExprCalls(e, func(cb *parser.CallBlock) { a.applyCallee(key, fs, cb, fb, body) })
	}

	var walk func(n *parser.Node)
	walk = func(n *parser.Node) {
		if body != nil && n == nil {
			return
		}
		if n == nil {
			return
		}
		switch v := n.Value.(type) {
		case *parser.ReturnBlock:
			// 仅当返回类型本身是拥有指针时，返回表达式引用参数才算逃逸
			// （如 print 返回 i32 只是消费参数，不构成逃逸）
			retOwns := len(fb.Return) > 0 && owningType(fb.Return[0])
			for _, rv := range v.Value {
				if rv == nil {
					continue
				}
				if retOwns {
					o := a.exprOwnership(rv, fb, body)
					if o.unknown {
						// 无法证明来源：保守地把表达式引用的拥有参数都当作
						// 可能别名返回，避免调用方误释放仍被返回的对象。
						for _, pi := range refsTrackedParams(rv, fb) {
							a.bumpParam(fs, pi, EscCaller, ModeOtherRef)
						}
						if o.global {
							a.bumpRet(key, EscGlobal)
						} else {
							a.bumpRet(key, EscCaller)
						}
					} else {
						// 只提升真正可能被返回/借用的参数；Fresh 路径不提升。
						for _, pi := range maskIndices(o.alias | o.borrow) {
							a.bumpParam(fs, pi, EscCaller, ModeOtherRef)
						}
						if o.alias != 0 || o.borrow != 0 {
							a.bumpRet(key, EscCaller)
						}
						// Fresh 返回值中嵌入的参数（如 ret &S{f:p} / ret new(S,p)）
						// 通过返回的堆对象逃逸，必须按 EscHeapObj 保守提升。
						for _, pi := range refsStoredInFreshAlloc(rv, fb) {
							a.bumpParam(fs, pi, EscHeapObj, ModeOtherRef)
						}
					}
				}
				// 传播 HasHeapAllocs：ret 调用了有堆分配的函数
				if !fs.HasHeapAllocs && exprAllocates(rv) {
					fs.HasHeapAllocs = true
					a.changed = true
				}
				// 返回表达式里的嵌套调用也要传播逃逸
				walkExprCalls(rv, func(cb *parser.CallBlock) { a.applyCallee(key, fs, cb, fb, body) })
			}
		case *parser.VarBlock:
			// 赋值语句（IsDefine=false）：目标是全局 且 右值为拥有值
			// （引用参数 / 调用 RetOwned 函数 / 字符串拼接）→ EscGlobal
			// + 标记函数含全局拥有存储（保守门槛）
			if !v.IsDefine && v.IsGlobal && v.Value != nil {
				o := a.exprOwnership(v.Value, fb, body)
				if o.unknown {
					for _, pi := range refsTrackedParams(v.Value, fb) {
						a.bumpParam(fs, pi, EscGlobal, ModeOtherRef)
					}
				} else {
					for _, pi := range maskIndices(o.alias | o.borrow) {
						a.bumpParam(fs, pi, EscGlobal, ModeOtherRef)
					}
				}
				// 全局赋值右值是拥有类型（新分配或参数别名）时，函数体内存在
				// 全局拥有存储；本函数禁用自动释放优化。不要把这个函数级标志
				// 传播给调用方——调用方仍按 ParamEscapes 的逐参数摘要处理。
				if v.Value.Type != nil && owningType(v.Value.Type) && !fs.HasGlobalOwnStore {
					fs.HasGlobalOwnStore = true
					a.changed = true
				}
			}
			// 字段写入 p.f = v：v 被存进堆对象的字段，按 EscHeapObj 逃逸
			// （反方向不成立：写字段只改容器内容，容器参数本身不逃逸）。
			// 漏掉这条会让 astAdd(p, c) 这类“把节点挂进别人字段”的帮助函数
			// 摘要全是 EscNone，调用方随后就把已挂树的节点释放掉。
			if !v.IsDefine && len(v.Name) > 1 && v.Value != nil {
				if v.Value.Type == nil || owningType(v.Value.Type) {
					for _, pi := range refsTrackedParams(v.Value, fb) {
						a.bumpParam(fs, pi, EscHeapObj, ModeOtherRef)
					}
				}
			}
			scanExpr(v.Value)
		case *parser.CallBlock:
			if v.IsBuiltinNewAlloc() && !fs.HasHeapAllocs {
				fs.HasHeapAllocs = true
				a.changed = true
			}
			a.applyCallee(key, fs, v, fb, body)
		case *parser.Expression:
			// 独立表达式语句（调用、赋值）里的分配与调用逃逸。
			// 元素/解引用/字段写入 s[i]=v、*p=v、p.f=v 把拥有值存进堆容器，
			// 被存储值中引用的参数按 EscHeapObj 逃逸。deref= 的值在 Left，指针在 Right。
			if v.Var == nil && (v.Separator == "[]=" || v.Separator == "=" || v.Separator == "deref=") {
				stored := v.Right
				if v.Separator == "deref=" {
					stored = v.Left
				}
				if stored != nil && (stored.Type == nil || owningType(stored.Type)) {
					for _, pi := range refsTrackedParams(stored, fb) {
						a.bumpParam(fs, pi, EscHeapObj, ModeOtherRef)
					}
				}
			}
			scanExpr(v)
		case *parser.IfBlock:
			scanExpr(v.Condition)
			// ElseBlock 不在 Children 里，显式下钻；then 体仍由通用
			// Children 循环处理。
			if v.ElseBlock != nil {
				walk(v.ElseBlock)
			}
		case *parser.ForBlock:
			scanExpr(v.Init)
			scanExpr(v.Condition)
			scanExpr(v.Increment)
			scanExpr(v.Range)
		}
		for _, ch := range n.Children {
			walk(ch)
		}
	}
	if body != nil {
		walk(body)
	}
	a.updateRetSummary(fs, fb, body)
}

// retOwnInfo 单个 return 表达式的所有权来源。
type retOwnInfo struct {
	fresh   bool
	alias   uint64
	borrow  uint64
	unknown bool
	global  bool // 返回全局/外层作用域对象（非 fresh，不可由调用者释放）
}

// updateRetSummary 重新计算函数返回值摘要（不动点迭代内调用）。
func (a *analyzer) updateRetSummary(fs *FnSummary, fb *parser.FuncBlock, body *parser.Node) {
	if fs == nil || fb == nil || len(fb.Return) == 0 || !owningType(fb.Return[0]) {
		if fs != nil {
			fs.RetKind = RetNone
			fs.RetAliasMask = 0
			fs.RetBorrowMask = 0
		}
		return
	}
	seenFresh := false
	seenAlias := false
	seenBorrow := false
	unknown := false
	var aliasMask, borrowMask uint64
	var walk func(n *parser.Node)
	walk = func(n *parser.Node) {
		if n == nil || unknown {
			return
		}
		if rb, ok := n.Value.(*parser.ReturnBlock); ok {
			for _, rv := range rb.Value {
				if rv == nil {
					continue
				}
				o := a.exprOwnership(rv, fb, body)
				if o.unknown {
					// 不提前返回：exprOwnership 在 unknown 时也可能给出
					// alias/borrow mask（如返回值来自参数内部指针）。
					// 丢弃 mask 会让调用方把“仍被容器引用的返回值”当临时释放。
					unknown = true
				}
				if o.fresh {
					seenFresh = true
				}
				if o.alias != 0 {
					seenAlias = true
					aliasMask |= o.alias
				}
				if o.borrow != 0 {
					seenBorrow = true
					borrowMask |= o.borrow
				}
				if !o.fresh && o.alias == 0 && o.borrow == 0 {
					// 零值/nil 返回对调用方是安全的（free(0) no-op）。
					if rv != nil && isNullishConst(rv) {
						seenFresh = true
					} else {
						// 拥有型返回但来源既非新分配也非已知别名：保守视为未知。
						unknown = true
						return
					}
				}
			}
		}
		for _, ch := range n.Children {
			walk(ch)
		}
		// ElseBlock 不在 Children 列表里，返回摘要也要覆盖 else 分支。
		if ib, ok := n.Value.(*parser.IfBlock); ok && ib != nil && ib.ElseBlock != nil {
			walk(ib.ElseBlock)
		}
	}
	walk(body)
	kind := RetUnknown
	switch {
	case unknown:
		kind = RetUnknown
	case seenFresh && (seenAlias || seenBorrow):
		kind = RetUnknown
	case seenFresh:
		kind = RetFresh
	case seenAlias:
		kind = RetAliasParam
	case seenBorrow:
		kind = RetBorrowParam
	}
	if fs.RetKind != kind || fs.RetAliasMask != aliasMask || fs.RetBorrowMask != borrowMask {
		fs.RetKind = kind
		fs.RetAliasMask = aliasMask
		fs.RetBorrowMask = borrowMask
		a.changed = true
	}
}

// exprOwnership 判断表达式作为拥有型返回值时的来源。
// 只关心“是否新分配/是否可能复用参数对象”，不追踪具体堆对象。
// body 用于识别 `ret result` 这类返回函数内局部变量的情况。
func (a *analyzer) exprOwnership(e *parser.Expression, fb *parser.FuncBlock, body *parser.Node) retOwnInfo {
	var out retOwnInfo
	if e == nil {
		return out
	}
	merge := func(o retOwnInfo) {
		out.fresh = out.fresh || o.fresh
		out.alias |= o.alias
		out.borrow |= o.borrow
		out.unknown = out.unknown || o.unknown
		out.global = out.global || o.global
	}
	if e.Var != nil && e.Var.Name != nil && len(e.Var.Name) > 0 {
		root := e.Var.Name.First()
		if idx, ok := paramIndexByName(fb, root); ok {
			if len(e.Var.Name) == 1 {
				out.alias |= 1 << uint(idx)
			} else {
				// p.field / p[i]：返回值借用参数对象内部，不拥有参数本身。
				out.borrow |= 1 << uint(idx)
			}
			return out
		}
		if len(e.Var.Name) == 1 {
			if lo, ok := a.localOwnership(root, fb, body); ok {
				return lo
			}
		}
		// 非参数、非函数内局部变量（全局/外层作用域），或返回局部变量的
		// 字段/元素：无法证明所有权来源，保守视为未知。global 标记阻止
		// condTempFreeable 将其误判为可释放的 fresh 分配（如 ret gKwList）。
		out.unknown = true
		out.global = true
		return out
	}
	if e.Call != nil {
		cb := e.Call
		if cb.IsBuiltinNewAlloc() {
			out.fresh = true
		} else if cb.Func != nil {
			key := callKey(cb)
			cs := a.calleeSummary(key)
			if cs == nil {
				if len(cb.Func.Return) > 0 && owningType(cb.Func.Return[0]) {
					out.unknown = true
				}
			} else if fb != nil && fb.Name != nil && key == fb.Name.String() {
				// 自递归调用：乐观按 Fresh 处理，避免 RetKind=Unknown 的不动点死锁。
				// 若函数存在其他非 fresh/alias/borrow 返回路径，外层 walk 会将其置 Unknown。
				out.fresh = true
			} else {
				am := a.mapMaskThroughArgs(cs.RetAliasMask, cb, fb, body)
				bm := a.mapMaskThroughArgs(cs.RetBorrowMask, cb, fb, body)
				switch cs.RetKind {
				case RetFresh:
					out.fresh = true
				case RetAliasParam:
					if am != 0 || bm != 0 {
						out.alias |= am
						out.borrow |= bm
					} else {
						// 别名目标映射后不指向调用方参数：通常是别名了调用方局部 fresh 对象。
						out.fresh = true
					}
				case RetBorrowParam:
					if am != 0 || bm != 0 {
						out.alias |= am
						out.borrow |= bm
					} else {
						out.fresh = true
					}
				case RetUnknown:
					out.unknown = true
				}
				// 混合路径（Fresh + alias/borrow）仍传播别名位。
				out.alias |= am
				out.borrow |= bm
			}
		}
		// 嵌套实参里的分配不影响“返回值来源”；但实参中的未知调用可能
		// 已经保存了参数，这由 applyCallee 单独处理。
		return out
	}
	if e.IsConst() && typeSys.CheckKind(e.Type, "string") {
		// 空字符串常量在代码生成中是 ptr=0/len=0/cap=0，调用方 free(nil)
		// 安全，可视为 fresh；非空字符串常量指向静态标签，绝不能 free。
		if e.StringVal == "" {
			out.fresh = true
		} else {
			out.unknown = true
		}
		return out
	}
	if e.ConstNil {
		// nil 指针：调用方 free(nil) 安全。
		out.fresh = true
		return out
	}
	if e.Separator == "+" && e.Type != nil && typeSys.CheckKind(e.Type, "string") {
		// 字符串拼接总是产生新缓冲，不借用操作数。
		out.fresh = true
		return out
	}
	// 其它复合表达式：保守合并子表达式来源。
	merge(a.exprOwnership(e.Left, fb, body))
	merge(a.exprOwnership(e.Right, fb, body))
	for _, ix := range e.Index {
		if ix != nil {
			merge(a.exprOwnership(ix.Left, fb, body))
			merge(a.exprOwnership(ix.Right, fb, body))
		}
	}
	return out
}

// localOwnership 判断 name 是否为函数体内的拥有型局部变量，并返回其
// 所有权来源。只有函数体内存在该变量的声明时才返回 ok=true。
// 扫描所有初始化/直接赋值：任一赋值来自参数或未知来源，mask/unknown
// 会保留下来，调用方因此不会自动释放返回值。
func (a *analyzer) localOwnership(name string, fb *parser.FuncBlock, body *parser.Node) (retOwnInfo, bool) {
	if body == nil || name == "" || fb == nil {
		return retOwnInfo{}, false
	}
	// 对局部变量取地址后，函数可能通过指针写入参数/静态缓冲（如
	// strings.view 的 `var result; &result; *_p = ptr`）。此时
	// “零值初始化”不能证明返回值归调用方所有，必须保守判为未知，
	// 否则调用方会 free 掉底层缓冲区。
	if bodyTakesAddrOfNode(body, name) {
		return retOwnInfo{unknown: true}, true
	}
	if a.localCache == nil {
		a.localCache = map[*parser.Node]map[string]*retOwnInfo{}
	}
	if a.localBusy == nil {
		a.localBusy = map[*parser.Node]map[string]bool{}
	}
	cache := a.localCache[body]
	if cache == nil {
		cache = map[string]*retOwnInfo{}
		a.localCache[body] = cache
	}
	if o, ok := cache[name]; ok {
		if o == nil {
			return retOwnInfo{}, false
		}
		return *o, true
	}
	busy := a.localBusy[body]
	if busy == nil {
		busy = map[string]bool{}
		a.localBusy[body] = busy
	}
	if busy[name] {
		// 初始化表达式自引用（如 x = x）：来源无法证明。
		return retOwnInfo{unknown: true}, true
	}
	busy[name] = true
	defer delete(busy, name)

	var out retOwnInfo
	found := false
	var walk func(n *parser.Node)
	walk = func(n *parser.Node) {
		if n == nil {
			return
		}
		if _, isFn := n.Value.(*parser.FuncBlock); isFn {
			return // 不跨越嵌套函数边界
		}
		if vb, ok := n.Value.(*parser.VarBlock); ok && !vb.IsGlobal && vb.Name != nil &&
			len(vb.Name) == 1 && vb.Name.First() == name {
			owning := owningType(vb.Type) || (vb.Value != nil && owningType(vb.Value.Type))
			if owning {
				found = true
				if vb.Value != nil {
					o := a.exprOwnership(vb.Value, fb, body)
					out.fresh = out.fresh || o.fresh
					out.alias |= o.alias
					out.borrow |= o.borrow
					out.unknown = out.unknown || o.unknown
					out.global = out.global || o.global
				} else if vb.IsDefine {
					// 无初始化的拥有型局部变量：零值容器/空指针，
					// 返回后调用方 free(nil) 安全。
					out.fresh = true
				}
			}
		}
		for _, ch := range n.Children {
			walk(ch)
		}
		if ib, ok := n.Value.(*parser.IfBlock); ok && ib != nil && ib.ElseBlock != nil {
			walk(ib.ElseBlock)
		}
	}
	if body.Value != nil {
		if _, isRootFn := body.Value.(*parser.FuncBlock); isRootFn {
			// body 本身是 FuncBlock 节点；walk 会在函数边界提前返回，
			// 因此显式从函数体语句开始扫描。
			for _, ch := range body.Children {
				walk(ch)
			}
		} else {
			walk(body)
		}
	} else {
		walk(body)
	}
	if !found {
		cache[name] = nil
		return retOwnInfo{}, false
	}
	// 所有权转移启发式（窄 same-slot 证明）：局部变量仅来自单一参数字段借用，
	// 且函数体将同一 param.field 清槽为 nil/0，所有返回为该局部变量或 nullish。
	// 证明 read-clear-return 同槽位后，对调用方视为 fresh。
	if out.borrow != 0 && !out.fresh && out.alias == 0 && !out.unknown {
		if isOwnershipTransferLocal(name, fb, body, out.borrow) {
			out.borrow = 0
			out.fresh = true
		}
	}
	cache[name] = &out
	return out, true
}

func isOwnershipTransferLocal(name string, fb *parser.FuncBlock, body *parser.Node, borrowMask uint64) bool {
	if fb == nil || body == nil || borrowMask == 0 || (borrowMask&(borrowMask-1)) != 0 {
		return false // 只处理单参数借用
	}
	// 保守：存在控制流时不做路径顺序证明，避免误判导致双释放。
	if bodyHasControlFlow(body) {
		return false
	}
	paramIdx := bitsTrailingIndex(borrowMask)
	if paramIdx < 0 || paramIdx >= len(fb.Args) || fb.Args[paramIdx].Name == nil {
		return false
	}
	paramName := fb.Args[paramIdx].Name.First()
	slotField := ""
	sawRead := false
	sawClear := false
	ok := true

	isSameParamFieldRead := func(e *parser.Expression) bool {
		if e == nil || e.Var == nil || e.Var.Name == nil || len(e.Var.Name) != 2 {
			return false
		}
		if e.Var.Name.First() != paramName {
			return false
		}
		if e.Call != nil || e.Left != nil || e.Right != nil || e.Separator != "" {
			return false
		}
		if e.Index[0] != nil || e.Index[1] != nil || e.Index[2] != nil {
			return false
		}
		f := e.Var.Name.Last()
		if slotField == "" {
			slotField = f
		}
		return f == slotField
	}
	isSameParamFieldLHS := func(e *parser.Expression) bool {
		if e == nil || e.Var == nil || e.Var.Name == nil || len(e.Var.Name) != 2 {
			return false
		}
		if e.Var.Name.First() != paramName {
			return false
		}
		if e.Index[0] != nil || e.Index[1] != nil || e.Index[2] != nil || e.Separator == "[]" {
			return false
		}
		f := e.Var.Name.Last()
		if slotField == "" {
			slotField = f
		}
		return f == slotField
	}

	var walkExpr func(*parser.Expression)
	walkExpr = func(e *parser.Expression) {
		if e == nil || !ok {
			return
		}
		isAssign := e.Separator == "=" || e.Separator == "[]="
		if isAssign && e.Left != nil {
			if isSameParamFieldLHS(e.Left) {
				if !isNullishConst(e.Right) {
					ok = false
					return
				}
				sawClear = true
			}
		}
		walkExpr(e.Left)
		walkExpr(e.Right)
		if e.Call != nil {
			for _, a := range e.Call.Args {
				if a != nil {
					walkExpr(a.Value)
				}
			}
		}
		for _, idx := range e.Index {
			walkExpr(idx)
		}
		for _, le := range e.ListElems {
			walkExpr(le)
		}
		for _, me := range e.MapElems {
			walkExpr(me.Key)
			walkExpr(me.Value)
		}
	}

	var walk func(*parser.Node)
	walk = func(n *parser.Node) {
		if n == nil || !ok {
			return
		}
		if _, isFn := n.Value.(*parser.FuncBlock); isFn {
			return
		}
		if vb, ok := n.Value.(*parser.VarBlock); ok && !vb.IsGlobal && vb.Name != nil {
			if len(vb.Name) == 1 && vb.Name.First() == name {
				owning := owningType(vb.Type) || (vb.Value != nil && owningType(vb.Value.Type))
				if owning {
					if vb.Value == nil {
						if !vb.IsDefine {
							ok = false
							return
						}
					} else if isNullishConst(vb.Value) {
						if sawRead {
							ok = false
							return
						}
					} else if isSameParamFieldRead(vb.Value) {
						if sawRead {
							ok = false
							return
						}
						sawRead = true
					} else {
						ok = false
						return
					}
				}
			} else if len(vb.Name) > 1 && !vb.IsDefine && vb.Name.First() == paramName {
				// 直接字段赋值：param.field = nil/0
				if slotField == "" {
					slotField = vb.Name.Last()
				}
				if len(vb.Name) == 2 && vb.Name.Last() == slotField {
					if !isNullishConst(vb.Value) {
						ok = false
						return
					}
					sawClear = true
				}
			}
		}
		if rb, ok := n.Value.(*parser.ReturnBlock); ok {
			for _, rv := range rb.Value {
				if rv == nil || isNullishConst(rv) {
					continue
				}
				if rv.Var != nil && rv.Var.Name != nil && len(rv.Var.Name) == 1 && rv.Var.Name.First() == name && rv.Call == nil && rv.Left == nil && rv.Right == nil && rv.Separator == "" && rv.Index[0] == nil && rv.Index[1] == nil && rv.Index[2] == nil {
					continue
				}
				ok = false
				return
			}
		}
		if exp, ok := n.Value.(*parser.Expression); ok {
			walkExpr(exp)
		}
		if vb, ok := n.Value.(*parser.VarBlock); ok && vb.Value != nil {
			walkExpr(vb.Value)
		}
		for _, ch := range n.Children {
			walk(ch)
		}
		if ib, ok := n.Value.(*parser.IfBlock); ok && ib != nil && ib.ElseBlock != nil {
			walk(ib.ElseBlock)
		}
	}
	if body != nil && body.Value != nil {
		if _, isRootFn := body.Value.(*parser.FuncBlock); isRootFn {
			for _, ch := range body.Children {
				walk(ch)
			}
		} else {
			walk(body)
		}
	} else {
		walk(body)
	}
	return ok && sawRead && sawClear && slotField != ""
}

func bodyHasControlFlow(body *parser.Node) bool {
	found := false
	var walk func(*parser.Node)
	walk = func(n *parser.Node) {
		if n == nil || found {
			return
		}
		switch n.Value.(type) {
		case *parser.FuncBlock:
			return
		case *parser.IfBlock, *parser.ForBlock, *parser.SwitchBlock:
			found = true
			return
		}
		for _, ch := range n.Children {
			walk(ch)
		}
		if ib, ok := n.Value.(*parser.IfBlock); ok && ib != nil && ib.ElseBlock != nil {
			walk(ib.ElseBlock)
		}
	}
	if body != nil && body.Value != nil {
		if _, isRootFn := body.Value.(*parser.FuncBlock); isRootFn {
			for _, ch := range body.Children {
				walk(ch)
			}
		} else {
			walk(body)
		}
	} else {
		walk(body)
	}
	return found
}

func bitsTrailingIndex(mask uint64) int {
	for i := 0; i < 64; i++ {
		if mask&(1<<uint(i)) != 0 {
			return i
		}
	}
	return -1
}

func isNullishConst(e *parser.Expression) bool {
	if e == nil { return false }
	if e.ConstNil { return true }
	if e.Var != nil && e.Var.Name != nil && len(e.Var.Name) == 1 {
		n := e.Var.Name.First()
		if n == "nil" || n == "null" { return true }
	}
	if e.IsConst() && e.Num == 0 && e.StringVal == "" && !e.Bool && !e.ConstNil {
		// 空字符串字面量在某些表示下与 0 歧义；字符串类型不当作 null。
		if e.Type != nil && typeSys.CheckKind(e.Type, "string") { return false }
		return true
	}
	return false
}

// hasParamFieldNullStore 检测函数体是否存在对字段/元素的置零或置 nil 存储。
// 用于所有权转移启发式：读字段 + 清槽 = 调用方获得所有权。
func hasParamFieldNullStore(body *parser.Node) bool {
	found := false
	var isNullish func(*parser.Expression) bool
	isNullish = func(e *parser.Expression) bool {
		if e == nil { return false }
		if e.ConstNil { return true }
		if e.Var != nil && e.Var.Name != nil && len(e.Var.Name) == 1 {
			n := e.Var.Name.First()
			if n == "nil" || n == "null" || n == "0" { return true }
		}
		if e.IsConst() && e.Num == 0 && e.StringVal == "" && !e.Bool && !e.ConstNil {
			if e.Type != nil && typeSys.CheckKind(e.Type, "string") { return false }
			return true
		}
		return false
	}
	var walkExpr func(*parser.Expression)
	walkExpr = func(e *parser.Expression) {
		if e == nil || found { return }
		isAssign := e.Separator == "=" || e.Separator == "[]="
		if isAssign && e.Left != nil && e.Right != nil && isNullish(e.Right) {
			li := e.Left.Index[0] != nil || e.Left.Index[1] != nil || e.Left.Index[2] != nil || e.Left.Separator == "[]"
			ln := 0
			if e.Left.Var != nil && e.Left.Var.Name != nil { ln = len(e.Left.Var.Name) }
			if li || e.Separator == "[]=" || ln > 1 { found = true; return }
		}
		walkExpr(e.Left)
		walkExpr(e.Right)
		if e.Call != nil {
			for _, a := range e.Call.Args { if a != nil { walkExpr(a.Value) } }
		}
	}
	var walk func(*parser.Node)
	walk = func(n *parser.Node) {
		if n == nil || found { return }
		if _, isFn := n.Value.(*parser.FuncBlock); isFn { return }
		if vb, ok := n.Value.(*parser.VarBlock); ok && !vb.IsDefine && !vb.IsGlobal {
			if vb.Name != nil && len(vb.Name) > 1 && vb.Value != nil && isNullish(vb.Value) { found = true; return }
		}
		if exp, ok := n.Value.(*parser.Expression); ok { walkExpr(exp) }
		if vb, ok := n.Value.(*parser.VarBlock); ok && vb.Value != nil { walkExpr(vb.Value) }
		for _, ch := range n.Children { walk(ch) }
		if ib, ok := n.Value.(*parser.IfBlock); ok && ib != nil && ib.ElseBlock != nil { walk(ib.ElseBlock) }
	}
	if body != nil && body.Value != nil {
		if _, isRootFn := body.Value.(*parser.FuncBlock); isRootFn {
			for _, ch := range body.Children { walk(ch) }
		} else { walk(body) }
	} else { walk(body) }
	return found
}

// mapMaskThroughArgs 把被调返回值的参数位掩码映射到调用方实参的参数位。
// 实参本身是 fresh 时不会产生调用方参数别名。
func (a *analyzer) mapMaskThroughArgs(mask uint64, cb *parser.CallBlock, fb *parser.FuncBlock, body *parser.Node) uint64 {
	if mask == 0 || cb == nil {
		return 0
	}
	var out uint64
	for _, idx := range maskIndices(mask) {
		if idx >= len(cb.Args) || cb.Args[idx] == nil {
			continue
		}
		o := a.exprOwnership(cb.Args[idx].Value, fb, body)
		out |= o.alias | o.borrow
		if o.unknown {
			// 实参来源未知：映射到该实参中出现的所有拥有参数。
			for _, pi := range refsTrackedParams(cb.Args[idx].Value, fb) {
				out |= 1 << uint(pi)
			}
		}
	}
	return out
}

// maskIndices 展开位掩码中的参数下标（最多 64 个）。
func maskIndices(mask uint64) []int {
	var out []int
	for i := 0; i < 64; i++ {
		if mask&(1<<uint(i)) != 0 {
			out = append(out, i)
		}
	}
	return out
}

// paramIndexByName 查找函数拥有型参数的下标。
func paramIndexByName(fb *parser.FuncBlock, name string) (int, bool) {
	if fb == nil {
		return 0, false
	}
	for i, ag := range fb.Args {
		if ag != nil && owningType(ag.Type) && ag.Name != nil && ag.Name.First() == name {
			return i, true
		}
	}
	return 0, false
}

// applyCallee 把被调摘要的效果施加到实参表达式引用的 tracked 名字上。
func (a *analyzer) applyCallee(key string, fs *FnSummary, cb *parser.CallBlock, fb *parser.FuncBlock, body *parser.Node) {
	if cb == nil || cb.Func == nil {
		return
	}
	calleeKey := callKey(cb)
	callee := a.calleeSummary(calleeKey)
	if isRawAllocatorCall(calleeKey) && !fs.HasHeapAllocs {
		fs.HasHeapAllocs = true
		a.changed = true
	}

	// 无摘要被调：实参退化 any（v1 仅记录）
	if callee == nil {
		name := callKey(cb)
		if _, pure := pureBuiltinEscapes(name); pure {
			return
		}
		fs.CallsAny = appendUnique(fs.CallsAny, name)
		if !strSliceEq(a.anyCalls[key], fs.CallsAny) {
			a.anyCalls[key] = fs.CallsAny
			a.changed = true
		}
		return
	}
	for _, ps := range callee.Params {
		idx := ps.Index
		if idx >= len(cb.Args) {
			continue
		}
		arg := cb.Args[idx]
		if arg == nil || arg.Value == nil {
			continue
		}
		if ps.Escape <= EscNone {
			continue
		}
		o := a.exprOwnership(arg.Value, fb, body)
		if o.unknown {
			// 实参来源未知：该实参中出现的拥有参数都可能被 callee 保存。
			for _, pi := range refsTrackedParams(arg.Value, fb) {
				a.bumpParam(fs, pi, ps.Escape, ps.Mode)
			}
			continue
		}
		// 只有“实参本身是参数别名/参数内部借用”才会把 callee 的逃逸
		// 传播回调用方参数；新分配的临时对象不牵连任何参数。
		// 指针字段访问 p.f 只复制指针值，不使基对象 p 逃逸；字段值逃逸
		// 由 LLR poisonedFields 防止 deep drop 误释放。
		if o.borrow != 0 && isSimpleParamFieldAccess(arg.Value, fb) {
			for _, pi := range maskIndices(o.alias) {
				a.bumpParam(fs, pi, ps.Escape, ps.Mode)
			}
		} else {
			for _, pi := range maskIndices(o.alias | o.borrow) {
				a.bumpParam(fs, pi, ps.Escape, ps.Mode)
			}
		}
	}
	// 传播 HasHeapAllocs：被调函数有堆分配 → 调用者也有
	if callee.HasHeapAllocs && !fs.HasHeapAllocs {
		fs.HasHeapAllocs = true
		a.changed = true
	}
	// 实参里若出现嵌套复杂表达式调用（右值含其它调用），递归扫描其内部调用点
	for _, ag := range cb.Args {
		if ag != nil && ag.Value != nil {
			walkExprCalls(ag.Value, func(cb2 *parser.CallBlock) { a.applyCallee(key, fs, cb2, fb, body) })
		}
	}
}

// bumpRet 提升函数返回逃逸层级。
func (a *analyzer) bumpRet(key string, e Escape) {
	if a.retEsc[key] < e {
		a.retEsc[key] = e
		a.changed = true
	}
}

// bumpParam 只提升指定参数的模式与逃逸。
func (a *analyzer) bumpParam(fs *FnSummary, idx int, e Escape, m Mode) {
	if fs == nil || idx < 0 {
		return
	}
	ps := fs.EnsureParam(idx)
	if ps.Index != idx {
		return
	}
	ch := false
	if ps.Escape < e {
		ps.Escape = e
		ch = true
	}
	nm := ps.Mode.Merge(m)
	if nm != ps.Mode {
		ps.Mode = nm
		ch = true
	}
	if ch {
		a.changed = true
	}
}

// refsTrackedParams 返回表达式中命中的拥有指针参数下标（去重、升序）。
// v1 简化：只看根名字（字段访问 p.f 取首段），不做字段级敏感。
func refsTrackedParams(e *parser.Expression, fb *parser.FuncBlock) []int {
	if e == nil || fb == nil {
		return nil
	}
	seen := map[int]bool{}
	var rec func(x *parser.Expression)
	rec = func(x *parser.Expression) {
		if x == nil {
			return
		}
		if x.Var != nil && x.Var.Name != nil {
			root := x.Var.Name.First()
			if idx, ok := paramIndexByName(fb, root); ok {
				seen[idx] = true
			}
		}
		rec(x.Left)
		rec(x.Right)
		for _, ix := range x.Index {
			if ix != nil {
				rec(ix.Left)
				rec(ix.Right)
			}
		}
		if x.Call != nil {
			for _, ag := range x.Call.Args {
				if ag != nil {
					rec(ag.Value)
				}
			}
		}
	}
	rec(e)
	if len(seen) == 0 {
		return nil
	}
	out := make([]int, 0, len(seen))
	for i := range seen {
		out = append(out, i)
	}
	sort.Ints(out)
	return out
}

// refsStoredInFreshAlloc 返回在 fresh 堆分配（new/make/struct literal）实参中
// 被引用的参数索引。这些参数值被存入新堆对象；若该对象逃逸，参数也应逃逸。
func isSimpleParamFieldAccess(e *parser.Expression, fb *parser.FuncBlock) bool {
	if e == nil || e.Var == nil || e.Var.Name == nil || len(e.Var.Name) <= 1 || fb == nil { return false }
	root := e.Var.Name.First()
	if _, ok := paramIndexByName(fb, root); !ok { return false }
	// 指针字段读取：基对象不逃逸，字段值逃逸由 poisonedFields 处理
	if e.Type != nil && e.Type.IsPointer() { return true }
	// string/list fat struct 是值拷贝，基对象不逃逸
	if e.Type != nil && (e.Type.Kind() == "string" || e.Type.Kind() == "list") { return true }
	return false
}

func refsStoredInFreshAlloc(e *parser.Expression, fb *parser.FuncBlock) []int {
	if e == nil || fb == nil {
		return nil
	}
	seen := map[int]bool{}
	var rec func(x *parser.Expression)
	rec = func(x *parser.Expression) {
		if x == nil {
			return
		}
		if x.Call != nil && x.Call.IsBuiltinNewAlloc() {
			for _, ag := range x.Call.Args {
				if ag == nil || ag.Value == nil {
					continue
				}
				for _, pi := range refsTrackedParams(ag.Value, fb) {
					seen[pi] = true
				}
			}
		}
		rec(x.Left)
		rec(x.Right)
		for _, ix := range x.Index {
			if ix != nil {
				rec(ix.Left)
				rec(ix.Right)
			}
		}
		for _, el := range x.ListElems {
			rec(el)
		}
		if x.Call != nil {
			for _, ag := range x.Call.Args {
				if ag != nil {
					rec(ag.Value)
				}
			}
			for _, ag := range x.Call.VariadicArgs {
				if ag != nil {
					rec(ag.Value)
				}
			}
		}
	}
	rec(e)
	if len(seen) == 0 {
		return nil
	}
	out := make([]int, 0, len(seen))
	for i := range seen {
		out = append(out, i)
	}
	sort.Ints(out)
	return out
}

// walkExprCalls 遍历表达式子树中的全部 CallBlock（含嵌套）。
func walkExprCalls(e *parser.Expression, fn func(*parser.CallBlock)) {
	if e == nil {
		return
	}
	if e.Call != nil {
		fn(e.Call)
		for _, ag := range e.Call.Args {
			if ag != nil {
				walkExprCalls(ag.Value, fn)
			}
		}
		for _, ag := range e.Call.VariadicArgs {
			if ag != nil {
				walkExprCalls(ag.Value, fn)
			}
		}
	}
	walkExprCalls(e.Left, fn)
	walkExprCalls(e.Right, fn)
	for _, ix := range e.Index {
		if ix != nil {
			walkExprCalls(ix.Left, fn)
			walkExprCalls(ix.Right, fn)
		}
	}
	for _, el := range e.ListElems {
		walkExprCalls(el, fn)
	}
}

// appendUnique 去重追加。
func appendUnique(xs []string, v string) []string {
	for _, x := range xs {
		if x == v {
			return xs
		}
	}
	return append(xs, v)
}

// strSliceEq 无序比较两个字符串切片内容是否一致。
func strSliceEq(a, b []string) bool {
	if len(a) != len(b) {
		return false
	}
	for i := range a {
		if a[i] != b[i] {
			return false
		}
	}
	return true
}

func isRawAllocatorCall(key string) bool {
	return strings.HasSuffix(key, "/memory.malloc") || strings.HasSuffix(key, "/memory.calloc") || strings.HasSuffix(key, "/memory.realloc") ||
		strings.HasSuffix(key, ".memory.malloc") || strings.HasSuffix(key, ".memory.calloc") || strings.HasSuffix(key, ".memory.realloc")
}

// exprAllocates 判断表达式是否产生新分配的拥有指针：
// 调用 RetOwned 函数、new/make（NewType 非空）、字符串拼接（"+" 且 string 类型）。
func exprAllocates(e *parser.Expression) bool {
	if e == nil {
		return false
	}
	if e.Call != nil {
		if e.Call.IsBuiltinNewAlloc() {
			return true
		}
		// 用摘要键解析悬空调用（跨文件/跨包调用在 gc.Analyze 时 Func 可能尚未绑定）
		// RetFresh 直接是本帧分配；RetUnknown 仅在 condTempFreeable 启发式
		// 判定安全时视为分配（覆盖 strings.toString/mk 等 raw-malloc 构造）。
		if fs := callSummary(e.Call); fs != nil && fs.RetOwned {
			if fs.RetKind == RetFresh || condTempFreeable(fs) {
				return true
			}
		}
		for _, ag := range e.Call.Args {
			if ag != nil && exprAllocates(ag.Value) {
				return true
			}
		}
		for _, ag := range e.Call.VariadicArgs {
			if ag != nil && exprAllocates(ag.Value) {
				return true
			}
		}
	}
	if e.Separator == "+" && e.Type != nil && typeSys.CheckKind(e.Type, "string") {
		return true
	}
	if e.Separator == "list_lit" || e.Separator == "map_lit" {
		return true
	}
	if e.Separator == "array_lit" && owningType(e.Type) {
		return true
	}
	if exprAllocates(e.Left) || exprAllocates(e.Right) {
		return true
	}
	for _, ix := range e.Index {
		if ix != nil && (exprAllocates(ix.Left) || exprAllocates(ix.Right)) {
			return true
		}
	}
	for _, el := range e.ListElems {
		if exprAllocates(el) {
			return true
		}
	}
	return false
}

// ParamEscapes 查询被调函数第 idx 个参数的逃逸层级。
// 无摘要的被调一律返回 EscAny（保守）。
func ParamEscapes(calleeKey string, idx int) Escape {
	fs := Table[calleeKey]
	if fs == nil {
		// 纯内建只读取实参，不保存/返回其地址。没有这条摘要时
		// `ret len(t)` 会把 t 标成 EscAny，导致帧内对象永不释放。
		if pure, ok := pureBuiltinEscapes(calleeKey); ok {
			return pure
		}
		// append(slice, elem): slice 原地变异不逃逸；elem 可能被存入堆缓冲。
		if calleeKey == "append" {
			if idx == 0 {
				return EscNone
			}
			return EscHeapObj
		}
		// copy(dst, src): 两者只读/写入已有缓冲，不逃逸。
		if calleeKey == "copy" {
			return EscNone
		}
		return EscAny
	}
	for _, p := range fs.Params {
		if p.Index == idx {
			return p.Escape
		}
	}
	return EscNone
}

// callKey 返回调用点的摘要键。编译器内建（len/cap/new 等）的 FuncBlock
// 没有名字，此时回退到调用点原名，避免把 `len` 当成空名未知函数。
// 跨文件/跨包调用的 Func 在 gc.Analyze 阶段可能尚未绑定，这里按 Table 做
// 一次保守解析：精确名 → 包路径后缀唯一匹配 → 末段名唯一匹配。
func isBuiltinCallName(name string) bool {
	switch name {
	case "len", "cap", "sizeof", "print", "println", "panic", "unsafe.cast", "new", "newRC", "make", "append", "copy", "delete":
		return true
	}
	if t := typeSys.GetSystemType(name); t != nil {
		switch t.Type() {
		case "int", "uint", "i8", "u8", "i16", "u16", "i32", "u32", "i64", "u64", "f32", "f64", "bool", "byte", "ptr":
			return true
		}
	}
	return false
}

func callKey(cb *parser.CallBlock) string {
	if cb == nil {
		return ""
	}
	if cb.Func != nil && len(cb.Func.Name) > 0 {
		return cb.Func.Name.String()
	}
	if cb.Name == nil {
		return ""
	}
	raw := cb.Name.String()
	if raw == "" {
		return ""
	}
	if isBuiltinCallName(raw) {
		return raw
	}
	if _, ok := Table[raw]; ok {
		return raw
	}
	// 包路径后缀唯一匹配（如 strings.repeatN → /.../pkg/strings.repeatN）
	found := ""
	for k := range Table {
		if !strings.HasSuffix(k, "/"+raw) && !strings.HasSuffix(k, "."+raw) {
			continue
		}
		if found != "" && found != k {
			found = ""
			break
		}
		found = k
	}
	if found != "" {
		return found
	}
	// 末段名唯一匹配（仅当全程序只有一个同名函数时）
	last := raw
	if i := strings.LastIndexAny(raw, "./"); i >= 0 {
		last = raw[i+1:]
	}
	found = ""
	for k := range Table {
		kl := k
		if i := strings.LastIndexAny(k, "./"); i >= 0 {
			kl = k[i+1:]
		}
		if kl != last {
			continue
		}
		if found != "" && found != k {
			return raw // 同名多候选：保守不解析
		}
		found = k
	}
	if found != "" {
		return found
	}
	return raw
}

// callSummary 返回调用点的函数摘要（callKey 解析后查 Table）。
func callSummary(cb *parser.CallBlock) *FnSummary {
	return Table[callKey(cb)]
}

// pureBuiltinEscapes 纯内建参数逃逸摘要：只读实参，不保存/返回地址。
// unsafe.cast 是编译器 no-op 内建（位级重解释，从不逃逸实参）：不入清单时，
// 含 cast 的函数被 LLR 整体禁用帧内释放（CallsAny 非空即早退）。
// 内建数值/bool/byte/ptr 类型转换同样纯且不逃逸；f64(x) 之类的 cast
// 之前被当成未知调用写入 CallsAny，导致整个函数 LLR 早退。
func pureBuiltinEscapes(name string) (Escape, bool) {
	switch name {
	case "len", "cap", "sizeof", "print", "println", "panic", "unsafe.cast", "new", "newRC", "make":
		return EscNone, true
	}
	if t := typeSys.GetSystemType(name); t != nil {
		switch t.Type() {
		case "int", "uint", "i8", "u8", "i16", "u16", "i32", "u32", "i64", "u64", "f32", "f64", "bool", "byte", "ptr":
			return EscNone, true
		}
	}
	return EscNone, false
}
