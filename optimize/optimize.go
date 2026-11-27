package optimize

import "cuteify/parser"

// Release 控制是否启用重型优化。Debug 模式下跳过优化器。
var Release bool

// Run 对 AST 执行中间层优化。应在 Check/包合并完成后、GC 分析/代码生成前调用。
// Debug 模式（Release=false）直接返回；Release 模式启用高级优化。
func Run(root *parser.Node) {
	if root == nil || !Release {
		return
	}
	parser.RebuildBlockIndex(root)
	o := newOpt()
	// 构建跨函数摘要（复用 GC 已有摘要 + 优化器求值摘要）
	o.analysis = BuildAnalysis(root)
	o.collectGlobalConsts(root)
	eng := newCTFE(o.analysis)
	// 不动点：CTFE/传播/折叠/内联/裁剪可能暴露新机会，直到无变化或达到安全上限
	for i := 0; i < 64; i++ {
		o.changed = false
		o.ctfeReplace(root, eng)
		o.tailRecursionElim(root)
		o.recursionToIteration(root)
		o.inlineSmallFuncs(root)
		o.constCopyPropagate(root)
		o.walkNode(root, nil)
		o.simplifyBoolAssignIf(root)
		o.removeNoopAssigns(root)
		o.eliminateDeadPureExprStmts(root)
		parser.RebuildBlockIndex(root)
		if !o.changed {
			break
		}
		// AST 发生变化，增量刷新跨函数摘要
		o.refreshAnalysis(root, eng)
	}
}
