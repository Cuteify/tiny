package compile

import (
	"cuteify/compile/context"
	cuteExp "cuteify/compile/exp"
	"cuteify/gc"
	"cuteify/optimize"
	"cuteify/parser"
	typeSys "cuteify/type"
	"cuteify/utils"
	"fmt"
	"os"
	"reflect"
	"sort"
	"strconv"
	"strings"
)

var GoArch = "x86"

// NilCheck 控制是否在代码生成中插入 nil 指针检查（默认开启）。
var NilCheck = true

// HangAfterExit 控制 _start 在 main 返回后进入阻塞循环而非退出。
// 用于泄漏/内存检查时保持进程存活。
var HangAfterExit = false

// GCAnalysis 控制是否运行 GC/LLR 全程序分析（默认关闭）。
// Release 模式为优化器启用时，Compile 会自动打开。
var GCAnalysis bool

func init() {
	GoArch = typeSys.TargetArch()
	if os.Getenv("CUTE_ARCH") != "" {
		fmt.Println("Using target arch:", GoArch)
	}
}

// Compiler 编译器结构体，负责将AST转换为汇编代码
type debugSym struct {
	Label string
	Name  string
}

type Compiler struct {
	Ctx            *context.Context                   // 编译器上下文
	RootGenerated  bool                               // 标记是否已生成 section .text
	stringSyms     map[string]bool                    // build link 声明的全局符号（如 __string_len）
	currentFuncKey   string                           // 当前编译函数的全路径名（用于 GC block frees 查询）
	currentFuncBlock *parser.FuncBlock                 // 当前编译函数
	typeSubsts     map[string]map[string]typeSys.Type // 单态化函数的类型替换表（label → substMap）
	funcNodeMap    map[*parser.FuncBlock]*parser.Node // FuncBlock → AST Node 映射（跨包查找用）
	compiling      bool                               // 标记是否在顶层编译中（防止递归调用重置泛型注册表）
	condSeq        int                                // 条件表达式内部标签序号（&& mid / || andFail，保证唯一）
	dropFuncs      map[string]bool                    // 已生成/已排队的 GC drop 函数
	dropDefs       strings.Builder                    // 生成的 GC drop 函数 asm
	trackerStubsActive bool                           // release: tracker report/query 不可达时 stub
	emittedFuncs   map[*parser.FuncBlock]bool          // 已发射函数，避免重复/补发迟 resurrect
	debugSyms      []debugSym                         // 函数符号表（debug 栈打印用）
}

// nextCondLabel 生成条件表达式内部唯一标签（前缀 + 单调序号）
func (c *Compiler) nextCondLabel(prefix string) string {
	c.condSeq++
	return prefix + strconv.Itoa(c.condSeq)
}

// NewCompiler 创建新的编译器
func NewCompiler(_ *parser.Parser) *Compiler {
	return &Compiler{
		Ctx:        context.NewContext(),
		stringSyms: map[string]bool{},
		dropFuncs:  map[string]bool{},
		emittedFuncs: map[*parser.FuncBlock]bool{},
	}
}

// Compile 编译入口方法，将AST节点编译为汇编代码
func (c *Compiler) Compile(node *parser.Node) (code string) {
	c.initializeContext()
	// Only run top-level pre-passes (and GC analysis) at the top-level entry,
	// not in recursive calls.
	isTop := !c.compiling
	if isTop {
		if GCAnalysis || optimize.Release {
			if optimize.Release {
				gc.AnalyzeSummaries(node)
				optimize.Run(node)
				gc.Invalidate()
				gc.Analyze(node)
			} else {
				gc.Analyze(node)
			}
		}
		resetGenericRegistry()
		c.emittedFuncs = map[*parser.FuncBlock]bool{}
		c.compiling = true
		defer func() { c.compiling = false }()
	}
	c.collectLinkSyms(node)
	c.Ctx.StringSyms = c.stringSyms
	c.Ctx.LinkProviders = parser.LinkProviders
	// Pre-pass: mark methods needed by interface assignments as useful
	c.markIfaceMethods(node)
	// Pre-pass: mark build link providers as useful so they get compiled.
	// This must happen at compile-time because Check() can't re-evaluate
	// nodes that were already Checked=true when LinkProviders was empty.
	c.markLinkProviders(node)
	// Pre-pass: collect build export aliases for global declarations
	c.collectExports(node)
	// 引用计数 DCE：死函数计数归零后沿调用边传播减一（仅顶层执行）
	if isTop {
		c.runDCE(node)
		// DCE 后再跑一次内联/优化：死调用者已剔除，单调用函数可被内联
		optimize.Run(node)
		// 内联后重新 DCE 清理被内联掉的函数
		c.runDCE(node)
	}
	// GC/alloc 合成函数：在 DCE 后按可达性判断，避免纯计算程序打包内存管理。
	if isTop {
		c.markRCFuncs(node)
		c.computeTrackerStubs(node)
		if c.trackerStubsActive {
			c.applyTrackerStubs(node)
			c.runDCE(node)
			c.markRCFuncs(node)
		}
	}
	code = c.compileRoot(node, code)
	code += c.compileChildren(node, "")
	code += c.compileRootTail(node)
	if isTop && c.dropDefs.Len() > 0 {
		code += c.dropDefs.String()
	}
	return code
}

// collectLinkSyms 收集 build link 声明的全局符号名（如 __string_len），
// 供内建 len/cap 检测后改为调用 strings 包实现（未提供时保持内联）。
func (c *Compiler) collectLinkSyms(node *parser.Node) {
	if node == nil {
		return
	}
	if fb, ok := node.Value.(*parser.FuncBlock); ok {
		for _, bf := range fb.BuildFlags {
			if bf.Type == "link" && bf.Link != "" && !bf.Ignore {
				if c.stringSyms == nil {
					c.stringSyms = map[string]bool{}
				}
				c.stringSyms[bf.Link] = true
			}
		}
	}
	for _, ch := range node.Children {
		c.collectLinkSyms(ch)
	}
}

// collectExports 收集 build export 声明的导出别名（pre-pass，用于在函数前输出 global 声明）
func (c *Compiler) collectExports(node *parser.Node) {
	if node == nil {
		return
	}
	if fb, ok := node.Value.(*parser.FuncBlock); ok {
		for _, bf := range fb.BuildFlags {
			if bf.Type == "export" && bf.Export != "" && !bf.Ignore {
				if c.Ctx.Exports == nil {
					c.Ctx.Exports = make(map[string]string)
				}
				c.Ctx.Exports[bf.Export] = fb.MangledName()
			}
		}
	}
	for _, ch := range node.Children {
		c.collectExports(ch)
	}
}

// findLinkFlag 返回函数的 build link 标志（若有）。
func (c *Compiler) findLinkFlag(funcBlock *parser.FuncBlock) *parser.Build {
	for _, bf := range funcBlock.BuildFlags {
		if bf.Type == "link" && !bf.Ignore {
			return bf
		}
	}
	return nil
}

// markIfaceMethods pre-pass: mark methods needed by interface assignments as useful
// so they get compiled even though they're not directly called.
func (c *Compiler) markIfaceMethods(node *parser.Node) {
	if node == nil {
		return
	}
	if vb, ok := node.Value.(*parser.VarBlock); ok {
		if vb.Value != nil && vb.Type != nil && vb.Value.Type != nil {
			if _, isIface := vb.Type.(*typeSys.InterfaceType); isIface {
				// Mark all methods on the concrete type as useful
				for _, m := range vb.Value.Type.Methods() {
					if fb, ok := m.(*parser.FuncBlock); ok {
						fb.Useful++
					}
				}
			}
		}
	}
	for _, ch := range node.Children {
		c.markIfaceMethods(ch)
	}
}

// markLinkProviders pre-pass: mark build link providers as useful so they get compiled.
// This is necessary because Check() may evaluate len()/cap() calls (which trigger
// checkBuiltin → mark Useful) BEFORE LinkProviders is populated (dependency packages
// not yet loaded). Since Node.Check() caches Checked=true and skips re-evaluation,
// the providers are never marked useful at Check-time.
func (c *Compiler) markLinkProviders(node *parser.Node) {
	if node == nil {
		return
	}
	if fb, ok := node.Value.(*parser.FuncBlock); ok {
		for _, bf := range fb.BuildFlags {
			if bf.Type == "link" && bf.Link != "" && !bf.Ignore {
				// Only mark if actually needed by len/cap/strings calls
				if c.stringSyms != nil && c.stringSyms[bf.Link] {
					fb.Useful++
				}
			}
		}
	}
	for _, ch := range node.Children {
		c.markLinkProviders(ch)
	}
}

// markRCFuncs pre-pass: mark memory rc/alloc funcs as useful only when codegen may synthesize them.
func (c *Compiler) markRCFuncs(node *parser.Node) {
	needAlloc, needFree := false, false
	usefulNames := map[string]bool{}
	var scanUseful func(*parser.Node)
	scanUseful = func(n *parser.Node) {
		if n == nil {
			return
		}
		if fb, ok := n.Value.(*parser.FuncBlock); ok {
			if fb.Useful > 0 || fb.Name.String() == "main" {
				usefulNames[fb.Name.String()] = true
			}
		}
		for _, ch := range n.Children {
			scanUseful(ch)
		}
	}
	scanUseful(node)
	for name := range usefulNames {
		if fs := gc.Table[name]; fs != nil && fs.HasHeapAllocs {
			needAlloc = true
		}
		llr := gc.LLRResults[name]
		if llr == nil {
			continue
		}
		if len(llr.Frees) > 0 || len(llr.FieldFrees) > 0 || len(llr.RetFrees) > 0 || len(llr.BlockFreesMap) > 0 || len(llr.AssignFrees) > 0 || len(llr.AssignTempFreesMap) > 0 || len(llr.ExprTempFreesMap) > 0 || len(llr.FieldAssignFrees) > 0 || len(llr.LoopExitFrees) > 0 || len(llr.RetFreesMap) > 0 || len(llr.CondFreesMap) > 0 || len(llr.IncrFreesMap) > 0 || llr.RetScratchSlots > 0 {
			needFree = true
		}
		if needAlloc && needFree {
			break
		}
	}
	rcNames := map[string]bool{}
	if needAlloc {
		rcNames["mallocRC"] = true
		rcNames["malloc"] = true
		rcNames["realloc"] = true
	}
	if needFree {
		rcNames["rcDec"] = true
		rcNames["rcInc"] = true
		rcNames["free"] = true
		rcNames["freeSlot"] = true
	}
	// dropInc 可能被 drop 函数 codegen 直接调用，始终保留
	rcNames["dropInc"] = true
	if !needAlloc && !needFree && len(rcNames) == 0 {
		return
	}
	funcNodes := map[*parser.FuncBlock]*parser.Node{}
	collectFuncNodes(node, funcNodes)
	// 只强制保留确实会被 codegen 合成或已可达的 helper；避免把未使用的 realloc 等拉入。
	astCalled := map[string]bool{}
	for _, fn := range funcNodes {
		body := fn
		if body == nil { continue }
		for _, callee := range collectCallees(body) {
			if callee != nil && callee.Name != nil && len(callee.Name) >= 2 && callee.Name[0].IsPkgPath {
				astCalled[callee.Name.Last()] = true
			}
		}
	}
	var queue []*parser.FuncBlock
	var walk func(n *parser.Node)
	walk = func(n *parser.Node) {
		if n == nil {
			return
		}
		if fb, ok := n.Value.(*parser.FuncBlock); ok && fb.Name != nil {
			last := fb.Name.Last()
			if rcNames[last] && len(fb.Name) >= 2 && fb.Name[0].IsPkgPath {
				// realloc/rcInc/mallocRC: 仅当 AST 可达调用或已 useful 时保留
				// dropInc 由 GC drop 函数 codegen 作为 raw asm 调用，需保留
				optional := last == "realloc" || last == "rcInc" || last == "mallocRC"
				if optional && !astCalled[last] && fb.Useful <= 0 {
					// skip
				} else if fb.Useful <= 0 {
					fb.Useful = 1
					queue = append(queue, fb)
				} else {
					fb.Useful++
				}
			}
		}
		for _, ch := range n.Children {
			walk(ch)
		}
	}
	walk(node)
	for i := 0; i < len(queue); i++ {
		fb := queue[i]
		body := funcNodes[fb]
		if body == nil {
			body = fb.Node
		}
		for _, callee := range collectCallees(body) {
			if callee == nil || callee.Useful > 0 {
				continue
			}
			callee.Useful = 1
			queue = append(queue, callee)
		}
	}
}

func (c *Compiler) computeTrackerStubs(node *parser.Node) {
	c.trackerStubsActive = false
	if !optimize.Release {
		return
	}
	reportNames := map[string]bool{
		"reportLeaks": true, "reportAllocCount": true, "reportFreeCount": true,
		"reportLeakPtr": true, "reportLeakSize": true,
		"reportAllLeaks": true, "reportAllAllocCount": true, "reportAllFreeCount": true,
		"reportAllLeakPtr": true, "reportAllLeakSize": true,
		"reportDropCount": true,
		"resetLeakTracker": true, "releaseLeakTracker": true, "releaseAllLeakTracker": true,
		"untrackAll": true,
	}
	needReal := false
	funcNodes := map[*parser.FuncBlock]*parser.Node{}
	collectFuncNodes(node, funcNodes)
	for fb := range funcNodes {
		if fb == nil || fb.Name == nil || fb.Useful <= 0 { continue }
		last := fb.Name.Last()
		isMemory := false
		for _, part := range fb.Name { if part.IsPkgPath && (part.Name == "memory" || strings.HasSuffix(part.Name, "/memory")) { isMemory = true; break } }
		if !isMemory { continue }
		if reportNames[last] {
			needReal = true
			break
		}
		// isTrackedAll: internal in free/freeRC only
		if last == "isTrackedAll" {
			// check callers outside free/freeRC
			for caller, cnode := range funcNodes {
				if caller == nil || caller.Name == nil || caller.Useful <= 0 { continue }
				cl := caller.Name.Last()
				if cl == "free" || cl == "freeRC" { continue }
				for _, callee := range collectCallees(cnode) {
					if callee == fb { needReal = true; break }
				}
				if needReal { break }
			}
			if needReal { break }
		}
	}
	c.trackerStubsActive = !needReal
}

func (c *Compiler) applyTrackerStubs(node *parser.Node) {
	stubCall := func(n *parser.Node) bool {
		cb, ok := n.Value.(*parser.CallBlock)
		return ok && cb.Func != nil && c.isTrackerStubFunc(cb.Func)
	}
	var walkExpr func(*parser.Expression)
	walkExpr = func(e *parser.Expression) {
		if e == nil { return }
		if e.Call != nil && e.Call.Func != nil && c.isTrackerStubFunc(e.Call.Func) {
			// replace with zero/false
			retType := e.Type
			e.Call = nil
			e.Var = nil
			e.Left = nil
			e.Right = nil
			e.Index = [3]*parser.Expression{}
			e.ListElems = nil
			e.MapElems = nil
			e.Separator = ""
			e.StringVal = ""
			e.Num = 0
			e.Bool = false
			e.Type = retType
			e.SetChecked(true)
			return
		}
		if e.Call != nil {
			for _, a := range e.Call.Args { if a != nil { walkExpr(a.Value) } }
		}
		walkExpr(e.Left); walkExpr(e.Right)
		for i := range e.Index { walkExpr(e.Index[i]) }
		for _, le := range e.ListElems { walkExpr(le) }
		for _, me := range e.MapElems { walkExpr(me.Key); walkExpr(me.Value) }
		if e.Var != nil && e.Var.Value != nil { walkExpr(e.Var.Value) }
	}
	var walk func(*parser.Node)
	walk = func(n *parser.Node) {
		if n == nil { return }
		if fb, ok := n.Value.(*parser.FuncBlock); ok && c.isTrackerStubFunc(fb) {
			if fnNode := fb.Node; fnNode != nil {
				if len(fb.Return) == 0 {
					fnNode.Children = []*parser.Node{{Value: &parser.ReturnBlock{}}}
				} else {
					retType := fb.Return[0]
					zero := &parser.Expression{Num: 0, Type: retType}
					zero.SetChecked(true)
					fnNode.Children = []*parser.Node{{Value: &parser.ReturnBlock{Value: []*parser.Expression{zero}}}}
				}
			}
		}
		switch v := n.Value.(type) {
		case *parser.VarBlock:
			if v.Value != nil { walkExpr(v.Value) }
		case *parser.ReturnBlock:
			for _, e := range v.Value { walkExpr(e) }
		case *parser.Expression:
			walkExpr(v)
		case *parser.CallBlock:
			for _, a := range v.Args { if a != nil { walkExpr(a.Value) } }
		case *parser.IfBlock:
			walkExpr(v.Condition)
		case *parser.ForBlock:
			if v.Init != nil { walkExpr(v.Init) }
			walkExpr(v.Condition); walkExpr(v.Increment); walkExpr(v.Range)
		case *parser.SwitchBlock:
			walkExpr(v.Target)
		case *parser.CaseBlock:
			for _, e := range v.Values { walkExpr(e) }
		}
		if len(n.Children) > 0 {
			filtered := n.Children[:0]
			for _, ch := range n.Children {
				if ch != nil && !stubCall(ch) {
					filtered = append(filtered, ch)
				}
			}
			n.Children = filtered
		}
		for _, ch := range n.Children { walk(ch) }
		if ib, ok := n.Value.(*parser.IfBlock); ok && ib.ElseBlock != nil { walk(ib.ElseBlock) }
	}
	walk(node)
}

func (c *Compiler) isTrackerStubFunc(fb *parser.FuncBlock) bool {
	if !c.trackerStubsActive || fb == nil || fb.Name == nil {
		return false
	}
	last := fb.Name.Last()
	stubs := map[string]bool{
		"initLeakTracker": true, "initAllLeakTracker": true,
		"leakLoad": true, "leakStore": true, "leakSizeLoad": true, "leakSizeStore": true,
		"trackAlloc": true, "trackFree": true, "trackAllocAll": true, "trackFreeAll": true,
		"isTrackedAll": true, "dropInc": true,
	}
	if !stubs[last] {
		return false
	}
	for _, part := range fb.Name {
		if part.IsPkgPath && (part.Name == "memory" || strings.HasSuffix(part.Name, "/memory")) { return true }
	}
	return false
}

func (c *Compiler) emitTrackerStub(fb *parser.FuncBlock) string {
	name := fb.MangledName()
	alias := ""
	if linkFlag := c.findLinkFlag(fb); linkFlag != nil {
		alias = linkFlag.Link
	}
	code := utils.Format("section .text." + name + " progbits alloc exec nowrite align=16")
	code += utils.Format("global " + name)
	if alias != "" {
		code += utils.Format("global " + alias)
	}
	code += utils.Format("; ==============================")
	code += utils.Format("; Function: " + name)
	if alias != "" {
		code += utils.Format("; Link alias: " + alias)
		code += utils.Format(alias + ":")
	}
	code += utils.Format(name + ":")
	// return 0/false for value-returning stubs, else plain ret
	if len(fb.Return) > 0 {
		if c.Ctx.Arch != nil && c.Ctx.Arch.PointerSize() == 8 {
			code += utils.Format("xor rax, rax")
			code += utils.Format("xor rdx, rdx")
		} else {
			code += utils.Format("xor eax, eax")
			code += utils.Format("xor edx, edx")
		}
	}
	code += utils.Format("ret")
	return code
}

func (c *Compiler) initializeContext() {
	if c.Ctx == nil {
		c.Ctx = context.NewContext()
	}
	c.Ctx.NilCheck = NilCheck
	if c.Ctx.Arch == nil {
		c.Ctx.Arch = NewArch(GoArch, c.Ctx)
	}
	// Set monomorphize callback so expression compiler can trigger specialization
	c.Ctx.MonomorphizeCall = func(call *parser.CallBlock) string {
		if IsGenericFunction(call.Func) {
			return c.MonomorphizeIfNeeded(call)
		}
		return ""
	}
	if c.funcNodeMap == nil {
		c.funcNodeMap = make(map[*parser.FuncBlock]*parser.Node)
	}
}

func (c *Compiler) compileRoot(node *parser.Node, code string) string {
	// 只在最外层生成一次 section .text
	if c.RootGenerated {
		return ""
	}
	// 只在根节点（没有Father）生成
	if node.Father != nil {
		return ""
	}
	c.RootGenerated = true
	var globals string
	if c.Ctx.Exports != nil {
		for exportName := range c.Ctx.Exports {
			globals += "global " + exportName + "\n"
		}
		globals += "\n"
	}
	return globals + c.generateGlobalSection(node) + "section .text progbits alloc exec nowrite align=16\nglobal _start\n\n"
}

// generateGlobalSection 输出全局变量的 .bss/.data 声明
func (c *Compiler) globalReferenced(root *parser.Node, target *parser.VarBlock) bool {
	found := false
	var walk func(*parser.Node)
	walk = func(n *parser.Node) {
		if n == nil || found { return }
		if v, ok := n.Value.(*parser.VarBlock); ok {
			if v == target { return } // define itself
			if dv, ok2 := v.Define.Value.(*parser.VarBlock); ok2 && dv == target { found = true; return }
			if v.Value != nil { walkExprForGlobalRef(v.Value, target, &found) }
		}
		if e, ok := n.Value.(*parser.Expression); ok { walkExprForGlobalRef(e, target, &found) }
		if c2, ok := n.Value.(*parser.CallBlock); ok { for _, a := range c2.Args { if a != nil { walkExprForGlobalRef(a.Value, target, &found) } } }
		if r, ok := n.Value.(*parser.ReturnBlock); ok { for _, e := range r.Value { walkExprForGlobalRef(e, target, &found) } }
		if ib, ok := n.Value.(*parser.IfBlock); ok { walkExprForGlobalRef(ib.Condition, target, &found) }
		if fb, ok := n.Value.(*parser.ForBlock); ok { if fb.Init!=nil { walkExprForGlobalRef(fb.Init,target,&found) }; walkExprForGlobalRef(fb.Condition,target,&found); walkExprForGlobalRef(fb.Increment,target,&found); walkExprForGlobalRef(fb.Range,target,&found) }
		for _, ch := range n.Children { if found { return }; walk(ch) }
		if ib, ok := n.Value.(*parser.IfBlock); ok && ib.ElseBlock != nil { walk(ib.ElseBlock) }
	}
	walk(root)
	return found
}

func walkExprForGlobalRef(e *parser.Expression, target *parser.VarBlock, found *bool) {
	if e == nil || *found { return }
	if e.Var != nil {
		if dv, ok := e.Var.Define.Value.(*parser.VarBlock); ok && dv == target { *found = true; return }
		if e.Var.Value != nil { walkExprForGlobalRef(e.Var.Value, target, found) }
	}
	if e.Call != nil { for _, a := range e.Call.Args { if a != nil { walkExprForGlobalRef(a.Value, target, found) } } }
	walkExprForGlobalRef(e.Left, target, found); walkExprForGlobalRef(e.Right, target, found)
	for _, ix := range e.Index { walkExprForGlobalRef(ix, target, found) }
	for _, le := range e.ListElems { walkExprForGlobalRef(le, target, found) }
	for _, me := range e.MapElems { walkExprForGlobalRef(me.Key, target, found); walkExprForGlobalRef(me.Value, target, found) }
}

func (c *Compiler) generateGlobalSection(node *parser.Node) string {
	var bssCode, dataCode string
	for _, ch := range node.Children {
		if ch.BuildIgnored {
			continue
		}
		vb, ok := ch.Value.(*parser.VarBlock)
		if !ok || !vb.IsGlobal || !vb.IsDefine {
			continue
		}
		// 未使用的只读标量全局可省略（已被优化器内联）
		if vb.Value != nil && vb.Value.IsConst() && !c.globalReferenced(node, vb) {
			continue
		}
		name := "__global_" + utils.ToNASMName(vb.Name.String())
		size := vb.Type.Size()
		if os.Getenv("CUTE_DEBUG_GLOB") != "" {
			valDesc := "<nil>"
			if vb.Value != nil {
				valDesc = fmt.Sprintf("Num=%v IsConstExp=%v", vb.Value.Num, vb.Value.IsConst())
			}
			fmt.Fprintf(os.Stderr, "[GLOB] %s size=%d IsConst=%v IsDefine=%v IsGlobal=%v Value=%s\n",
				vb.Name.String(), size, vb.IsConst, vb.IsDefine, vb.IsGlobal, valDesc)
		}
		// 字符串（ptr+len+cap=24 字节）延后到 generateDataSection 生成（需字符串字面量）
		if typeSys.CheckKind(vb.Type, "string") {
			c.Ctx.GlobalStrings = append(c.Ctx.GlobalStrings, vb)
			continue
		}
		// 聚合类型（list/struct）：按 Size 预留 .bss 槽（未初始化），
		// 运行期由赋值语句填充三槽/字段
		if size != 4 && size != 8 {
			bssCode += "    " + name + " resb " + strconv.Itoa(size) + "\n"
			continue
		}
		// 可折叠字面量初始化值放入 .data（const 或带字面量初值的全局都应从初值开始），
		// 其余放 .bss；注意不能只看 vb.IsConst：包内 const 的 VarBlock 标志可能缺失，
		// 而有确实可折叠初值的非 const 全局放进 .bss(零值) 同样是错的
		if vb.Value != nil && vb.Value.IsConst() {
			val := int64(vb.Value.Num)
			if size == 8 {
				dataCode += "    " + name + " dq " + strconv.FormatInt(val, 10) + "\n"
			} else {
				dataCode += "    " + name + " dd " + strconv.FormatInt(val, 10) + "\n"
			}
		} else {
			if size == 8 {
				bssCode += "    " + name + " resq 1\n"
			} else {
				bssCode += "    " + name + " resd 1\n"
			}
		}
	}
	code := ""
	if bssCode != "" {
		code += "section .bss\n" + bssCode
	}
	if dataCode != "" {
		code += "section .data\n" + dataCode
	}
	return code
}

func (c *Compiler) compileChildren(node *parser.Node, code string) string {
	for i := 0; i < len(node.Children); i++ {
		n := node.Children[i]
		if n.Ignore || n.BuildIgnored {
			continue
		}
		c.Ctx.Now = n
		if i > 0 && i%100 == 0 {
			fmt.Fprintf(os.Stderr, "[compileChildren] i=%d/%d\n", i, len(node.Children))
		}
		code += c.compileChild(n)
	}
	// Emit functions resurrected after they were already skipped (e.g. by
	// monomorphization-created specializations calling resurrectFromSpecialization).
	for {
		funcNodes := map[*parser.FuncBlock]*parser.Node{}
		collectFuncNodes(node, funcNodes)
		var pending []struct { fb *parser.FuncBlock; n *parser.Node; name string }
		for fb, fn := range funcNodes {
			if fb == nil || fn == nil || c.emittedFuncs[fb] {
				continue
			}
			if fb.Useful <= 0 || len(fb.TypeParams) > 0 {
				continue
			}
			name := ""
			if fb.Name != nil { name = fb.Name.String() }
			if name == "main" { continue }
			pending = append(pending, struct { fb *parser.FuncBlock; n *parser.Node; name string }{fb: fb, n: fn, name: name})
		}
		sort.Slice(pending, func(i, j int) bool { return pending[i].name < pending[j].name })
		progress := false
		for _, p := range pending {
			if c.emittedFuncs[p.fb] { continue }
			c.Ctx.Now = p.n
			emitted := c.compileChild(p.n)
			if emitted != "" {
				code += emitted
				progress = true
			} else {
				// Avoid re-scanning functions that will never emit (build-ignored etc.)
				c.emittedFuncs[p.fb] = true
			}
		}
		if !progress {
			break
		}
	}
	return code
}

func (c *Compiler) compileChild(n *parser.Node) string {
	switch v := n.Value.(type) {
	case *parser.FuncBlock:
		for _, buildFlag := range v.BuildFlags {
			if buildFlag.Ignore {
				return ""
			}
		}
		// 泛型原体只作为单态化模板存在，不应直接发射：参数/局部变量仍是
		// TypeParam.Size()==-1，会生成没有宽度前缀的非法内存操作数。
		// 真正被调用的泛型会由 MonomorphizeIfNeeded 生成 TypeParams=nil 的特化节点。
		if len(v.TypeParams) > 0 {
			return ""
		}
		if v.Useful <= 0 && v.Name.String() != "main" {
			return ""
		}
		if c.isTrackerStubFunc(v) {
			if c.emittedFuncs != nil { c.emittedFuncs[v] = true }
			return c.emitTrackerStub(v)
		}
		if c.emittedFuncs != nil { c.emittedFuncs[v] = true }
		return c.compileFuncBlock(n)
	case *parser.IfBlock:
		return c.compileIfBlock(n)
	case *parser.ReturnBlock:
		return c.compileReturnBlock(n)
	case *parser.VarBlock:
		return c.compileVarBlock(n)
	case *parser.CallBlock:
		return c.compileCallBlock(n)
	case *parser.Expression:
		return c.compileExprBlock(n)
	case *parser.ForBlock:
		if n.Value.(*parser.ForBlock).Range != nil {
			return c.compileForRangeBlock(n)
		}
		return c.compileForBlock(n)
	case *parser.BreakBlock:
		return c.compileBreakBlock(n)
	case *parser.ContinueBlock:
		return c.compileContinueBlock(n)
	case *parser.FallthroughBlock:
		// fallthrough 本身不生成代码；是否跳到下一个 case 由
		// compileSwitchBlock 根据 case 末尾节点决定。
		return ""
	case *parser.ElseBlock:
		// 独立作用域块：零槽 → 顺序编译 → 块尾释放（同 then/else 块形态）
		code := c.emitGCZeroSlots(n, c.blockFreesOf(n))
		code += c.Compile(n)
		code += c.emitBlockFrees(n)
		return code
	case *parser.SwitchBlock:
		return c.compileSwitchBlock(n)
	case *parser.CaseBlock:
		// CaseBlock 本身不生成代码，body 语句由 compileSwitchBlock 编译
		return ""
	case *parser.DeferBlock:
		return c.compileDeferBlock(n)
	case *parser.TypeBlock:
		return c.compileTypeBlock(n)
	case *parser.Build:
		return c.CompileBuild(n)
	default:
		return ""
	}
}

func (c *Compiler) compileFuncBlock(n *parser.Node) string {
	funcBlock := n.Value.(*parser.FuncBlock)
	if len(funcBlock.TypeParams) > 0 {
		return ""
	}
	if funcBlock.Useful <= 0 && funcBlock.Name.String() != "main" {
		return ""
	}
	// Record FuncBlock → Node mapping for cross-package monomorphization lookup
	if c.funcNodeMap != nil {
		c.funcNodeMap[funcBlock] = n
	}
	// 变量栈设置和栈大小计算现在由 arch.Pro/Epilogue 处理
	return c.funcHandle(funcBlock, n)
}

func (c *Compiler) compileIfBlock(n *parser.Node) string {
	ifBlock := n.Value.(*parser.IfBlock)
	c.Ctx.IfCount++
	label := fmt.Sprintf("if_%d", c.Ctx.IfCount)

	var code string
	var endLabel string
	if ifBlock.Else {
		endLabel = "else_" + label
	} else {
		endLabel = "end_" + label
	}

	// 进入分支前清零 then/else 块将释放的局部槽：条件为假或零次执行时，
	// 块尾 freeSlot 不能看到未初始化的栈槽。
	code += c.emitGCZeroSlots(n, c.blockFreesOf(n))
	if ifBlock.ElseBlock != nil {
		code += c.emitGCZeroSlots(ifBlock.ElseBlock, c.blockFreesOf(ifBlock.ElseBlock))
	}

	// 编译条件表达式，生成比较和跳转指令
	// P21-||:第三参 = if 体标签(label,真目标)——|| 链任一叶子为真即跳体;
	// 旧实现只有假目标(jumpLabel),|| 被错误发成 && 形态(每叶 jz/jne-else 且末项蒸发)
	condPlan := c.prepareScratchFrees(gc.CondFreesForNode(c.currentFuncKey, n), "cond free")
	if condPlan.code != "" {
		// 条件表达式里的拥有型临时对象在两条路径上各自释放：
		// false → 清理后跳 else/end；true → 清理后进 if 体。
		falseLabel := c.nextCondLabel("cond_false_")
		trueLabel := c.nextCondLabel("cond_true_")
		code += c.compileCondition(ifBlock.Condition, falseLabel, trueLabel)
		c.releaseScratchFrees(condPlan)
		// 比较/单表达式条件真路径是直落，需跳过紧随其后的 false 清理块；
		// || 链的真跳转直接落到 trueLabel，不受影响。
		code += utils.Format("jmp " + trueLabel)
		code += utils.Format(falseLabel + ":")
		code += condPlan.code
		if ifBlock.Else {
			code += utils.Format("jmp else_" + label)
		} else {
			code += utils.Format("jmp end_" + label)
		}
		code += utils.Format(trueLabel + ":")
		code += condPlan.code
	} else {
		code += c.compileCondition(ifBlock.Condition, endLabel, label)
	}

	code += utils.Format(label+":") + c.Compile(n)
	// if 体块级释放
	code += c.emitBlockFrees(n)

	if ifBlock.Else {
		code += utils.Format("jmp end_" + label)
		code += c.compileElseBlock(ifBlock, label)
	}
	code += utils.Format("end_" + label + ":")
	return code
}

// compileCondition 编译条件表达式，生成比较和跳转指令
// jumpLabel = 假目标(if 的 else/end);trueLabel = 真目标(if 体 == label)
func (c *Compiler) compileCondition(cond *parser.Expression, jumpLabel string, trueLabel string) string {
	if cond == nil {
		return ""
	}

	var code string

	// 根据架构选择寄存器名
	scratchReg1 := "EAX"
	if c.Ctx.Is64Bit {
		scratchReg1 = "RAX"
	}

	// 处理比较运算
	switch cond.Separator {
	case "==", "!=", "<", ">", "<=", ">=":

		// 32 位模式下 64 位类型比较需要专用双寄存器路径
		if !c.Ctx.Is64Bit && cond.Left != nil && c.Ctx.Arch.Is64Type(cond.Left.Type) {
			return c.Ctx.Arch.Compare64(cond, jumpLabel)
		}

		// P21-||:比较主体抽出 emitCompareOps,跳转向保持旧假向语义
		opFalse, _ := c.compareJumpOps(cond)
		return c.emitCompareOps(cond) + utils.Format(opFalse+" "+jumpLabel)
	case "||":
		// P21-|| 修复:或链真目标短路——任一叶子为真即跳 if 体。
		// 旧实现把 || 发成 && 形态(每叶 jz/jne-else,叶间语义为 AND 且末项蒸发):
		// test/mp_map S6.2 *pk==50||60||70 曾被发成仅 50/60 两 cmp 的 AND 链
		return c.compileOrChain(cond, trueLabel, jumpLabel, true)
	case "&&":
		// 处理逻辑与:任一假 → 假目标短路。
		// 左侧"真"只代表还需评估右侧，不能直接外传 trueLabel:
		// (a||b)&&c 中 a 为真若直接跳 if 体，就跳过了 c。
		// 故左侧的 || 真目标一律落在局部 mid 标签上，mid 之后再编右侧。
		if cond.Left != nil {
			mid := c.nextCondLabel("and_mid_")
			code += c.compileCondition(cond.Left, jumpLabel, mid)
			code += utils.Format(mid + ":")
		}
		if cond.Right != nil {
			code += c.compileCondition(cond.Right, jumpLabel, trueLabel)
		}
	default:
		// 单个表达式，编译到 scratchReg1 并测试是否为 0
		code += c.Ctx.Arch.Exp(cond, scratchReg1, "condition")
		code += utils.Format("test " + scratchReg1 + ", " + scratchReg1)
		code += utils.Format("jz " + jumpLabel) // 为 0 则跳转
	}

	return code
}

// compareJumpOps 计算比较节点双向跳转助记:opFalse(假向,旧 && 语义同)/opTrue(真向,|| 链用)
func (c *Compiler) compareJumpOps(cond *parser.Expression) (opFalse string, opTrue string) {
	// 判断是否为无符号类型比较
	isUnsigned := false
	if cond.Left != nil && cond.Left.Type != nil {
		isUnsigned = typeSys.CheckKind(cond.Left.Type, "uint")
	} else if cond.Right != nil && cond.Right.Type != nil {
		isUnsigned = typeSys.CheckKind(cond.Right.Type, "uint")
	}
	switch cond.Separator {
	case "==":
		return "jne", "je" // 相等则不跳 / 相等则跳
	case "!=":
		return "je", "jne" // 不等则不跳 / 不等则跳
	case "<":
		if isUnsigned {
			return "jnb", "jb" // 无符号:不低于则跳 / 低于则跳
		}
		return "jge", "jl" // 小于则不跳 / 小于则跳
	case ">":
		if isUnsigned {
			return "jbe", "ja" // 无符号:不高于则跳 / 高于则跳
		}
		return "jle", "jg" // 大于则不跳 / 大于则跳
	case "<=":
		if isUnsigned {
			return "jnbe", "jbe" // 无符号:高于则跳(条件为假) / 不高于则跳
		}
		return "jg", "jle" // 小于等于则不跳 / 小于等于则跳
	case ">=":
		if isUnsigned {
			return "jb", "jae" // 无符号:低于则跳(条件为假) / 不低于则跳
		}
		return "jl", "jge" // 大于等于则不跳 / 大于等于则跳
	}
	return "jne", "je"
}

// emitCompareOps 装载比较节点左右操作数并发射 cmp(不发跳转)。
// 序列与旧 compare-case 逐行一致:左装载→callee-save 保护→右装载→保护恢复→cmp
func (c *Compiler) emitCompareOps(cond *parser.Expression) string {
	scratchReg1 := "EAX"
	scratchReg2 := "ECX"
	if c.Ctx.Is64Bit {
		scratchReg1 = "RAX"
		scratchReg2 = "RCX"
	}
	var code string

	// 右侧为小整数常量：避免保存/恢复左值与右值寄存器物化
	if cond.Right != nil && cond.Right.IsConst() && cond.Right.Type != nil && cond.Right.Type.Kind() != "float" && cond.Right.Type.Kind() != "string" {
		imm := int64(cond.Right.Num)
		if imm >= -2147483648 && imm <= 2147483647 {
			if cond.Left != nil {
				code += c.Ctx.Arch.Exp(cond.Left, scratchReg1, "left operand")
			}
			code += utils.Format("cmp " + scratchReg1 + ", " + strconv.FormatInt(imm, 10))
			return code
		}
	}

	// 编译左右操作数到寄存器
	leftSavedReg := ""
	if cond.Left != nil {
		code += c.Ctx.Arch.Exp(cond.Left, scratchReg1, "left operand")
		// 用空闲 callee-save 寄存器保存左操作数（跨右子函数调用保持）。
		// 不能压栈：被调函数参数槽 [rbp+16]（=调用指令时的 rsp）落在调用者
		// 栈顶，会覆盖压栈保存的左操作数（如 load8(a) != load8(b) 这类左右都
		// 是函数调用时，右调用会覆盖左操作数的栈保存）。
		leftSavedReg = c.Ctx.Reg.AllocCalleeSaveBind(cond.Left, c.Ctx.Arch.CalleeSaveRegs(), c.Ctx.Arch.CalleeSaveReg())
		if leftSavedReg != "" {
			code += utils.Format("mov " + leftSavedReg + ", " + scratchReg1 + "; 保存左操作数到callee-save")
		} else {
			code += utils.Format("push " + scratchReg1 + "; 保护左操作数\n")
		}
	}
	if cond.Right != nil {
		code += c.Ctx.Arch.Exp(cond.Right, scratchReg2, "right operand")
	}
	if cond.Left != nil {
		if leftSavedReg != "" {
			code += utils.Format("cmp " + leftSavedReg + ", " + scratchReg2)
			c.Ctx.Reg.Free(cond.Left)
			return code
		}
		code += utils.Format("pop " + scratchReg1 + "; 恢复左操作数\n")
	}

	// 生成比较指令
	code += utils.Format("cmp " + scratchReg1 + ", " + scratchReg2)
	return code
}

// compileOrChain 摊平 || 链(左结合,任一侧是 || 均下钻):
// 每叶为真即跳 trueLabel(if 体);非末叶假直接落下一叶;末叶假补跳 falseLabel(else/end)
func (c *Compiler) compileOrChain(node *parser.Expression, trueLabel string, falseLabel string, isLast bool) string {
	if node == nil {
		return ""
	}
	var code string
	if node.Left != nil && node.Left.Separator == "||" {
		code += c.compileOrChain(node.Left, trueLabel, falseLabel, false)
	} else if node.Left != nil {
		code += c.compileOrLeaf(node.Left, trueLabel, falseLabel, false)
	}
	if node.Right != nil && node.Right.Separator == "||" {
		code += c.compileOrChain(node.Right, trueLabel, falseLabel, isLast)
	} else if node.Right != nil {
		code += c.compileOrLeaf(node.Right, trueLabel, falseLabel, isLast)
	}
	return code
}

// compileOrLeaf 发射 || 链单个叶子:比较叶复用 emitCompareOps 真向跳;
// 算式叶 Exp+test;&& 子叶经 compileCondition 递归(全真→跳 trueLabel)
func (c *Compiler) compileOrLeaf(term *parser.Expression, trueLabel string, falseLabel string, isLast bool) string {
	if term == nil {
		return ""
	}
	var code string
	switch term.Separator {
	case "==", "!=", "<", ">", "<=", ">=":
		// 比较叶:operand 序列 + 真向跳;末叶补假向跳(否则假将直接落进 if 体)
		if !c.Ctx.Is64Bit && term.Left != nil && c.Ctx.Arch.Is64Type(term.Left.Type) {
			// 32 位下 64 位类型:沿用假向路径(无 || 短路),不扩基线
			return c.Ctx.Arch.Compare64(term, falseLabel)
		}
		_, opTrue := c.compareJumpOps(term)
		code += c.emitCompareOps(term)
		code += utils.Format(opTrue + " " + trueLabel)
		if isLast {
			opFalse, _ := c.compareJumpOps(term)
			code += utils.Format(opFalse + " " + falseLabel)
		}
	case "&&":
		// && 子叶:&& 完整成立 = 该 || 项真 → 跳 trueLabel;
		// && 内部假 → 跳局部失败标(andFail)后自然落下接下一叶/(末叶)假跳
		andFail := c.nextCondLabel("or_and_")
		code += c.compileCondition(term, andFail, trueLabel)
		code += utils.Format("jmp " + trueLabel)
		code += utils.Format(andFail + ":")
		if isLast {
			// 到达 andFail 即 && 整体为假；必须无条件跳假目标。
			// 不能依赖标志位:比较叶的假向跳转(ZF=0)与算式叶的 jz(ZF=1)标志相反
			code += utils.Format("jmp " + falseLabel)
		}
	default:
		// 算式叶(变量/调用/一元):装载→test;真跳 trueLabel,末叶假跳 falseLabel
		scratchReg1 := "EAX"
		if c.Ctx.Is64Bit {
			scratchReg1 = "RAX"
		}
		code += c.Ctx.Arch.Exp(term, scratchReg1, "||-chain leaf")
		code += utils.Format("test " + scratchReg1 + ", " + scratchReg1)
		code += utils.Format("jnz " + trueLabel)
		if isLast {
			code += utils.Format("jz " + falseLabel)
		}
	}
	return code
}

func (c *Compiler) compileElseBlock(ifBlock *parser.IfBlock, label string) string {
	var code string
	code += utils.Format("else_" + label + ":")
	if ifBlock.ElseBlock != nil {
		if e, ok := ifBlock.ElseBlock.Value.(*parser.ElseBlock); ok && e.IfCondition != nil {
			code += c.Ctx.Arch.Exp(e.IfCondition, "end_"+label, "")
		}
		code += c.Compile(ifBlock.ElseBlock)
		// else 块级释放：与 then 分支对称，释放 else 体内声明的堆对象。
		code += c.emitBlockFrees(ifBlock.ElseBlock)
	}
	return code
}

func (c *Compiler) compileSwitchBlock(n *parser.Node) string {
	switchBlock := n.Value.(*parser.SwitchBlock)
	c.Ctx.SwitchCount++
	switchBlock.Offset = c.Ctx.SwitchCount
	label := fmt.Sprintf("switch_%d", switchBlock.Offset)
	endLabel := "switch_end_" + label

	// 根据架构选择寄存器名
	scratchReg1 := "EAX"
	scratchReg2 := "ECX"
	if c.Ctx.Is64Bit {
		scratchReg1 = "RAX"
		scratchReg2 = "RCX"
	}

	var code string

	// 字符串目标：switch 逐 case 比对字符串内容（等价于 a == "literal"——
	// 原生 cmp/je 只比对视图指针，运行时缓冲区视图永远不命中内联常量）。
	if switchBlock.Target != nil && typeSys.CheckKind(switchBlock.Target.Type, "string") {
		return c.compileStringSwitchBlock(n, switchBlock, label, endLabel, scratchReg1, scratchReg2)
	}

	// 编译 switch 目标表达式到寄存器
	if switchBlock.Target != nil {
		code += c.Ctx.Arch.Exp(switchBlock.Target, scratchReg1, "switch target")
	}

	// CaseBlock 节点在 n.Children 中，顺序即源码顺序。
	// 标签按源码顺序编号，default 不再特殊移到最后。
	caseNodes := make([]*parser.Node, 0, len(switchBlock.Cases))
	for _, child := range n.Children {
		if _, ok := child.Value.(*parser.CaseBlock); ok {
			caseNodes = append(caseNodes, child)
		}
	}

	// 先为每个 case 生成比较跳转
	defaultLabel := ""
	for i, child := range caseNodes {
		sc := child.Value.(*parser.CaseBlock)
		caseLabel := fmt.Sprintf("case_%s_%d", label, i)
		if sc.IsDefault {
			defaultLabel = caseLabel
			continue
		}
		for _, val := range sc.Values {
			// 编译 case 值到寄存器
			code += c.Ctx.Arch.Exp(val, scratchReg2, "case value")
			if switchBlock.Target == nil {
				// 无目标 switch：每个 case 值按布尔条件独立判断
				code += utils.Format("test " + scratchReg2 + ", " + scratchReg2)
				code += utils.Format("jnz " + caseLabel)
				continue
			}
			// 保存左操作数（如果有 callee-save 可用）
			leftSavedReg := c.Ctx.Reg.AllocCalleeSaveBind(val, c.Ctx.Arch.CalleeSaveRegs(), c.Ctx.Arch.CalleeSaveReg())
			if leftSavedReg != "" {
				code += utils.Format("mov " + leftSavedReg + ", " + scratchReg1 + "; 保存switch目标到callee-save")
			}
			code += utils.Format("cmp " + scratchReg1 + ", " + scratchReg2)
			if leftSavedReg != "" {
				code += utils.Format("mov " + scratchReg1 + ", " + leftSavedReg + "; 恢复switch目标")
				c.Ctx.Reg.Free(val)
			}
			code += utils.Format("je " + caseLabel)
		}
	}

	// 没有匹配的 case，跳转到 default 或 end
	if defaultLabel != "" {
		code += utils.Format("jmp " + defaultLabel)
	} else {
		code += utils.Format("jmp " + endLabel)
	}

	// 按源码顺序编译每个 case 的 body
	code += c.compileSwitchBodies(caseNodes, label, endLabel)
	code += utils.Format(endLabel + ":")
	return code
}

// compileStringSwitchBlock 字符串目标 switch：与 if a == "literal" 等价。
// 目标只求值一次（放在栈 spill 的三个槽里）；每个 case 值通过
// std:strings.eq 比较——逐内容比较，不依赖字符串内联常量的指针一致性。
func (c *Compiler) compileStringSwitchBlock(n *parser.Node, switchBlock *parser.SwitchBlock, label, endLabel, scratchReg1, scratchReg2 string) string {
	// 收集 case 节点（源码顺序；case_n_i 标签编号一致）
	caseNodes := make([]*parser.Node, 0, len(switchBlock.Cases))
	for _, child := range n.Children {
		if _, ok := child.Value.(*parser.CaseBlock); ok {
			caseNodes = append(caseNodes, child)
		}
	}
	eqFB := parser.LookupIntrinsicFunc("std:strings", "eq")
	if eqFB == nil {
		// 未能解析 std:strings.eq：退回到不安全的指针 cmp（仍优于编译期 panic）。
		// 现有 corpus 都依赖 std:strings，这一步实际上不可达。
		return c.compileSwitchBlockScalar(n, switchBlock, label, endLabel, scratchReg1, scratchReg2)
	}
	eqName := eqFB.MangledName()

	var code string

	// 目标 spill：24 字节三槽 + 24 字节 case 值 scratch + 8 字节对齐
	code += utils.Format("sub rsp, 56; switch target spill")
	code += c.Ctx.Arch.Exp(switchBlock.Target, "[rsp+0]", "switch target")

	// 为每个 case 生成比较跳转
	defaultLabel := ""
	for i, child := range caseNodes {
		sc := child.Value.(*parser.CaseBlock)
		caseLabel := fmt.Sprintf("case_%s_%d", label, i)
		if sc.IsDefault {
			defaultLabel = caseLabel
			continue
		}
		for _, val := range sc.Values {
			code += c.Ctx.Arch.Exp(val, "[rsp+32]", "switch case value")
			code += utils.Format("mov RDI, QWORD [rsp+0]")
			code += utils.Format("mov RSI, QWORD [rsp+8]")
			code += utils.Format("mov RDX, QWORD [rsp+16]")
			code += utils.Format("mov RCX, QWORD [rsp+32]")
			code += utils.Format("mov R8, QWORD [rsp+40]")
			code += utils.Format("mov R9, QWORD [rsp+48]")
			code += utils.Format("call " + eqName)
			code += utils.Format("cmp RAX, 0")
			code += utils.Format("jne " + caseLabel)
			// 未命中直接落入下一 case 的比较
		}
	}

	// 没有任何 case 匹配：跳到 default 或结束
	if defaultLabel != "" {
		code += utils.Format("jmp " + defaultLabel)
	} else {
		code += utils.Format("jmp " + endLabel)
	}
	code += utils.Format("add rsp, 56")

	// 按源码顺序编译每个 case 的 body（与标量版共用逻辑）
	code += c.compileSwitchBodies(caseNodes, label, endLabel)
	code += utils.Format(endLabel + ":")
	return code
}

// compileSwitchBlockScalar 标量 cmp/je 版（保留给 switch 目标非 string 的情形）。
func (c *Compiler) compileSwitchBlockScalar(n *parser.Node, switchBlock *parser.SwitchBlock, label, endLabel, scratchReg1, scratchReg2 string) string {
	caseNodes := make([]*parser.Node, 0, len(switchBlock.Cases))
	for _, child := range n.Children {
		if _, ok := child.Value.(*parser.CaseBlock); ok {
			caseNodes = append(caseNodes, child)
		}
	}

	var code string

	// 编译 switch 目标表达式到寄存器
	if switchBlock.Target != nil {
		code += c.Ctx.Arch.Exp(switchBlock.Target, scratchReg1, "switch target")
	}

	defaultLabel := ""
	for i, child := range caseNodes {
		sc := child.Value.(*parser.CaseBlock)
		caseLabel := fmt.Sprintf("case_%s_%d", label, i)
		if sc.IsDefault {
			defaultLabel = caseLabel
			continue
		}
		for _, val := range sc.Values {
			code += c.Ctx.Arch.Exp(val, scratchReg2, "case value")
			if switchBlock.Target == nil {
				code += utils.Format("test " + scratchReg2 + ", " + scratchReg2)
				code += utils.Format("jnz " + caseLabel)
				continue
			}
			leftSavedReg := c.Ctx.Reg.AllocCalleeSaveBind(val, c.Ctx.Arch.CalleeSaveRegs(), c.Ctx.Arch.CalleeSaveReg())
			if leftSavedReg != "" {
				code += utils.Format("mov " + leftSavedReg + ", " + scratchReg1 + "; 保存switch目标到callee-save")
			}
			code += utils.Format("cmp " + scratchReg1 + ", " + scratchReg2)
			if leftSavedReg != "" {
				code += utils.Format("mov " + scratchReg1 + ", " + leftSavedReg + "; 恢复switch目标")
				c.Ctx.Reg.Free(val)
			}
			code += utils.Format("je " + caseLabel)
		}
	}

	if defaultLabel != "" {
		code += utils.Format("jmp " + defaultLabel)
	} else {
		code += utils.Format("jmp " + endLabel)
	}

	code += c.compileSwitchBodies(caseNodes, label, endLabel)
	code += utils.Format(endLabel + ":")
	return code
}

// compileSwitchBodies 编译 case body 列表（fallthrough 与隐式 break 逻辑）。
func (c *Compiler) compileSwitchBodies(caseNodes []*parser.Node, label, endLabel string) string {
	var code string
	for i, child := range caseNodes {
		code += utils.Format(fmt.Sprintf("case_%s_%d:", label, i))

		hasFallthrough := false
		for _, stmt := range child.Children {
			if _, ok := stmt.Value.(*parser.FallthroughBlock); ok {
				hasFallthrough = true
				continue
			}
			code += c.compileChild(stmt)
		}

		if hasFallthrough && i+1 < len(caseNodes) {
			code += utils.Format(fmt.Sprintf("jmp case_%s_%d; fallthrough", label, i+1))
		} else {
			code += utils.Format("jmp " + endLabel)
		}
	}
	return code
}

func (c *Compiler) compileReturnBlock(n *parser.Node) string {
	ret := n.Value.(*parser.ReturnBlock)
	var code string

	// 执行所有延迟的函数调用（LIFO 顺序）
	deferCode := c.compileDeferCalls(n.Father)
	if deferCode != "" {
		code += deferCode
	}

	frees := gc.RetFreesForNode(c.currentFuncKey, n)
	if len(frees) == 0 || c.Ctx.RetScratchBase == 0 {
		// 生成返回代码
		code += c.Ctx.Arch.Return(ret)
		return code
	}

	is64 := c.Ctx.Arch.PointerSize() == 8
	slotSize := 4
	base := "ebp"
	retReg, hiReg := "EAX", "EDX"
	if is64 {
		slotSize = 8
		base = "rbp"
		retReg, hiReg = "RAX", "RDX"
	}

	if c.Ctx.RetScratchMap == nil {
		c.Ctx.RetScratchMap = make(map[*parser.CallBlock]int)
	}
	if c.Ctx.RetScratchExprMap == nil {
		c.Ctx.RetScratchExprMap = make(map[*parser.Expression]int)
	}
	// 为每个 ret 临时对象分配 scratch 槽；Arch.Call/表达式编译在产出
	// 拥有型指针后按此表写入槽，外层调用返回后再统一释放。
	for i, rf := range frees {
		off := c.Ctx.RetScratchBase + i*slotSize
		if rf.Call != nil {
			c.Ctx.RetScratchMap[rf.Call] = off
		} else if rf.Expr != nil {
			c.Ctx.RetScratchExprMap[rf.Expr] = off
		}
	}

	// 1. 生成返回值（大值写入返回槽/隐藏参数，标量写入 RAX/EAX）
	code += c.Ctx.Arch.ReturnValue(ret)

	// 2. 先保存返回值寄存器：free 是普通调用，会破坏 caller-saved 寄存器
	code += utils.Format("push " + retReg + "; gc ret 保存返回值")
	code += utils.Format("push " + hiReg + "; gc ret 保存返回值")

	// 3. 逐个释放 scratch 槽。freeSlot 成功后清槽，天然幂等。
	nameParts := []parser.NamePart{{Name: "std_memory", IsPkgPath: true}, {Name: "freeSlot"}}
	freeFunc := &parser.FuncBlock{
		Name: parser.Name(nameParts),
		Args: []*parser.ArgBlock{{Type: typeSys.GetSystemType("ptr")}},
	}
	freeCall := &parser.CallBlock{
		Name: freeFunc.Name,
		Func: freeFunc,
		Args: []*parser.ArgBlock{{Type: typeSys.GetSystemType("ptr")}},
	}
	for i, rf := range frees {
		off := c.Ctx.RetScratchBase + i*slotSize
		src := "call:" + rf.Callee
		if rf.Call == nil && rf.Expr != nil {
			src = "expr:" + rf.Callee
		}
		code += utils.Format("; gc: ret free " + rf.VarName + " after=" + src)
		if is64 {
			code += utils.Format("lea RDI, [" + base + strconv.Itoa(off) + "]")
			code += utils.Format("call " + freeFunc.MangledName())
		} else {
			code += utils.Format("lea eax, [" + base + strconv.Itoa(off) + "]")
			code += utils.Format("push eax")
			code += c.Ctx.Arch.Call(freeCall)
		}
	}

	// 4. 恢复返回值寄存器并跳转公共返回点
	code += utils.Format("pop " + hiReg + "; gc ret 恢复返回值")
	code += utils.Format("pop " + retReg + "; gc ret 恢复返回值")
	code += c.Ctx.Arch.ReturnJump()

	for _, rf := range frees {
		if rf.Call != nil {
			delete(c.Ctx.RetScratchMap, rf.Call)
		} else if rf.Expr != nil {
			delete(c.Ctx.RetScratchExprMap, rf.Expr)
		}
	}
	return code
}

func (c *Compiler) compileVarBlock(n *parser.Node) string {
	varBlock := n.Value.(*parser.VarBlock)
	if varBlock.IsGlobal && varBlock.IsDefine {
		return ""
	}
	plan := c.prepareScratchFrees(gc.AssignTempFreesForNode(c.currentFuncKey, n), "assign temp free")
	// 覆盖赋值：旧对象唯一/未共享时，先 freeSlot(&x) 再写入新值。
	code := c.emitAssignFrees(n)
	// Multi-return destructuring: a, b := foo()
	if len(varBlock.MultiNames) > 0 {
		code += c.Ctx.Arch.MultiVarDecl(varBlock)
		code += plan.code
		c.releaseScratchFrees(plan)
		return code
	}
	code += c.Ctx.Arch.VarDecl(varBlock)
	code += plan.code
	c.releaseScratchFrees(plan)
	return code
}

// emitAssignFrees 生成覆盖赋值前的旧对象释放序列（freeSlot 成功后清槽）。
func (c *Compiler) emitAssignFrees(n *parser.Node) string {
	llr := gc.LLRResults[c.currentFuncKey]
	if llr == nil || llr.AssignFrees == nil {
		return ""
	}
	frees := llr.AssignFrees[n]
	return c.emitSlotFrees(n, frees, "assign free")
}

func (c *Compiler) compileCallBlock(n *parser.Node) string {
	callBlock := n.Value.(*parser.CallBlock)

	// 悬空调用惰性绑定（第四根因修复，与 exp.go leaf 同机制）
	if callBlock.Func == nil {
		cuteExp.BindDanglingCall(c.Ctx, callBlock)
	}

	// 检查是否为泛型函数调用：单态化生成/复用特化副本，MonomorphizeIfNeeded
	// 已把 Func 指向特化 FuncBlock（Name/MangledOverride = 特化标签），
	// arch.Call 直接发调用（Func 必须非 nil，否则 isContainerRet/大值装载全废）。
	if IsGenericFunction(callBlock.Func) {
		c.MonomorphizeIfNeeded(callBlock)
	}

	plan := c.prepareScratchFrees(gc.ExprTempFreesForNode(c.currentFuncKey, n), "call temp free")
	code := c.Ctx.Arch.Call(callBlock)
	code += plan.code
	c.releaseScratchFrees(plan)
	return code
}

func (c *Compiler) compileExprBlock(n *parser.Node) string {
	exp := n.Value.(*parser.Expression)
	if exp.Separator == "[]=" {
		plan := c.prepareScratchFrees(gc.AssignTempFreesForNode(c.currentFuncKey, n), "expr temp free")
		code := c.Ctx.Arch.Exp(exp, "", "list index assignment")
		code += plan.code
		c.releaseScratchFrees(plan)
		return code
	}
	// 多段名赋值（p1.x = 3、self.x += dx 等）：表达式里携带完整 VarBlock，
	// 转用变量声明路径生成正确的目标地址
	if exp.Var != nil && exp.Var.Value != nil {
		plan := c.prepareScratchFrees(gc.AssignTempFreesForNode(c.currentFuncKey, n), "assign temp free")
		code := c.emitAssignFrees(n) + c.Ctx.Arch.VarDecl(exp.Var)
		code += plan.code
		c.releaseScratchFrees(plan)
		return code
	}
	plan := c.prepareScratchFrees(gc.ExprTempFreesForNode(c.currentFuncKey, n), "expr temp free")
	code := c.Ctx.Arch.Exp(exp, "", "expression statement")
	code += plan.code
	c.releaseScratchFrees(plan)
	return code
}

func (c *Compiler) compileForBlock(n *parser.Node) string {
	forBlock := n.Value.(*parser.ForBlock)
	var code string
	// 进入循环前清零循环体将释放的局部槽：零次迭代时 for_end 后的
	// 循环出口释放不能看到未初始化的栈槽。
	code += c.emitGCZeroSlots(n, c.blockFreesOf(n))

	condPlan := c.prepareScratchFrees(gc.CondFreesForNode(c.currentFuncKey, n), "cond free")
	incrPlan := c.prepareScratchFrees(gc.IncrFreesForNode(c.currentFuncKey, n), "incr free")
	if condPlan.code != "" {
		// 条件每轮求值：true 路径清理后进循环体，false 路径清理后直接
		// 跳到循环出口（跳过增量）。tag 与 for_end 标签由 ForBeginCond
		// 设定的 Offset 生成。
		trueLabel := c.nextCondLabel("for_cond_true_")
		falseLabel := c.nextCondLabel("for_cond_false_")
		code += c.Ctx.Arch.ForBeginCond(forBlock, falseLabel, trueLabel)
		c.releaseScratchFrees(condPlan)
		// 条件真路径直落，跳过 false 清理块后再进循环体。
		code += utils.Format("jmp " + trueLabel)
		code += utils.Format(falseLabel + ":")
		code += condPlan.code
		code += utils.Format("jmp for_" + strconv.Itoa(forBlock.Offset) + "_end; for条件假路径")
		code += utils.Format(trueLabel + ":")
		code += condPlan.code
	} else {
		c.releaseScratchFrees(condPlan)
		code += c.Ctx.Arch.ForBegin(forBlock)
	}

	code += c.Compile(n)
	// continue 落点：先执行块级释放，再进入增量表达式。
	code += utils.Format("for_" + strconv.Itoa(forBlock.Offset) + "_continue:")
	// 块级释放：在循环体末尾释放该块内分配的对象
	code += c.emitBlockFrees(n)
	code += c.Ctx.Arch.ForEnd(forBlock, incrPlan.code)
	c.releaseScratchFrees(incrPlan)
	// 循环出口释放：覆盖 break 跳过 body 尾释放的路径；正常迭代已清槽，
	// freeSlot 幂等跳过。
	code += c.emitLoopExitFrees(n)
	return code
}

// compileForRangeBlock 编译 for range 循环
func (c *Compiler) compileForRangeBlock(n *parser.Node) string {
	forBlock := n.Value.(*parser.ForBlock)
	if forBlock.Range == nil || len(forBlock.RangeNames) == 0 {
		return ""
	}

	var code string
	ps := c.Ctx.Arch.PointerSize()
	ln := c.Ctx.Arch.LengthName(ps)
	frame := c.Ctx.Arch.FramePtr()
	is64 := c.Ctx.Is64Bit

	// 寄存器名
	var rax, rdx, rbx string
	if is64 {
		rax, rdx, rbx = "RAX", "RDX", "RBX"
	} else {
		rax, rdx, rbx = "EAX", "EDX", "EBX"
	}

	// 1. 编译 range 表达式（list/string 的地址）
	// list 在栈上的布局: [ptr, len, cap]，共 3 × ps 字节
	code += c.Ctx.Arch.Exp(forBlock.Range, rax, "range target")

	// 2. 为循环体创建标签
	c.Ctx.ForCount++
	forBlock.Offset = c.Ctx.ForCount
	forLabel := "for_range_" + strconv.Itoa(forBlock.Offset)
	// break 统一跳到 for_<n>_end（compileBreakBlock），range 循环必须使用
	// 同一出口标签，否则 range + break 会引用未定义标签。
	endLabel := "for_" + strconv.Itoa(forBlock.Offset) + "_end"

	// 3. 分配临时空间存储 range 目标信息（ptr, len）
	// 在函数开头已经分配了空间，这里使用临时寄存器
	// 我们用 RBX 存储 ptr，RDX 存储 len

	// 从 list 结构加载 ptr 和 len
	// list 变量的栈地址: 用 exp 计算得到的是 ptr 值（list 的第一个字段）
	// 但我们需要访问 list 的 ptr 和 len 字段
	// 对于栈上的 list 变量，其布局是 [ptr, len, cap]
	// exp 对 list 变量返回的是 ptr 值（第一个字段）
	// 我们需要重新计算地址

	// 方案：使用 range 变量的 VarBlock 来获取地址
	if forBlock.Range.Var != nil {
		// 变量引用：加载其栈地址
		vb := forBlock.Range.Var
		var baseAddr string
		if vb.IsGlobal {
			baseAddr = "[rel __global_" + utils.ToNASMName(vb.Name.String()) + "]"
		} else {
			off := vb.Offset
			if off < 0 {
				baseAddr = "[" + frame + strconv.Itoa(off) + "]"
			} else if off == 0 {
				baseAddr = "[" + frame + "]"
			} else {
				baseAddr = "[" + frame + "+" + strconv.Itoa(off) + "]"
			}
		}
		// 加载 list 的 ptr 字段（offset 0）
		code += utils.Format("mov " + rbx + ", " + ln + " " + baseAddr + "; range ptr")
		// 加载 list 的 len 字段（offset ps）
		code += utils.Format("mov " + rdx + ", " + ln + " " + baseAddr[:len(baseAddr)-1] + "+" + strconv.Itoa(ps) + "]; range len")
	} else {
		// 表达式计算：假设返回的是 list 结构的首地址
		// 对于复杂表达式，需要先计算地址，然后从该地址加载 ptr 和 len
		// 暂时使用简化方案：range 表达式结果在 RAX 中，假设是 list 的 ptr
		code += utils.Format("mov " + rbx + ", " + rax + "; range ptr")
		// len 需要从 ptr-2*ps 位置读取（因为 list 结构是 [ptr, len, cap]，ptr 指向第一个元素）
		// 但实际上 exp 对 list 变量返回的是 ptr 字段的值
		// 我们需要原始地址来读取 len，这比较复杂
		// 暂时假设 range 只用于简单变量引用
		code += utils.Format("; TODO: complex range expression support")
		code += utils.Format("xor " + rdx + ", " + rdx + "; len=0 for now")
	}

	// 4. 初始化索引变量
	indexVar := forBlock.RangeNames[0]
	// 声明索引变量（在函数开头已声明，这里赋值为 0）
	code += utils.Format("mov " + ln + " [" + frame + strconv.Itoa(indexVar.Offset) + "], 0; range index = 0")

	// 5. 循环开始前清零循环体将释放的局部槽（零次迭代时出口释放需要）。
	code += c.emitGCZeroSlots(n, c.blockFreesOf(n))
	code += utils.Format("")
	code += utils.Format(forLabel + ": ; for range 循环开始")

	// 6. 检查索引 < len
	// 加载当前索引
	code += utils.Format("mov " + rax + ", " + ln + " [" + frame + strconv.Itoa(indexVar.Offset) + "]; 加载索引")
	// 比较索引和 len
	code += utils.Format("cmp " + rax + ", " + rdx + "; 索引 vs len")
	code += utils.Format("jge " + endLabel + "; 索引 >= len 则退出")

	// 7. 如果有第二个变量（value），加载 list[index]
	if len(forBlock.RangeNames) > 1 {
		valueVar := forBlock.RangeNames[1]
		elemSize := 8 // 默认元素大小
		if forBlock.Range.Type != nil {
			if lt, ok := forBlock.Range.Type.(*typeSys.ListType); ok {
				if lt.Elem() != nil {
					elemSize = lt.Elem().Size()
				}
			}
		}
		// 计算元素地址: ptr + index * elemSize
		code += utils.Format("imul " + rax + ", " + strconv.Itoa(elemSize) + "; index * elemSize")
		code += utils.Format("add " + rax + ", " + rbx + "; ptr + offset")
		// 加载元素
		code += utils.Format("mov " + rax + ", " + ln + " [" + rax + "]; 加载 list[index]")
		// 存储到 value 变量
		code += utils.Format("mov " + ln + " [" + frame + strconv.Itoa(valueVar.Offset) + "], " + rax + "; 存储 value")
	}

	// 8. 编译循环体
	code += c.Compile(n)
	// continue 落点：先执行块级释放，再做索引自增。
	code += utils.Format("for_" + strconv.Itoa(forBlock.Offset) + "_continue:")
	// 块级释放：在循环体末尾释放该块内分配的对象
	code += c.emitBlockFrees(n)

	// 9. 递增索引
	code += utils.Format("mov " + rax + ", " + ln + " [" + frame + strconv.Itoa(indexVar.Offset) + "]; 加载索引")
	code += utils.Format("add " + rax + ", 1; index++")
	code += utils.Format("mov " + ln + " [" + frame + strconv.Itoa(indexVar.Offset) + "], " + rax + "; 存储索引")

	// 10. 跳回循环开始
	code += utils.Format("jmp " + forLabel + "; 继续循环")

	// 11. 循环结束
	code += utils.Format(endLabel + ": ; for range 循环结束")
	// 循环出口释放：覆盖 break 跳过 body 尾释放的路径。
	code += c.emitLoopExitFrees(n)

	return code
}

func (c *Compiler) compileBreakBlock(n *parser.Node) string {
	breakBlock := n.Value.(*parser.BreakBlock)
	seen := 0
	for current := n.Father; current != nil; current = current.Father {
		switch v := current.Value.(type) {
		case *parser.ForBlock:
			seen++
			if seen == breakBlock.Level {
				return utils.Format("jmp for_" + strconv.Itoa(v.Offset) + "_end")
			}
		case *parser.SwitchBlock:
			seen++
			if seen == breakBlock.Level {
				return utils.Format("jmp switch_end_switch_" + strconv.Itoa(v.Offset))
			}
		}
	}
	return "; break: no enclosing loop/switch at level " + fmt.Sprintf("%d", breakBlock.Level) + "\n"
}

// compileContinueBlock 生成 continue 跳转。Go 语义：只统计 for 循环，
// switch 不构成 continue 目标；目标标签位于循环体释放之后、增量之前。
func (c *Compiler) compileContinueBlock(n *parser.Node) string {
	continueBlock := n.Value.(*parser.ContinueBlock)
	seen := 0
	for current := n.Father; current != nil; current = current.Father {
		if fb, ok := current.Value.(*parser.ForBlock); ok {
			seen++
			if seen == continueBlock.Level {
				return utils.Format("jmp for_" + strconv.Itoa(fb.Offset) + "_continue")
			}
		}
	}
	return "; continue: no enclosing loop at level " + fmt.Sprintf("%d", continueBlock.Level) + "\n"
}

func (c *Compiler) compileTypeBlock(n *parser.Node) string {
	return ""
}

func (c *Compiler) compileRootTail(node *parser.Node) string {
	if node.Father == nil {
		var code string
		// Emit extern declarations for build ext / build asm external calls
		if c.Ctx.Externs != nil {
			for extName := range c.Ctx.Externs {
				code += "extern " + extName + "\n"
			}
			code += "\n"
		}
		// Emit export alias labels (after all functions, jumps to function entry)
		if c.Ctx.Exports != nil {
			for exportName, funcName := range c.Ctx.Exports {
				code += exportName + ":\n"
				code += "    jmp " + funcName + "\n"
			}
			code += "\n"
		}
		if c.hasMainFunction(node) {
			code += c.generateStartEntry()
		}
		// 运行时辅助：边界检查 panic
		code += c.generatePanicOOB()
		// 运行时辅助：nil 指针 panic（仅 nilcheck 模式输出）
		if c.Ctx.NilCheck {
			code += c.generatePanicNilDeref()
		}
		// 运行时辅助：debug 栈打印（panic 时输出调用栈，release 下 no-op）
		code += c.generateDebugPrintStack()
		// 运行时辅助：memmove(dst, src, n)
		code += c.generateMemmove()
		code += c.generateDataSection()
		code += c.CompileVtableSection() // emit vtable data for interface dispatch
		return code
	}
	return ""
}

func (c *Compiler) generateDataSection() string {
	// _panic_index_oob is always emitted (see compileRootTail) → _oob_msg is unconditionally needed.
	// Do NOT short-circuit this section when StringConsts/GlobalStrings are empty.
	// 先为全局 string 变量的初始值分配字面量 label，确保 db 一并输出
	for _, vb := range c.Ctx.GlobalStrings {
		if vb.Value != nil && vb.Value.IsConst() && vb.Value.StringVal != "" {
			c.getStringLabel(vb.Value.StringVal)
		}
	}
	code := "\nsection .data._oob_msg progbits alloc nowrite align=1\n"
	// 边界检查错误信息
	code += "    _oob_msg db \"index out of range\", 10\n"
	code += "    _oob_msg_len equ $ - _oob_msg\n"
	if NilCheck {
		code += "    _nil_msg db \"nil pointer dereference\", 10\n"
		code += "    _nil_msg_len equ $ - _nil_msg\n"
	}
	code += "    _dbg_stack_msg db \"stack trace:\", 10\n"
	code += "    _dbg_stack_msg_len equ $ - _dbg_stack_msg\n"
	code += "    _dbg_at_msg db \"  at \"\n"
	code += "    _dbg_at_msg_len equ $ - _dbg_at_msg\n"
		code += "    _dbg_plus_msg db \"+\"\n"
	code += "    _dbg_plus_msg_len equ $ - _dbg_plus_msg\n"
	code += "section .data\n"
	for val, label := range c.Ctx.StringConsts {
		escaped := strings.ReplaceAll(val, `\`, `\\`)
		escaped = strings.ReplaceAll(escaped, "`", "\\`")
		escaped = strings.ReplaceAll(escaped, "\"", `\"`)
		escaped = strings.ReplaceAll(escaped, "\n", `\n`)
		escaped = strings.ReplaceAll(escaped, "\t", `\t`)
		escaped = strings.ReplaceAll(escaped, "\r", `\r`)
		escaped = strings.ReplaceAll(escaped, "\x00", `\0`)
		// NASM 的双引号字符串不支持反斜杠转义；用反引号字符串承载转义。
		code += fmt.Sprintf("    %s db `%s`, 0\n", label, escaped)
		code += fmt.Sprintf("    %s_len equ $ - %s\n", label, label)
	}
	// 全局 string 变量：ptr/len/cap 三槽，槽宽随架构指针大小（x86 为 dd）
	dq := "dq"
	if c.Ctx.Arch.PointerSize() == 4 {
		dq = "dd"
	}
	for _, vb := range c.Ctx.GlobalStrings {
		name := "__global_" + utils.ToNASMName(vb.Name.String())
		var strVal string
		if vb.Value != nil && vb.Value.IsConst() && vb.Value.StringVal != "" {
			strVal = vb.Value.StringVal
		}
		if strVal == "" {
			code += "    " + name + " " + dq + " 0\n    " + name + "_len " + dq + " 0\n    " + name + "_cap " + dq + " 0\n"
			continue
		}
		label := c.getStringLabel(strVal)
		code += fmt.Sprintf("    %s %s %s\n", name, dq, label)
		code += fmt.Sprintf("    %s_len %s %d\n", name, dq, len(strVal))
		code += fmt.Sprintf("    %s_cap %s %d\n", name, dq, len(strVal))
	}
	// debug symbol table (debug模式用于栈打印；release 仅保留空表/地址)
	code += "section .data._dbg_syms progbits alloc\n"
	code += "align 8\n"
	code += "_dbg_syms:\n"
	if !optimize.Release {
		for i, sym := range c.debugSyms {
			nameLabel := fmt.Sprintf("_dbg_sym_%d", i)
			code += fmt.Sprintf("    %s %s\n", dq, sym.Label)
			code += fmt.Sprintf("    %s %s\n", dq, nameLabel)
		}
	}
	code += "    " + dq + " 0\n"
	if !optimize.Release {
		for i, sym := range c.debugSyms {
			nameLabel := fmt.Sprintf("_dbg_sym_%d", i)
			escaped := strings.ReplaceAll(sym.Name, "`", "'")
			escaped = strings.ReplaceAll(escaped, "\\", "\\\\")
			code += fmt.Sprintf("%s db `%s`, 0\n", nameLabel, escaped)
		}
	}
	return code
}

func (c *Compiler) getStringLabel(val string) string {
	if label, ok := c.Ctx.StringConsts[val]; ok {
		return label
	}
	c.Ctx.StrCount++
	label := "str_" + strconv.Itoa(c.Ctx.StrCount)
	c.Ctx.StringConsts[val] = label
	return label
}

func (c *Compiler) hasMainFunction(node *parser.Node) bool {
	for _, ch := range node.Children {
		if ch.BuildIgnored {
			continue
		}
		if fb, ok := ch.Value.(*parser.FuncBlock); ok {
			ignored := false
			for _, bf := range fb.BuildFlags {
				if bf.Ignore {
					ignored = true
					break
				}
			}
			if !ignored && fb.Name.String() == "main" {
				return true
			}
		}
	}
	return false
}

func (c *Compiler) generateStartEntry() string {
	var code string
	code += utils.Format("; ==============================")
	code += utils.Format("; 程序入口点 (ELF入口)")
	code += utils.Format("_start:")
	utils.Count++
	code += utils.Format("call main")
	if HangAfterExit {
		code += utils.Format("._hang_after_exit:")
		if c.Ctx.Is64Bit {
			code += utils.Format("pause")
			code += utils.Format("jmp ._hang_after_exit\n")
		} else {
			code += utils.Format("pause")
			code += utils.Format("jmp ._hang_after_exit\n")
		}
	} else if c.Ctx.Is64Bit {
		code += utils.Format("mov rdi, rax")
		code += utils.Format("mov rax, 60")
		code += utils.Format("syscall\n")
	} else {
		code += utils.Format("mov ebx, eax")
		code += utils.Format("mov eax, 1")
		code += utils.Format("int 0x80\n")
	}
	utils.Count--
	return code
}

// generatePanicOOB 生成边界检查 panic 运行时辅助函数
// 签名：void _panic_index_oob(int index)
// 行为：打印 "index out of range" 到 stderr，然后 exit(1)
func (c *Compiler) generatePanicOOB() string {
	var code string
	// 独立段：程式不触发越界 panic 时可被 --gc-sections 整体丢弃（连带 .data 的 _oob_msg）
	code += utils.Format("section .text._panic_index_oob progbits alloc exec nowrite align=1")
	code += utils.Format("; ==============================")
	code += utils.Format("; Runtime helper: index out of range panic")
	code += utils.Format("_panic_index_oob:")

	if c.Ctx.Is64Bit {
		// x86_64: write(2, msg, 21) + print stack + exit(1)
		code += utils.Format("push rbp")
		code += utils.Format("mov rbp, rsp")
		code += utils.Format("push rbx")
		code += utils.Format("mov rax, 1")              // sys_write
		code += utils.Format("mov rdi, 2")              // stderr
		code += utils.Format("lea rsi, [rel _oob_msg]") // msg
		code += utils.Format("mov rdx, 21")             // len("index out of range\n")
		code += utils.Format("syscall")
		if !optimize.Release {
			code += utils.Format("lea rdi, [rbp]")         // frame pointer
			code += utils.Format("call _debug_print_stack")
		}
		code += utils.Format("mov rax, 60") // sys_exit
		code += utils.Format("mov rdi, 1")  // exit code 1
		code += utils.Format("syscall")
		code += utils.Format("pop rbx")
		code += utils.Format("pop rbp")
		code += utils.Format("ret")
	} else {
		// x86: write(2, msg, 21) + print stack + exit(1)
		code += utils.Format("push ebp")
		code += utils.Format("mov ebp, esp")
		code += utils.Format("push ebx")
		code += utils.Format("mov eax, 4")        // sys_write
		code += utils.Format("mov ebx, 2")        // stderr
		code += utils.Format("mov ecx, _oob_msg") // msg
		code += utils.Format("mov edx, 21")       // len("index out of range\n")
		code += utils.Format("int 0x80")
		if !optimize.Release {
			code += utils.Format("lea eax, [ebp]")
			code += utils.Format("push eax")
			code += utils.Format("call _debug_print_stack")
			code += utils.Format("add esp, 4")
		}
		code += utils.Format("mov eax, 1") // sys_exit
		code += utils.Format("mov ebx, 1") // exit code 1
		code += utils.Format("int 0x80")
		code += utils.Format("pop ebx")
		code += utils.Format("pop ebp")
		code += utils.Format("ret")
	}
	return code
}

// generatePanicNilDeref 生成 nil 指针 panic 运行时辅助函数
// 签名：void _panic_nil_deref(void)
// 行为：打印 "nil pointer dereference" 到 stderr，然后 exit(1)
func (c *Compiler) generatePanicNilDeref() string {
	var code string
	code += utils.Format("section .text._panic_nil_deref progbits alloc exec nowrite align=1")
	code += utils.Format("; ==============================")
	code += utils.Format("; Runtime helper: nil pointer dereference panic")
	code += utils.Format("_panic_nil_deref:")

	if c.Ctx.Is64Bit {
		code += utils.Format("push rbp")
		code += utils.Format("mov rbp, rsp")
		code += utils.Format("push rbx")
		code += utils.Format("mov rax, 1")              // sys_write
		code += utils.Format("mov rdi, 2")              // stderr
		code += utils.Format("lea rsi, [rel _nil_msg]") // msg
		code += utils.Format("mov rdx, 24")             // len("nil pointer dereference\n")
		code += utils.Format("syscall")
		if !optimize.Release {
			code += utils.Format("lea rdi, [rbp]")
			code += utils.Format("call _debug_print_stack")
		}
		code += utils.Format("mov rax, 60") // sys_exit
		code += utils.Format("mov rdi, 1")  // exit code 1
		code += utils.Format("syscall")
		code += utils.Format("pop rbx")
		code += utils.Format("pop rbp")
		code += utils.Format("ret")
	} else {
		code += utils.Format("push ebp")
		code += utils.Format("mov ebp, esp")
		code += utils.Format("push ebx")
		code += utils.Format("mov eax, 4")        // sys_write
		code += utils.Format("mov ebx, 2")        // stderr
		code += utils.Format("mov ecx, _nil_msg") // msg
		code += utils.Format("mov edx, 24")       // len("nil pointer dereference\n")
		code += utils.Format("int 0x80")
		if !optimize.Release {
			code += utils.Format("lea eax, [ebp]")
			code += utils.Format("push eax")
			code += utils.Format("call _debug_print_stack")
			code += utils.Format("add esp, 4")
		}
		code += utils.Format("mov eax, 1") // sys_exit
		code += utils.Format("mov ebx, 1") // exit code 1
		code += utils.Format("int 0x80")
		code += utils.Format("pop ebx")
		code += utils.Format("pop ebp")
		code += utils.Format("ret")
	}
	return code
}

// generateDebugPrintStack 生成 panic 时的调用栈打印辅助
// x86_64: rdi = frame pointer (rbp)
// x86:    [esp+4] = frame pointer (ebp)
func (c *Compiler) generateDebugPrintStack() string {
	var code string
	code += utils.Format("section .text._debug_print_stack progbits alloc exec nowrite align=1")
	code += utils.Format("; ==============================")
	code += utils.Format("; Runtime helper: print call stack")
	code += utils.Format("_debug_print_stack:")

	if c.Ctx.Is64Bit {
		code += utils.Format("push rbp")
		code += utils.Format("mov rbp, rsp")
		code += utils.Format("push rbx")
		code += utils.Format("push r12")
		code += utils.Format("push r13")
		code += utils.Format("push r14")
		code += utils.Format("push r15")
		code += utils.Format("mov r12, rdi")
		// skip helper frame
		code += utils.Format("test r12, r12")
		code += utils.Format("jz ._dbg_stk_done")
		code += utils.Format("mov r12, [r12]")
		// header
		code += utils.Format("mov rax, 1")
		code += utils.Format("mov rdi, 2")
		code += utils.Format("lea rsi, [rel _dbg_stack_msg]")
		code += utils.Format("mov rdx, 13")
		code += utils.Format("syscall")
		code += utils.Format("xor r13, r13")
		code += utils.Format("._dbg_stk_loop:")
		code += utils.Format("cmp r13, 32")
		code += utils.Format("jge ._dbg_stk_done")
		code += utils.Format("test r12, r12")
		code += utils.Format("jz ._dbg_stk_done")
		code += utils.Format("cmp r12, 4096")
		code += utils.Format("jb ._dbg_stk_done")
		code += utils.Format("mov rbx, [r12+8]")
		code += utils.Format("test rbx, rbx")
		code += utils.Format("jz ._dbg_stk_done")
		// print "  at "
		code += utils.Format("mov rax, 1")
		code += utils.Format("mov rdi, 2")
		code += utils.Format("lea rsi, [rel _dbg_at_msg]")
		code += utils.Format("mov rdx, 5")
		code += utils.Format("syscall")
		if !optimize.Release {
			// debug: resolve symbol name
			code += utils.Format("mov rdi, rbx")
			code += utils.Format("call _debug_resolve_sym64")
			code += utils.Format("test rax, rax")
			code += utils.Format("jz ._dbg_stk_addr_only")
			// print name
			code += utils.Format("mov r14, rax")
			code += utils.Format("mov r15, rdx")
			code += utils.Format("mov rdi, r14")
			code += utils.Format("call _debug_strlen64")
			code += utils.Format("mov rdx, rax")
			code += utils.Format("mov rax, 1")
			code += utils.Format("mov rdi, 2")
			code += utils.Format("mov rsi, r14")
			code += utils.Format("syscall")
			// print "+0x"
			code += utils.Format("mov rax, 1")
			code += utils.Format("mov rdi, 2")
			code += utils.Format("lea rsi, [rel _dbg_plus_msg]")
			code += utils.Format("mov rdx, 1")
			code += utils.Format("syscall")
			code += utils.Format("mov rdi, r15")
			code += utils.Format("call _debug_print_hex64")
			code += utils.Format("jmp ._dbg_stk_next")
			code += utils.Format("._dbg_stk_addr_only:")
		}
		code += utils.Format("mov rdi, rbx")
		code += utils.Format("call _debug_print_hex64")
		if !optimize.Release {
			code += utils.Format("._dbg_stk_next:")
		}
		code += utils.Format("mov r12, [r12]")
		code += utils.Format("inc r13")
		code += utils.Format("jmp ._dbg_stk_loop")
		code += utils.Format("._dbg_stk_done:")
		code += utils.Format("pop r15")
		code += utils.Format("pop r14")
		code += utils.Format("pop r13")
		code += utils.Format("pop r12")
		code += utils.Format("pop rbx")
		code += utils.Format("pop rbp")
		code += utils.Format("ret")

		// hex printer: rdi=value
		code += utils.Format("section .text._debug_print_hex64 progbits alloc exec nowrite align=1")
		code += utils.Format("_debug_print_hex64:")
		code += utils.Format("push rbp")
		code += utils.Format("mov rbp, rsp")
		code += utils.Format("push rbx")
		code += utils.Format("push r12")
		code += utils.Format("sub rsp, 32")
		code += utils.Format("mov r12, rdi")
		code += utils.Format("mov byte [rsp], 48")
		code += utils.Format("mov byte [rsp+1], 120")
		code += utils.Format("mov rcx, 16")
		code += utils.Format("lea rbx, [rsp+17]")
		code += utils.Format("._dbg_hex_loop:")
		code += utils.Format("mov rax, r12")
		code += utils.Format("and rax, 15")
		code += utils.Format("cmp rax, 10")
		code += utils.Format("jb ._dbg_hex_digit")
		code += utils.Format("add rax, 87")
		code += utils.Format("jmp ._dbg_hex_store")
		code += utils.Format("._dbg_hex_digit:")
		code += utils.Format("add rax, 48")
		code += utils.Format("._dbg_hex_store:")
		code += utils.Format("mov [rbx], al")
		code += utils.Format("dec rbx")
		code += utils.Format("shr r12, 4")
		code += utils.Format("dec rcx")
		code += utils.Format("jnz ._dbg_hex_loop")
		code += utils.Format("mov byte [rsp+18], 10")
		code += utils.Format("mov rax, 1")
		code += utils.Format("mov rdi, 2")
		code += utils.Format("lea rsi, [rsp]")
		code += utils.Format("mov rdx, 19")
		code += utils.Format("syscall")
		code += utils.Format("add rsp, 32")
		code += utils.Format("pop r12")
		code += utils.Format("pop rbx")
		code += utils.Format("pop rbp")
		code += utils.Format("ret")

		if !optimize.Release {
			// resolve symbol: rdi=addr -> rax=nameptr or 0, rdx=offset
			code += utils.Format("section .text._debug_resolve_sym64 progbits alloc exec nowrite align=1")
			code += utils.Format("_debug_resolve_sym64:")
			code += utils.Format("push rbp")
			code += utils.Format("mov rbp, rsp")
			code += utils.Format("push rbx")
			code += utils.Format("push r12")
			code += utils.Format("push r13")
			code += utils.Format("mov r12, rdi")
			code += utils.Format("xor rax, rax")
			code += utils.Format("xor rdx, rdx")
			code += utils.Format("lea rbx, [rel _dbg_syms]")
			code += utils.Format("xor r13, r13")
			code += utils.Format("._dbg_res_loop:")
			code += utils.Format("mov rcx, [rbx]")
			code += utils.Format("test rcx, rcx")
			code += utils.Format("jz ._dbg_res_done")
			code += utils.Format("mov r8, [rbx+8]")
			code += utils.Format("cmp rcx, r12")
			code += utils.Format("ja ._dbg_res_next")
			code += utils.Format("cmp rcx, r13")
			code += utils.Format("jb ._dbg_res_next")
			code += utils.Format("mov r13, rcx")
			code += utils.Format("mov rax, r8")
			code += utils.Format("._dbg_res_next:")
			code += utils.Format("add rbx, 16")
			code += utils.Format("jmp ._dbg_res_loop")
			code += utils.Format("._dbg_res_done:")
			code += utils.Format("test rax, rax")
			code += utils.Format("jz ._dbg_res_ret")
			code += utils.Format("mov rdx, r12")
			code += utils.Format("sub rdx, r13")
			code += utils.Format("._dbg_res_ret:")
			code += utils.Format("pop r13")
			code += utils.Format("pop r12")
			code += utils.Format("pop rbx")
			code += utils.Format("pop rbp")
			code += utils.Format("ret")

			code += utils.Format("section .text._debug_strlen64 progbits alloc exec nowrite align=1")
			code += utils.Format("_debug_strlen64:")
			code += utils.Format("xor rax, rax")
			code += utils.Format("._dbg_strlen_loop:")
			code += utils.Format("cmp byte [rdi+rax], 0")
			code += utils.Format("je ._dbg_strlen_done")
			code += utils.Format("inc rax")
			code += utils.Format("jmp ._dbg_strlen_loop")
			code += utils.Format("._dbg_strlen_done:")
			code += utils.Format("ret")
		}
	} else {
		// x86: 地址打印（release 仅地址；debug 当前同样先打印地址）
		code += utils.Format("push ebp")
		code += utils.Format("mov ebp, esp")
		code += utils.Format("push ebx")
		code += utils.Format("push esi")
		code += utils.Format("push edi")
		code += utils.Format("mov esi, [ebp+8]")
		code += utils.Format("test esi, esi")
		code += utils.Format("jz ._dbg_stk_done")
		code += utils.Format("mov esi, [esi]")
		code += utils.Format("mov eax, 4")
		code += utils.Format("mov ebx, 2")
		code += utils.Format("mov ecx, _dbg_stack_msg")
		code += utils.Format("mov edx, 13")
		code += utils.Format("int 0x80")
		code += utils.Format("xor edi, edi")
		code += utils.Format("._dbg_stk_loop:")
		code += utils.Format("cmp edi, 32")
		code += utils.Format("jge ._dbg_stk_done")
		code += utils.Format("test esi, esi")
		code += utils.Format("jz ._dbg_stk_done")
		code += utils.Format("cmp esi, 4096")
		code += utils.Format("jb ._dbg_stk_done")
		code += utils.Format("mov ebx, [esi+4]")
		code += utils.Format("test ebx, ebx")
		code += utils.Format("jz ._dbg_stk_done")
		code += utils.Format("mov eax, 4")
		code += utils.Format("mov ebx, 2")
		code += utils.Format("mov ecx, _dbg_at_msg")
		code += utils.Format("mov edx, 5")
		code += utils.Format("int 0x80")
		code += utils.Format("push ebx")
		code += utils.Format("mov eax, [esi+4]")
		code += utils.Format("push eax")
		code += utils.Format("call _debug_print_hex32")
		code += utils.Format("add esp, 4")
		code += utils.Format("pop ebx")
		code += utils.Format("mov esi, [esi]")
		code += utils.Format("inc edi")
		code += utils.Format("jmp ._dbg_stk_loop")
		code += utils.Format("._dbg_stk_done:")
		code += utils.Format("pop edi")
		code += utils.Format("pop esi")
		code += utils.Format("pop ebx")
		code += utils.Format("pop ebp")
		code += utils.Format("ret")

		code += utils.Format("section .text._debug_print_hex32 progbits alloc exec nowrite align=1")
		code += utils.Format("_debug_print_hex32:")
		code += utils.Format("push ebp")
		code += utils.Format("mov ebp, esp")
		code += utils.Format("push ebx")
		code += utils.Format("push esi")
		code += utils.Format("push edi")
		code += utils.Format("sub esp, 20")
		code += utils.Format("mov esi, [ebp+8]")
		code += utils.Format("mov byte [esp], 48")
		code += utils.Format("mov byte [esp+1], 120")
		code += utils.Format("mov ecx, 8")
		code += utils.Format("lea ebx, [esp+9]")
		code += utils.Format("._dbg_hex32_loop:")
		code += utils.Format("mov eax, esi")
		code += utils.Format("and eax, 15")
		code += utils.Format("cmp eax, 10")
		code += utils.Format("jb ._dbg_hex32_digit")
		code += utils.Format("add eax, 87")
		code += utils.Format("jmp ._dbg_hex32_store")
		code += utils.Format("._dbg_hex32_digit:")
		code += utils.Format("add eax, 48")
		code += utils.Format("._dbg_hex32_store:")
		code += utils.Format("mov [ebx], al")
		code += utils.Format("dec ebx")
		code += utils.Format("shr esi, 4")
		code += utils.Format("dec ecx")
		code += utils.Format("jnz ._dbg_hex32_loop")
		code += utils.Format("mov byte [esp+10], 10")
		code += utils.Format("mov eax, 4")
		code += utils.Format("mov ebx, 2")
		code += utils.Format("mov ecx, esp")
		code += utils.Format("mov edx, 11")
		code += utils.Format("int 0x80")
		code += utils.Format("add esp, 20")
		code += utils.Format("pop edi")
		code += utils.Format("pop esi")
		code += utils.Format("pop ebx")
		code += utils.Format("pop ebp")
		code += utils.Format("ret")
	}
	return code
}

// generateMemmove 生成 memmove 运行时辅助函数
// 签名：void _memmove(ptr dst, ptr src, uint n)
// 行为：从 src 复制 n 字节到 dst，支持重叠区域（向前复制）
func (c *Compiler) generateMemmove() string {
	var code string
	// 独立段：非字符串拼接/memmove 时可被 --gc-sections 整体丢弃
	code += utils.Format("section .text._memmove progbits alloc exec nowrite align=1")
	code += utils.Format("; ==============================")
	code += utils.Format("; Runtime helper: memmove(dst, src, n)")
	code += utils.Format("_memmove:")

	if c.Ctx.Is64Bit {
		// x86_64 SysV: rdi=dst, rsi=src, rdx=n
		code += utils.Format("push rbp")
		code += utils.Format("mov rbp, rsp")
		code += utils.Format("push rbx")
		code += utils.Format("mov rcx, rdx") // rcx = byte count
		code += utils.Format("cmp rdi, rsi")
		code += utils.Format("jge .memmove_rev") // dst >= src → 反向复制
		// 正向复制
		code += utils.Format("cld")
		code += utils.Format("rep movsb")
		code += utils.Format("jmp .memmove_done")
		// 反向复制（处理重叠）
		code += utils.Format(".memmove_rev:")
		code += utils.Format("std")
		code += utils.Format("lea rsi, [rsi+rcx-1]") // src 末尾
		code += utils.Format("lea rdi, [rdi+rcx-1]") // dst 末尾
		code += utils.Format("rep movsb")
		code += utils.Format("cld") // 恢复方向标志
		code += utils.Format(".memmove_done:")
		code += utils.Format("pop rbx")
		code += utils.Format("pop rbp")
		code += utils.Format("ret")
	} else {
		// x86 cdecl: [ebp+8]=dst, [ebp+12]=src, [ebp+16]=n
		code += utils.Format("push ebp")
		code += utils.Format("mov ebp, esp")
		code += utils.Format("push esi")
		code += utils.Format("push edi")
		code += utils.Format("push ebx")
		code += utils.Format("mov ecx, [ebp+16]") // ecx = byte count
		code += utils.Format("mov esi, [ebp+12]") // esi = src
		code += utils.Format("mov edi, [ebp+8]")  // edi = dst
		code += utils.Format("cmp edi, esi")
		code += utils.Format("jge .memmove_rev") // dst >= src → 反向复制
		// 正向复制
		code += utils.Format("cld")
		code += utils.Format("rep movsb")
		code += utils.Format("jmp .memmove_done")
		// 反向复制（处理重叠）
		code += utils.Format(".memmove_rev:")
		code += utils.Format("std")
		code += utils.Format("lea esi, [esi+ecx-1]") // src 末尾
		code += utils.Format("lea edi, [edi+ecx-1]") // dst 末尾
		code += utils.Format("rep movsb")
		code += utils.Format("cld") // 恢复方向标志
		code += utils.Format(".memmove_done:")
		code += utils.Format("pop ebx")
		code += utils.Format("pop edi")
		code += utils.Format("pop esi")
		code += utils.Format("pop ebp")
		code += utils.Format("ret")
	}
	return code
}

func (c *Compiler) funcHandle(funcBlock *parser.FuncBlock, node *parser.Node) (code string) {
	//optimizer.OptimizeRecursion(c.Ctx.Now)           // 尝试优化递归函数
	//optimizer.ConvertRecursionToIteration(c.Ctx.Now) // 实际转换递归为迭代

	// 设置当前函数上下文（保存宿主函数后恢复，嵌套函数编译完毕后
	// 回到外层函数，而不是置空——外层函数体的后续子节点仍需要它）
	savedCurrentFunc := c.Ctx.CurrentFunc
	savedCurrentFuncKey := c.currentFuncKey
	c.Ctx.CurrentFunc = funcBlock
	savedCurrentFuncBlock := c.currentFuncBlock
	c.currentFuncKey = funcBlock.Name.String()
	c.currentFuncBlock = funcBlock

	// 如果是单态化函数，设置 TypeSubst 供 codegen 使用（sizeof 等内建需要）
	origTypeSubst := c.Ctx.TypeSubst
	if c.typeSubsts != nil {
		if subst, ok := c.typeSubsts[funcBlock.MangledName()]; ok {
			c.Ctx.TypeSubst = subst
		}
	}

	defer func() {
		c.Ctx.CurrentFunc = savedCurrentFunc
		c.currentFuncKey = savedCurrentFuncKey
		c.currentFuncBlock = savedCurrentFuncBlock
		c.Ctx.TypeSubst = origTypeSubst // 恢复 TypeSubst
	}()

	name := funcBlock.MangledName()
	c.debugSyms = append(c.debugSyms, debugSym{Label: name, Name: funcBlock.Name.String()})

	// build link：函数以链接名输出为全局符号（如 __string_len），
	// 同时保留原函数名标签（供包内/跨包直接调用），两个标签指向同一实现。
	alias := ""
	if linkFlag := c.findLinkFlag(funcBlock); linkFlag != nil {
		alias = linkFlag.Link
	}

	// 重置寄存器分配器（每个函数独立）
	c.Ctx.Reg.Reset()

	// 每个函数独占一段 .text.<name>：链接时
	// -ffunction-sections + --gc-sections 可按需丢弃未引用的函数，
	// 这是“删除样板代码”的手段。_start 仍留在 .text（ELF 入口段）。
	code += utils.Format("section .text." + name + " progbits alloc exec nowrite align=16")
	code += utils.Format("global " + name)
	if alias != "" {
		code += utils.Format("global " + alias)
	}
	code += utils.Format("; ==============================")
	code += utils.Format("; Function: " + name)
	if alias != "" {
		code += utils.Format(alias + ":")
	}
	code += utils.Format(name + ":")

	// 增加缩进，让函数体指令有缩进
	utils.Count++

	// 恢复 Ctx.Now 为当前函数节点（Prologue 需要遍历函数体设置变量偏移）
	savedNow := c.Ctx.Now
	c.Ctx.Now = node

	// GC ret 临时对象 scratch 槽：Prologue 之前按本函数 LLR 结果预留。
	// 每个 return 节点最多同时持有 len(RetFrees) 个临时对象。
	retCap := 0
	if llr := gc.LLRResults[c.currentFuncKey]; llr != nil {
		retCap = llr.RetScratchSlots
	}

	hasExitCleanup := funcBlock.Name.String() != "main" && alias == ""
	c.Ctx.ActiveCalleeSaves = nil
	fullCS := c.Ctx.Arch.CalleeSaveRegs()
	header := code

	compileOnce := func() string {
		c.Ctx.Reg.Reset()
		c.Ctx.RetScratchBase = 0
		c.Ctx.RetScratchUsed = 0
		c.Ctx.RetScratchCap = retCap
		c.Ctx.Now = node
		body := c.Ctx.Arch.Prologue(funcBlock)
		if hasExitCleanup {
			body += c.emitGCZeroExitSlots(funcBlock, node)
		}
		body += c.Compile(c.Ctx.Now)
		cleanup := ""
		if hasExitCleanup {
			cleanup = c.emitGCFrees(funcBlock, node)
		}
		body += c.Ctx.Arch.Epilogue(funcBlock, cleanup)
		return body
	}

	body := compileOnce()
	usedCS := make([]string, 0, len(fullCS))
	for _, r := range fullCS {
		reg := c.Ctx.Reg.FindByName(r)
		if (reg != nil && reg.EverUsed) || strings.Contains(body, r) {
			usedCS = append(usedCS, r)
		}
	}
	if len(usedCS) != len(fullCS) {
		c.Ctx.ActiveCalleeSaves = usedCS
		body = compileOnce()
	}
	c.Ctx.ActiveCalleeSaves = nil
	code = header + body

	// 恢复 Ctx.Now
	c.Ctx.Now = savedNow

	// 减少缩进
	utils.Count--
	code += utils.Format("; ======函数完毕=======\n\n")

	// 清理寄存器分配数据
	c.Ctx.Reg.Reset()

	return
}

func pr(block *parser.Node, tabnum int) {
	if block.Ignore {
		return
	}
	fmt.Println(strings.Repeat("\t", tabnum), reflect.TypeOf(block.Value), block.Value)
	for _, k := range block.Children {
		pr(k, tabnum+1)
	}
}

// exitSlot 函数出口释放计划里一个可落地的局部槽。
type exitSlot struct {
	name string
	off  int
}

// resolveExitSlots 把 LLR 的出口释放条目解析成“变量名 + 栈偏移”。
// heap-ptr 孤儿用 site 匹配绑定名；找不到槽的条目跳过（未分配/被豁免）。
// 出口释放与入口清零必须用同一份解析，否则会清一个槽、释放另一个槽。
func (c *Compiler) resolveExitSlots(llr *gc.LLRResult, node *parser.Node) []exitSlot {
	var slots []exitSlot
	for _, fr := range llr.Frees {
		name := fr.VarName
		if fr.Type == "heap-ptr" {
			found := false
			for _, obj := range llr.Objects {
				if obj.FrameOwn && obj.Site == fr.VarName && obj.Name != "" {
					name = obj.Name
					found = true
					break
				}
			}
			if !found {
				continue
			}
		}
		off := findLocalVarOffset(node, name)
		if off == -1 {
			continue
		}
		slots = append(slots, exitSlot{name: name, off: off})
	}
	return slots
}

// emitGCZeroExitSlots 在函数入口把出口释放计划读到的槽清零。
// 显式 ret 可能发生在变量初始化之前（if c { ret 0 }; var x = new(T)），
// 出口释放若读到未初始化的栈垃圾就会 free 野指针。入口清零是廉价的
// 全路径保险：freeSlot 见 0 直接跳过。
func (c *Compiler) emitGCZeroExitSlots(funcBlock *parser.FuncBlock, node *parser.Node) string {
	llr := gc.LLRResults[c.currentFuncKey]
	if llr == nil || len(llr.Frees) == 0 {
		return ""
	}
	is64 := c.Ctx.Arch.PointerSize() == 8
	slot := "QWORD"
	base := "rbp"
	if !is64 {
		slot = "DWORD"
		base = "ebp"
	}
	var code string
	seen := map[int]bool{}
	for _, s := range c.resolveExitSlots(llr, node) {
		if seen[s.off] {
			continue
		}
		seen[s.off] = true
		code += utils.Format("mov " + slot + " [" + base + strconv.Itoa(s.off) + "], 0; gc: zero exit slot " + s.name)
	}
	return code
}

func (c *Compiler) findLocalVarType(funcBlock *parser.FuncBlock, node *parser.Node, varName string) typeSys.Type {
	for _, ag := range funcBlock.Args {
		if ag.Name != nil && ag.Name.First() == varName {
			return ag.Type
		}
	}
	var found typeSys.Type
	var walk func(n *parser.Node)
	walk = func(n *parser.Node) {
		if n == nil || found != nil {
			return
		}
		if vb, ok := n.Value.(*parser.VarBlock); ok && vb.IsDefine && vb.Type != nil && vb.Name != nil && vb.Name.First() == varName {
			found = vb.Type
			return
		}
		for _, ch := range n.Children { walk(ch) }
	}
	walk(node)
	return found
}

func (c *Compiler) structTypeOf(t typeSys.Type) *typeSys.StructType {
	if t == nil { return nil }
	if st, ok := t.(*typeSys.StructType); ok { return st }
	if t.IsPointer() {
		if st, ok := t.Elem().(*typeSys.StructType); ok { return st }
	}
	return nil
}

func gcDropLabel(t typeSys.Type) string {
	if t == nil { return "" }
	name := t.Type()
	// sanitize
	var b strings.Builder
	b.WriteString("__gc_drop__")
	for _, r := range name {
		if (r >= 'a' && r <= 'z') || (r >= 'A' && r <= 'Z') || (r >= '0' && r <= '9') || r == '_' {
			b.WriteRune(r)
		} else {
			b.WriteByte('_')
		}
	}
	return b.String()
}

func owningPtrElemStruct(t typeSys.Type) *typeSys.StructType {
	if t == nil || !t.IsPointer() { return nil }
	el := t.Elem()
	st, ok := el.(*typeSys.StructType)
	if !ok { return nil }
	return st
}

func owningSliceElemStruct(t typeSys.Type) *typeSys.StructType {
	lt, ok := t.(*typeSys.ListType)
	if !ok { return nil }
	el := lt.Elem()
	if el == nil || !el.IsPointer() { return nil }
	st, ok := el.Elem().(*typeSys.StructType)
	if !ok { return nil }
	return st
}

func isStringType(t typeSys.Type) bool {
	return t != nil && t.Kind() == "string"
}
func isSliceOfString(t typeSys.Type) bool {
	lt, ok := t.(*typeSys.ListType)
	return ok && lt != nil && isStringType(lt.Elem())
}

func structNeedsDeepDrop(st *typeSys.StructType) bool {
	if st == nil { return false }
	if gc.IsFieldAliasStruct(st.TypeName) { return false }
	st.Layout()
	for _, f := range st.Fields() {
		if f.Type == nil { continue }
		if isStringType(f.Type) { return true }
		if isSliceOfString(f.Type) { return true }
		if _, ok := f.Type.(*typeSys.InterfaceType); ok { return true }
		if owningPtrElemStruct(f.Type) != nil { return true }
		if owningSliceElemStruct(f.Type) != nil { return true }
		// nested inline struct value with owning fields
		if fst, ok := f.Type.(*typeSys.StructType); ok && structNeedsDeepDrop(fst) { return true }
	}
	return false
}

func (c *Compiler) dropLabelForVar(funcBlock *parser.FuncBlock, node *parser.Node, varName string) string {
	t := c.findLocalVarType(funcBlock, node, varName)
	st := owningPtrElemStruct(t)
	if st == nil { return "" }
	if !structNeedsDeepDrop(st) { return "" }
	// 若有逃逸字段被标记 poisoned，不能整体 deep drop（会误释放逃逸字段）。
	if llr := gc.LLRResults[c.currentFuncKey]; llr != nil && llr.PoisonedFields != nil {
		st.Layout()
		for _, f := range st.Fields() {
			if llr.PoisonedFields[varName+"."+f.Name] {
				return ""
			}
		}
	}
	return c.ensureDropFunc(st)
}

func (c *Compiler) dropLabelForField(funcBlock *parser.FuncBlock, node *parser.Node, varName, fieldName string) string {
	t := c.findLocalVarType(funcBlock, node, varName)
	st := c.structTypeOf(t)
	if st == nil { return "" }
	st.Layout()
	f := st.Field(fieldName)
	if f == nil || f.Type == nil { return "" }
	fst := owningPtrElemStruct(f.Type)
	if fst == nil { return "" }
	if !structNeedsDeepDrop(fst) { return "" }
	return c.ensureDropFunc(fst)
}

func (c *Compiler) ensureDropFunc(st *typeSys.StructType) string {
	if st == nil { return "" }
	label := gcDropLabel(st)
	if label == "" { return "" }
	if c.dropFuncs == nil { c.dropFuncs = map[string]bool{} }
	if c.dropFuncs[label] { return label }
	c.dropFuncs[label] = true // mark before emit to break recursion
	c.emitDropFunc(st, label)
	return label
}

func (c *Compiler) emitDropFunc(st *typeSys.StructType, label string) {
	st.Layout()
	if gc.IsFieldAliasStruct(st.TypeName) {
		// alias-unsafe: shallow free only
		is64 := c.Ctx.Arch.PointerSize() == 8
		freeNameParts := []parser.NamePart{{Name: "std_memory", IsPkgPath: true}, {Name: "free"}}
		freeFunc := &parser.FuncBlock{Name: parser.Name(freeNameParts), Args: []*parser.ArgBlock{{Type: typeSys.GetSystemType("ptr")}}}
		var s strings.Builder
		s.WriteString("\nsection .text." + label + " progbits alloc exec nowrite align=16\n")
		s.WriteString(label + ":\n")
		if is64 {
			s.WriteString("    test rdi, rdi\n    jz " + label + "_done\n    jmp " + freeFunc.MangledName() + "\n")
		} else {
			s.WriteString("    push ebp\n    mov ebp, esp\n    mov eax, [ebp+8]\n    test eax, eax\n    jz " + label + "_done\n    push eax\n    call " + freeFunc.MangledName() + "\n    add esp, 4\n")
		}
		s.WriteString(label + "_done:\n")
		if !is64 { s.WriteString("    leave\n") }
		s.WriteString("    ret\n")
		c.dropDefs.WriteString(s.String())
		return
	}
	is64 := c.Ctx.Arch.PointerSize() == 8
	ptrSz := c.Ctx.Arch.PointerSize()
	base := "rbp"
	sp := "rsp"
	acc := "rax"
	arg0 := "rdi"
	rObj := "rbx" // callee-saved
	rTmp := "r12" // callee-saved
	slot := "QWORD"
	if !is64 { base="ebp"; sp="esp"; acc="eax"; arg0="edi"; rObj="ebx"; rTmp="esi"; slot="DWORD" }
	// On x86, esi is callee-saved in cdecl? esi/edi/ebx are callee-saved. Yes.
	// We need 2 callee-saved regs: rObj=p, rTmp=field value.
	var s strings.Builder
	s.WriteString("\nsection .text." + label + " progbits alloc exec nowrite align=16\n")
	s.WriteString(label + ":\n")
	s.WriteString("    push " + base + "\n")
	s.WriteString("    mov " + base + ", " + sp + "\n")
	s.WriteString("    push " + rObj + "\n")
	s.WriteString("    push " + rTmp + "\n")
	if is64 {
		s.WriteString("    mov " + rObj + ", " + arg0 + "\n")
	} else {
		s.WriteString("    mov " + rObj + ", [" + base + "+8]\n")
	}
	s.WriteString("    test " + rObj + ", " + rObj + "\n")
	s.WriteString("    jz " + label + "_done\n")
	s.WriteString("    call std_memory_dropInc\n")

	freeNameParts := []parser.NamePart{{Name: "std_memory", IsPkgPath: true}, {Name: "free"}}
	freeFunc := &parser.FuncBlock{Name: parser.Name(freeNameParts), Args: []*parser.ArgBlock{{Type: typeSys.GetSystemType("ptr")}}}
	freeMangled := freeFunc.MangledName()

	for _, f := range st.Fields() {
		if f.Type == nil { continue }
		// string field: do NOT free backing buffer in type-based drop.
		// Strings may be views/slices into another buffer (e.g. Token.Value into Lexer.Text);
		// freeing a view frees the shared buffer (UAF). Variable-level LLR frees and
		// FIELD_FREE handle owned strings; struct drop only clears the slots.
		if isStringType(f.Type) {
			s.WriteString("    ; drop string field " + f.Name + " (view-safe: no free)\n")
			s.WriteString("    mov " + slot + " [" + rObj + "+" + strconv.Itoa(f.Offset) + "], 0\n")
			s.WriteString("    mov " + slot + " [" + rObj + "+" + strconv.Itoa(f.Offset+ptrSz) + "], 0\n")
			s.WriteString("    mov " + slot + " [" + rObj + "+" + strconv.Itoa(f.Offset+2*ptrSz) + "], 0\n")
			continue
		}
		// []string: free each string buffer, then free slice buffer
		if isSliceOfString(f.Type) {
			s.WriteString("    ; drop []string field " + f.Name + "\n")
			s.WriteString("    mov " + acc + ", " + slot + " [" + rObj + "+" + strconv.Itoa(f.Offset) + "]\n")
			s.WriteString("    test " + acc + ", " + acc + "\n")
			s.WriteString("    jz " + label + "_f_" + f.Name + "_end\n")
			s.WriteString("    push " + acc + "\n") // data
			s.WriteString("    mov " + acc + ", " + slot + " [" + rObj + "+" + strconv.Itoa(f.Offset+ptrSz) + "]\n") // len
			s.WriteString("    push " + acc + "\n")
			s.WriteString("    mov " + slot + " [" + rObj + "+" + strconv.Itoa(f.Offset) + "], 0\n")
			s.WriteString("    mov " + slot + " [" + rObj + "+" + strconv.Itoa(f.Offset+ptrSz) + "], 0\n")
			s.WriteString("    mov " + slot + " [" + rObj + "+" + strconv.Itoa(f.Offset+2*ptrSz) + "], 0\n")
			s.WriteString(label + "_f_" + f.Name + "_sloop:\n")
			s.WriteString("    mov " + acc + ", [" + sp + "]\n")
			s.WriteString("    test " + acc + ", " + acc + "\n")
			s.WriteString("    jz " + label + "_f_" + f.Name + "_sloop_end\n")
			s.WriteString("    dec " + slot + " [" + sp + "]\n")
			s.WriteString("    mov " + acc + ", [" + sp + "]\n")
			s.WriteString("    imul " + acc + ", " + strconv.Itoa(ptrSz*3) + "\n") // string elem = 3*ptrSz
			s.WriteString("    add " + acc + ", [" + sp + "+" + strconv.Itoa(ptrSz) + "]\n")
			s.WriteString("    mov " + acc + ", " + slot + " [" + acc + "]\n") // str.data
			s.WriteString("    test " + acc + ", " + acc + "\n")
			s.WriteString("    jz " + label + "_f_" + f.Name + "_sloop\n")
			if is64 {
				s.WriteString("    mov rdi, " + acc + "\n")
				s.WriteString("    call " + freeMangled + "\n")
			} else {
				s.WriteString("    push " + acc + "\n")
				s.WriteString("    call " + freeMangled + "\n")
				s.WriteString("    add " + sp + ", 4\n")
			}
			s.WriteString("    jmp " + label + "_f_" + f.Name + "_sloop\n")
			s.WriteString(label + "_f_" + f.Name + "_sloop_end:\n")
			s.WriteString("    add " + sp + ", " + strconv.Itoa(ptrSz) + "\n")
			s.WriteString("    pop " + acc + "\n")
			if is64 {
				s.WriteString("    mov rdi, " + acc + "\n")
				s.WriteString("    call " + freeMangled + "\n")
			} else {
				s.WriteString("    push " + acc + "\n")
				s.WriteString("    call " + freeMangled + "\n")
				s.WriteString("    add " + sp + ", 4\n")
			}
			s.WriteString(label + "_f_" + f.Name + "_end:\n")
			continue
		}
		// interface field: {vtable_ptr, data_ptr} - call vtable[0] drop_fn(data_ptr)
		if _, ok := f.Type.(*typeSys.InterfaceType); ok {
			s.WriteString("    ; drop interface field " + f.Name + "\n")
			s.WriteString("    mov " + rTmp + ", " + slot + " [" + rObj + "+" + strconv.Itoa(f.Offset) + "]\n") // vtable or mis-stored data
			s.WriteString("    mov " + acc + ", " + slot + " [" + rObj + "+" + strconv.Itoa(f.Offset+ptrSz) + "]\n") // data
			s.WriteString("    mov " + slot + " [" + rObj + "+" + strconv.Itoa(f.Offset) + "], 0\n")
			s.WriteString("    mov " + slot + " [" + rObj + "+" + strconv.Itoa(f.Offset+ptrSz) + "], 0\n")
			s.WriteString("    test " + acc + ", " + acc + "\n")
			s.WriteString("    jnz " + label + "_f_" + f.Name + "_has_data\n")
			// data==0, vtable!=0: malformed box (struct-literal stored data in slot0)
			s.WriteString("    test " + rTmp + ", " + rTmp + "\n")
			s.WriteString("    jz " + label + "_f_" + f.Name + "_end\n")
			if is64 {
				s.WriteString("    mov rdi, " + rTmp + "\n")
				s.WriteString("    call std_memory_isTrackedAll\n")
				s.WriteString("    test rax, rax\n")
				s.WriteString("    jz " + label + "_f_" + f.Name + "_end\n")
				s.WriteString("    mov rdi, " + rTmp + "\n")
				s.WriteString("    call " + freeMangled + "\n")
			} else {
				s.WriteString("    push " + rTmp + "\n")
				s.WriteString("    call std_memory_isTrackedAll\n")
				s.WriteString("    add " + sp + ", 4\n")
				s.WriteString("    test eax, eax\n")
				s.WriteString("    jz " + label + "_f_" + f.Name + "_end\n")
				s.WriteString("    push " + rTmp + "\n")
				s.WriteString("    call " + freeMangled + "\n")
				s.WriteString("    add " + sp + ", 4\n")
			}
			s.WriteString("    jmp " + label + "_f_" + f.Name + "_end\n")
			s.WriteString(label + "_f_" + f.Name + "_has_data:\n")
			s.WriteString("    test " + rTmp + ", " + rTmp + "\n")
			s.WriteString("    jz " + label + "_f_" + f.Name + "_free_only\n")
			if is64 {
				s.WriteString("    mov rdi, " + rTmp + "\n")
				s.WriteString("    call std_memory_isTrackedAll\n")
				s.WriteString("    test rax, rax\n")
				s.WriteString("    jnz " + label + "_f_" + f.Name + "_free_only\n")
			} else {
				s.WriteString("    push " + rTmp + "\n")
				s.WriteString("    call std_memory_isTrackedAll\n")
				s.WriteString("    add " + sp + ", 4\n")
				s.WriteString("    test eax, eax\n")
				s.WriteString("    jnz " + label + "_f_" + f.Name + "_free_only\n")
			}
			s.WriteString("    mov " + rTmp + ", " + slot + " [" + rTmp + "]\n") // drop_fn from vtable slot 0
			s.WriteString("    test " + rTmp + ", " + rTmp + "\n")
			s.WriteString("    jz " + label + "_f_" + f.Name + "_free_only\n")
			if is64 {
				s.WriteString("    mov rdi, " + acc + "\n")
				s.WriteString("    call " + rTmp + "\n")
				s.WriteString("    mov rdi, " + rObj + "\n")
				s.WriteString("    call std_memory_isTrackedAll\n")
				s.WriteString("    test rax, rax\n")
				s.WriteString("    jz " + label + "_done\n")
				s.WriteString("    jmp " + label + "_f_" + f.Name + "_end\n")
			} else {
				s.WriteString("    push " + acc + "\n")
				s.WriteString("    call " + rTmp + "\n")
				s.WriteString("    add " + sp + ", 4\n")
				s.WriteString("    push " + rObj + "\n")
				s.WriteString("    call std_memory_isTrackedAll\n")
				s.WriteString("    add " + sp + ", 4\n")
				s.WriteString("    test eax, eax\n")
				s.WriteString("    jz " + label + "_done\n")
				s.WriteString("    jmp " + label + "_f_" + f.Name + "_end\n")
			}
			s.WriteString(label + "_f_" + f.Name + "_free_only:\n")
			if is64 {
				s.WriteString("    mov rdi, " + acc + "\n")
				s.WriteString("    call " + freeMangled + "\n")
			} else {
				s.WriteString("    push " + acc + "\n")
				s.WriteString("    call " + freeMangled + "\n")
				s.WriteString("    add " + sp + ", 4\n")
			}
			s.WriteString(label + "_f_" + f.Name + "_end:\n")
			continue
		}
		// owning *Struct field: recursive drop + free
		if fst := owningPtrElemStruct(f.Type); fst != nil {
			child := c.ensureDropFunc(fst)
			if child == "" { continue }
			s.WriteString("    ; drop field " + f.Name + "\n")
			s.WriteString("    mov " + rTmp + ", " + slot + " [" + rObj + "+" + strconv.Itoa(f.Offset) + "]\n")
			s.WriteString("    mov " + slot + " [" + rObj + "+" + strconv.Itoa(f.Offset) + "], 0\n")
			s.WriteString("    test " + rTmp + ", " + rTmp + "\n")
			s.WriteString("    jz " + label + "_f_" + f.Name + "_end\n")
			if is64 {
				s.WriteString("    mov " + arg0 + ", " + rTmp + "\n")
				s.WriteString("    call " + child + "\n")
				s.WriteString("    mov rdi, " + rObj + "\n")
				s.WriteString("    call std_memory_isTrackedAll\n")
				s.WriteString("    test rax, rax\n")
				s.WriteString("    jz " + label + "_done\n")
			} else {
				s.WriteString("    push " + rTmp + "\n")
				s.WriteString("    call " + child + "\n")
				s.WriteString("    add " + sp + ", 4\n")
				s.WriteString("    push " + rObj + "\n")
				s.WriteString("    call std_memory_isTrackedAll\n")
				s.WriteString("    add " + sp + ", 4\n")
				s.WriteString("    test eax, eax\n")
				s.WriteString("    jz " + label + "_done\n")
			}
			s.WriteString(label + "_f_" + f.Name + "_end:\n")
			continue
		}
		// slice of *Struct: drop each element, then free buffer
		if est := owningSliceElemStruct(f.Type); est != nil {
			child := c.ensureDropFunc(est)
			if child == "" { continue }
			// slice layout: data@0,len@ptrSz,cap@2*ptrSz
			s.WriteString("    ; drop slice field " + f.Name + "\n")
			s.WriteString("    mov " + acc + ", " + slot + " [" + rObj + "+" + strconv.Itoa(f.Offset) + "]\n") // data
			s.WriteString("    test " + acc + ", " + acc + "\n")
			s.WriteString("    jz " + label + "_f_" + f.Name + "_end\n")
			// save data ptr and len in stack slots
			s.WriteString("    push " + acc + "\n") // data
			s.WriteString("    mov " + acc + ", " + slot + " [" + rObj + "+" + strconv.Itoa(f.Offset+ptrSz) + "]\n") // len
			s.WriteString("    push " + acc + "\n") // len
			// null struct slice fields before recursing to break cycles
			s.WriteString("    mov " + slot + " [" + rObj + "+" + strconv.Itoa(f.Offset) + "], 0\n")
			s.WriteString("    mov " + slot + " [" + rObj + "+" + strconv.Itoa(f.Offset+ptrSz) + "], 0\n")
			s.WriteString("    mov " + slot + " [" + rObj + "+" + strconv.Itoa(f.Offset+2*ptrSz) + "], 0\n")
			s.WriteString(label + "_f_" + f.Name + "_loop:\n")
			s.WriteString("    mov " + acc + ", [" + sp + "]\n") // len
			s.WriteString("    test " + acc + ", " + acc + "\n")
			s.WriteString("    jz " + label + "_f_" + f.Name + "_loop_end\n")
			s.WriteString("    dec " + slot + " [" + sp + "]\n")
			s.WriteString("    mov " + acc + ", [" + sp + "]\n") // new len = index
			s.WriteString("    imul " + acc + ", " + strconv.Itoa(ptrSz) + "\n")
			s.WriteString("    add " + acc + ", [" + sp + "+" + strconv.Itoa(ptrSz) + "]\n") // &data[i]
			s.WriteString("    mov " + acc + ", " + slot + " [" + acc + "]\n") // elem
			s.WriteString("    test " + acc + ", " + acc + "\n")
			s.WriteString("    jz " + label + "_f_" + f.Name + "_loop\n")
			if is64 {
				s.WriteString("    push rdi\n")
				s.WriteString("    mov rdi, " + acc + "\n")
				s.WriteString("    call " + child + "\n")
				s.WriteString("    pop rdi\n")
				s.WriteString("    mov rdi, " + rObj + "\n")
				s.WriteString("    call std_memory_isTrackedAll\n")
				s.WriteString("    test rax, rax\n")
				s.WriteString("    jz " + label + "_f_" + f.Name + "_self_freed\n")
			} else {
				s.WriteString("    push " + acc + "\n")
				s.WriteString("    call " + child + "\n")
				s.WriteString("    add " + sp + ", 4\n")
				s.WriteString("    push " + rObj + "\n")
				s.WriteString("    call std_memory_isTrackedAll\n")
				s.WriteString("    add " + sp + ", 4\n")
				s.WriteString("    test eax, eax\n")
				s.WriteString("    jz " + label + "_f_" + f.Name + "_self_freed\n")
			}
			s.WriteString("    jmp " + label + "_f_" + f.Name + "_loop\n")
			s.WriteString(label + "_f_" + f.Name + "_self_freed:\n")
			s.WriteString("    add " + sp + ", " + strconv.Itoa(ptrSz) + "\n") // pop len
			s.WriteString("    pop " + acc + "\n") // data
			if is64 {
				s.WriteString("    mov rdi, " + acc + "\n")
				s.WriteString("    call " + freeMangled + "\n")
			} else {
				s.WriteString("    push " + acc + "\n")
				s.WriteString("    call " + freeMangled + "\n")
				s.WriteString("    add " + sp + ", 4\n")
			}
			s.WriteString("    jmp " + label + "_done\n")
			s.WriteString(label + "_f_" + f.Name + "_loop_end:\n")
			s.WriteString("    add " + sp + ", " + strconv.Itoa(ptrSz) + "\n") // pop len
			s.WriteString("    pop " + acc + "\n") // data
			if is64 {
				s.WriteString("    mov rdi, " + acc + "\n")
				s.WriteString("    call " + freeMangled + "\n")
				// rbx may have been freed by cycle re-entry; skip writes if not tracked
				s.WriteString("    mov rdi, " + rObj + "\n")
				s.WriteString("    call std_memory_isTrackedAll\n")
				s.WriteString("    test rax, rax\n")
				s.WriteString("    jz " + label + "_f_" + f.Name + "_end\n")
			} else {
				s.WriteString("    push " + acc + "\n")
				s.WriteString("    call " + freeMangled + "\n")
				s.WriteString("    add " + sp + ", 4\n")
				s.WriteString("    push " + rObj + "\n")
				s.WriteString("    call std_memory_isTrackedAll\n")
				s.WriteString("    add " + sp + ", 4\n")
				s.WriteString("    test eax, eax\n")
				s.WriteString("    jz " + label + "_f_" + f.Name + "_end\n")
			}
			s.WriteString("    mov " + slot + " [" + rObj + "+" + strconv.Itoa(f.Offset) + "], 0\n")
			s.WriteString("    mov " + slot + " [" + rObj + "+" + strconv.Itoa(f.Offset+ptrSz) + "], 0\n")
			s.WriteString("    mov " + slot + " [" + rObj + "+" + strconv.Itoa(f.Offset+2*ptrSz) + "], 0\n")
			s.WriteString(label + "_f_" + f.Name + "_end:\n")
			continue
		}
	}

	// free self
	if is64 {
		s.WriteString("    mov rdi, " + rObj + "\n")
		s.WriteString("    call " + freeMangled + "\n")
	} else {
		s.WriteString("    push " + rObj + "\n")
		s.WriteString("    call " + freeMangled + "\n")
		s.WriteString("    add " + sp + ", 4\n")
	}
	s.WriteString(label + "_done:\n")
	s.WriteString("    pop " + rTmp + "\n")
	s.WriteString("    pop " + rObj + "\n")
	s.WriteString("    leave\n")
	s.WriteString("    ret\n")
	c.dropDefs.WriteString(s.String())
}

// emitGCFrees 生成函数出口的 GC 释放序列（Phase 3 代码生成）。
// 查询 gc.LLRResults 中该函数的 LLR 分析结果，把每个帧内拥有变量的栈槽
// 指针交给 memory.free 释放。无结果时跳过。
// 调用方必须把它放在 func_end_<name>: 之后、清栈之前（见 Arch.Epilogue）。
func (c *Compiler) emitGCFrees(funcBlock *parser.FuncBlock, node *parser.Node) string {
	llr := gc.LLRResults[c.currentFuncKey]
	if llr == nil || len(llr.Frees) == 0 && len(llr.FieldFrees) == 0 {
		return ""
	}
	is64 := c.Ctx.Arch.PointerSize() == 8
	slot := "QWORD"
	base := "rbp"
	if !is64 {
		slot = "DWORD"
		base = "ebp"
	}
	// 构建 memory.free / memory.freeSlot 的 CallBlock
	freeNameParts := []parser.NamePart{{Name: "std_memory", IsPkgPath: true}, {Name: "free"}}
	freeFunc := &parser.FuncBlock{
		Name: parser.Name(freeNameParts),
		Args: []*parser.ArgBlock{{Type: typeSys.GetSystemType("ptr")}},
	}
	freeCall := &parser.CallBlock{
		Name: freeFunc.Name,
		Func: freeFunc,
		Args: []*parser.ArgBlock{{Type: typeSys.GetSystemType("ptr")}},
	}
	slotNameParts := []parser.NamePart{{Name: "std_memory", IsPkgPath: true}, {Name: "freeSlot"}}
	slotFunc := &parser.FuncBlock{
		Name: parser.Name(slotNameParts),
		Args: []*parser.ArgBlock{{Type: typeSys.GetSystemType("ptr")}},
	}
	slotCall := &parser.CallBlock{
		Name: slotFunc.Name,
		Func: slotFunc,
		Args: []*parser.ArgBlock{{Type: typeSys.GetSystemType("ptr")}},
	}
	var code string

	// 字段级级联释放：父对象若将被 deep-drop，则跳过（drop 已递归处理）。
	deepDropped := map[string]bool{}
	for _, s := range c.resolveExitSlots(llr, node) {
		if c.dropLabelForVar(funcBlock, node, s.name) != "" {
			deepDropped[s.name] = true
		}
	}
	for _, ff := range llr.FieldFrees {
		if deepDropped[ff.VarName] { continue }
		if llr.PoisonedFields != nil && llr.PoisonedFields[ff.VarName+"."+ff.FieldName] { continue }
		off := findLocalVarOffset(node, ff.VarName)
		if off == -1 { continue }
		fieldOff := c.findStructFieldOffset(funcBlock, node, ff.VarName, ff.FieldName)
		if fieldOff == -1 { continue }
		code += utils.Format("; gc: free field " + ff.VarName + "." + ff.FieldName)
		tmpReg := c.Ctx.Arch.ReturnReg()
		code += utils.Format("mov " + tmpReg + ", " + slot + " [" + base + strconv.Itoa(off) + "]")
		skipLabel := c.nextCondLabel("gc_field_skip")
		code += utils.Format("test " + tmpReg + ", " + tmpReg)
		code += utils.Format("jz " + skipLabel)
		if fieldOff > 0 { code += utils.Format("add " + tmpReg + ", " + strconv.Itoa(fieldOff)) }
		code += utils.Format("mov " + tmpReg + ", " + c.Ctx.Arch.LengthName(c.Ctx.Arch.PointerSize()) + " [" + tmpReg + "]")
		// 若字段是需要 deep-drop 的 *Struct，用 drop；否则 shallow free
		if fDrop := c.dropLabelForField(funcBlock, node, ff.VarName, ff.FieldName); fDrop != "" {
			skip2 := c.nextCondLabel("gc_field_drop_skip")
			code += utils.Format("test " + tmpReg + ", " + tmpReg)
			code += utils.Format("jz " + skip2)
			if is64 {
				code += utils.Format("mov RDI, " + tmpReg)
				code += utils.Format("call " + fDrop)
			} else {
				code += utils.Format("push " + tmpReg)
				code += utils.Format("call " + fDrop)
				code += utils.Format("add esp, 4")
			}
			code += utils.Format(skip2 + ":")
		} else if is64 {
			code += utils.Format("mov RDI, " + tmpReg)
			code += utils.Format("call " + freeFunc.MangledName())
		} else {
			code += utils.Format("push " + tmpReg)
			code += c.Ctx.Arch.Call(freeCall)
		}
		code += utils.Format(skipLabel + ":")
	}

	// 顶层变量释放：优先使用 deep drop（自动析构），否则 freeSlot(&slot)。
	for _, s := range c.resolveExitSlots(llr, node) {
		code += utils.Format("; gc: free " + s.name)
		if dropLabel := c.dropLabelForVar(funcBlock, node, s.name); dropLabel != "" {
			if is64 {
				code += utils.Format("mov RDI, " + slot + " [" + base + strconv.Itoa(s.off) + "]")
				code += utils.Format("test RDI, RDI")
				skip := c.nextCondLabel("gc_drop_skip")
				code += utils.Format("jz " + skip)
				code += utils.Format("call " + dropLabel)
				code += utils.Format("mov " + slot + " [" + base + strconv.Itoa(s.off) + "], 0")
				code += utils.Format(skip + ":")
			} else {
				code += utils.Format("mov eax, " + slot + " [" + base + strconv.Itoa(s.off) + "]")
				code += utils.Format("test eax, eax")
				skip := c.nextCondLabel("gc_drop_skip")
				code += utils.Format("jz " + skip)
				code += utils.Format("push eax")
				code += utils.Format("call " + dropLabel)
				code += utils.Format("add esp, 4")
				code += utils.Format("mov " + slot + " [" + base + strconv.Itoa(s.off) + "], 0")
				code += utils.Format(skip + ":")
			}
		} else if is64 {
			code += utils.Format("lea RDI, [" + base + strconv.Itoa(s.off) + "]")
			code += utils.Format("call " + slotFunc.MangledName())
		} else {
			code += utils.Format("lea eax, [" + base + strconv.Itoa(s.off) + "]")
			code += utils.Format("push eax")
			code += c.Ctx.Arch.Call(slotCall)
		}
	}
	return code
}

// emitBlockFrees 生成指定块节点的块级 GC 释放序列。
func (c *Compiler) emitBlockFrees(blockNode *parser.Node) string {
	llr := gc.LLRResults[c.currentFuncKey]
	if llr == nil || llr.BlockFreesMap == nil {
		return ""
	}
	return c.emitSlotFrees(blockNode, llr.BlockFreesMap[blockNode], "block free")
}

// blockFreesOf 返回指定块的块级释放计划（无结果时返回 nil）。
func (c *Compiler) blockFreesOf(blockNode *parser.Node) []gc.LLRFree {
	llr := gc.LLRResults[c.currentFuncKey]
	if llr == nil || llr.BlockFreesMap == nil {
		return nil
	}
	return llr.BlockFreesMap[blockNode]
}

// emitLoopExitFrees 生成循环出口的块局部变量释放序列（for_end 之后）。
func (c *Compiler) emitLoopExitFrees(loopNode *parser.Node) string {
	llr := gc.LLRResults[c.currentFuncKey]
	if llr == nil || llr.LoopExitFrees == nil {
		return ""
	}
	return c.emitSlotFrees(loopNode, llr.LoopExitFrees[loopNode], "loop exit free")
}

// emitGCZeroSlots 在进入分支/循环前把该块将释放的局部槽清零。
// 块尾/循环出口的 freeSlot 可能在没有执行过声明语句的路径上运行（例如
// if 条件为假、for 零次迭代、break 提前跳出），未清零的栈槽会被误当成指针。
func (c *Compiler) emitGCZeroSlots(blockNode *parser.Node, frees []gc.LLRFree) string {
	if len(frees) == 0 {
		return ""
	}
	is64 := c.Ctx.Arch.PointerSize() == 8
	slot := "QWORD"
	base := "rbp"
	if !is64 {
		slot = "DWORD"
		base = "ebp"
	}
	seen := map[int]bool{}
	var code string
	for _, fr := range frees {
		off := findBlockVarOffset(blockNode, fr.VarName)
		if off == -1 || seen[off] {
			continue
		}
		seen[off] = true
		code += utils.Format("mov " + slot + " [" + base + strconv.Itoa(off) + "], 0; gc: zero slot " + fr.VarName)
	}
	return code
}

// emitSlotFrees 按变量槽生成 freeSlot(&slot) 序列。
func (c *Compiler) emitSlotFrees(blockNode *parser.Node, frees []gc.LLRFree, tag string) string {
	if len(frees) == 0 {
		return ""
	}
	is64 := c.Ctx.Arch.PointerSize() == 8
	slot := "QWORD"
	base := "rbp"
	if !is64 {
		slot = "DWORD"
		base = "ebp"
	}
	nameParts := []parser.NamePart{{Name: "std_memory", IsPkgPath: true}, {Name: "freeSlot"}}
	freeFunc := &parser.FuncBlock{
		Name: parser.Name(nameParts),
		Args: []*parser.ArgBlock{{Type: typeSys.GetSystemType("ptr")}},
	}
	freeCall := &parser.CallBlock{
		Name: freeFunc.Name,
		Func: freeFunc,
		Args: []*parser.ArgBlock{{Type: typeSys.GetSystemType("ptr")}},
	}
	var code string
	seen := map[int]bool{}
	for _, fr := range frees {
		off := findBlockVarOffset(blockNode, fr.VarName)
		if off == -1 || seen[off] {
			continue
		}
		seen[off] = true
		code += utils.Format("; gc: " + tag + " " + fr.VarName)
		if dropLabel := c.dropLabelForVar(c.currentFuncBlock, blockNode, fr.VarName); dropLabel != "" {
			if is64 {
				code += utils.Format("mov RDI, " + slot + " [" + base + strconv.Itoa(off) + "]")
				code += utils.Format("test RDI, RDI")
				skip := c.nextCondLabel("gc_drop_skip")
				code += utils.Format("jz " + skip)
				code += utils.Format("call " + dropLabel)
				code += utils.Format("mov " + slot + " [" + base + strconv.Itoa(off) + "], 0")
				code += utils.Format(skip + ":")
			} else {
				code += utils.Format("mov eax, " + slot + " [" + base + strconv.Itoa(off) + "]")
				code += utils.Format("test eax, eax")
				skip := c.nextCondLabel("gc_drop_skip")
				code += utils.Format("jz " + skip)
				code += utils.Format("push eax")
				code += utils.Format("call " + dropLabel)
				code += utils.Format("add esp, 4")
				code += utils.Format("mov " + slot + " [" + base + strconv.Itoa(off) + "], 0")
				code += utils.Format(skip + ":")
			}
		} else if is64 {
			code += utils.Format("lea RDI, [" + base + strconv.Itoa(off) + "]")
			code += utils.Format("call " + freeFunc.MangledName())
		} else {
			code += utils.Format("lea eax, [" + base + strconv.Itoa(off) + "]")
			code += utils.Format("push eax")
			code += c.Ctx.Arch.Call(freeCall)
		}
	}
	return code
}

// scratchFreePlan 条件/增量清理点的 scratch 槽布局与释放代码。
// 槽位在 prepare 时登记到 RetScratchMap/RetScratchExprMap，表达式编译期间
// 捕获拥有型结果；清理代码由调用方插到条件/增量求值之后。
type scratchFreePlan struct {
	code     string
	keys     []*parser.CallBlock
	exprKeys []*parser.Expression
}

// prepareScratchFrees 为条件/增量表达式中的临时对象分配 scratch 槽并
// 生成 freeSlot 序列。槽位与 ret 清理复用（三类清理点不会同时求值）。
func (c *Compiler) prepareScratchFrees(frees []gc.LLRCondFree, tag string) scratchFreePlan {
	if len(frees) == 0 || c.Ctx.RetScratchBase == 0 {
		return scratchFreePlan{}
	}
	is64 := c.Ctx.Arch.PointerSize() == 8
	slotSize := 4
	base := "ebp"
	if is64 {
		slotSize = 8
		base = "rbp"
	}

	if c.Ctx.RetScratchMap == nil {
		c.Ctx.RetScratchMap = make(map[*parser.CallBlock]int)
	}
	if c.Ctx.RetScratchExprMap == nil {
		c.Ctx.RetScratchExprMap = make(map[*parser.Expression]int)
	}
	nameParts := []parser.NamePart{{Name: "std_memory", IsPkgPath: true}, {Name: "freeSlot"}}
	freeFunc := &parser.FuncBlock{
		Name: parser.Name(nameParts),
		Args: []*parser.ArgBlock{{Type: typeSys.GetSystemType("ptr")}},
	}
	freeCall := &parser.CallBlock{
		Name: freeFunc.Name,
		Func: freeFunc,
		Args: []*parser.ArgBlock{{Type: typeSys.GetSystemType("ptr")}},
	}

	var plan scratchFreePlan
	for i, f := range frees {
		off := c.Ctx.RetScratchBase + i*slotSize
		if f.Call != nil {
			c.Ctx.RetScratchMap[f.Call] = off
			plan.keys = append(plan.keys, f.Call)
		} else if f.Expr != nil {
			c.Ctx.RetScratchExprMap[f.Expr] = off
			plan.exprKeys = append(plan.exprKeys, f.Expr)
		} else {
			continue
		}
		plan.code += utils.Format("; gc: " + tag + " " + f.VarName)
		if is64 {
			plan.code += utils.Format("lea RDI, [" + base + strconv.Itoa(off) + "]")
			plan.code += utils.Format("call " + freeFunc.MangledName())
		} else {
			plan.code += utils.Format("lea eax, [" + base + strconv.Itoa(off) + "]")
			plan.code += utils.Format("push eax")
			plan.code += c.Ctx.Arch.Call(freeCall)
		}
	}
	return plan
}

// releaseScratchFrees 注销表达式编译期间登记的 scratch 捕获点。
func (c *Compiler) releaseScratchFrees(plan scratchFreePlan) {
	for _, call := range plan.keys {
		delete(c.Ctx.RetScratchMap, call)
	}
	for _, e := range plan.exprKeys {
		delete(c.Ctx.RetScratchExprMap, e)
	}
}

// 只匹配非全局的 IsDefine VarBlock 且 Offset 已分配（非 0）；未找到返回 -1。
// findBlockVarOffset 在指定块内查找局部变量槽偏移。
// 优先匹配该块的直接声明，避免内层同名变量遮蔽时错误命中内层槽；
// 找不到再退回递归搜索（兼容包装节点等结构）。
func findBlockVarOffset(blockNode *parser.Node, name string) int {
	if blockNode == nil {
		return -1
	}
	// 赋值节点本身携带目标变量槽偏移（非 IsDefine 也算）。
	if vb, ok := blockNode.Value.(*parser.VarBlock); ok && !vb.IsGlobal && vb.Offset != 0 &&
		vb.Name != nil && vb.Name.First() == name {
		return vb.Offset
	}
	// 简单赋值可能以 Expression.Var 形式出现。
	if exp, ok := blockNode.Value.(*parser.Expression); ok && exp.Var != nil {
		vb := exp.Var
		if !vb.IsGlobal && vb.Offset != 0 && vb.Name != nil && vb.Name.First() == name {
			return vb.Offset
		}
	}
	for _, ch := range blockNode.Children {
		if vb, ok := ch.Value.(*parser.VarBlock); ok && !vb.IsGlobal && vb.IsDefine &&
			vb.Offset != 0 && vb.Name != nil && vb.Name.First() == name {
			return vb.Offset
		}
	}
	// 回退：从函数根向下搜索定义（赋值节点自身可能未携带 Offset）。
	root := blockNode
	for root.Father != nil {
		root = root.Father
		if _, ok := root.Value.(*parser.FuncBlock); ok {
			break
		}
	}
	if off := findLocalVarOffset(root, name); off != -1 {
		return off
	}
	// 最后回退：向上查找任意携带 Offset 的同名 VarBlock（含赋值节点）。
	for p := blockNode.Father; p != nil; p = p.Father {
		if vb, ok := p.Value.(*parser.VarBlock); ok && !vb.IsGlobal && vb.Offset != 0 &&
			vb.Name != nil && vb.Name.First() == name {
			return vb.Offset
		}
		if exp, ok := p.Value.(*parser.Expression); ok && exp.Var != nil {
			vb := exp.Var
			if !vb.IsGlobal && vb.Offset != 0 && vb.Name != nil && vb.Name.First() == name {
				return vb.Offset
			}
		}
	}
	return -1
}

func findLocalVarOffset(node *parser.Node, name string) int {
	if node == nil {
		return -1
	}
	if vb, ok := node.Value.(*parser.VarBlock); ok && !vb.IsGlobal && vb.IsDefine &&
		vb.Offset != 0 && vb.Name != nil && vb.Name.First() == name {
		return vb.Offset
	}
	for _, ch := range node.Children {
		if off := findLocalVarOffset(ch, name); off != -1 {
			return off
		}
	}
	return -1
}

// findStructFieldOffset 查找 struct 字段在 struct 内的偏移量。
func (c *Compiler) findStructFieldOffset(funcBlock *parser.FuncBlock, node *parser.Node, varName, fieldName string) int {
	var structType *typeSys.StructType
	// 查找函数参数
	for _, ag := range funcBlock.Args {
		if ag.Name != nil && ag.Name.First() == varName {
			if st, ok := ag.Type.(*typeSys.StructType); ok {
				structType = st
			}
			if ag.Type != nil && ag.Type.IsPointer() {
				if st, ok := ag.Type.Elem().(*typeSys.StructType); ok {
					structType = st
				}
			}
			break
		}
	}
	// 查找函数体中的变量定义
	if structType == nil {
		var walk func(n *parser.Node)
		walk = func(n *parser.Node) {
			if n == nil || structType != nil {
				return
			}
			if vb, ok := n.Value.(*parser.VarBlock); ok && vb.IsDefine &&
				vb.Type != nil && vb.Name != nil && vb.Name.First() == varName {
				if st, ok := vb.Type.(*typeSys.StructType); ok {
					structType = st
				}
				if vb.Type.IsPointer() {
					if st, ok := vb.Type.Elem().(*typeSys.StructType); ok {
						structType = st
					}
				}
				return
			}
			for _, ch := range n.Children {
				walk(ch)
			}
		}
		walk(node)
	}
	if structType == nil {
		return -1
	}
	structType.Layout()
	field := structType.Field(fieldName)
	if field == nil {
		return -1
	}
	return field.Offset
}
