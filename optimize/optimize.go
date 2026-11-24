package optimize

import "cuteify/parser"

// Run 对 AST 执行中间层优化。应在 Check/包合并完成后、GC 分析/代码生成前调用。
// 采用多轮树分析遍历 + 布尔事实图传播，不构建 CFG。
func Run(root *parser.Node) {
	if root == nil {
		return
	}
	parser.RebuildBlockIndex(root)
	o := newOpt()
	// 多轮：常量折叠/分支裁剪可能暴露新机会
	for i := 0; i < 4; i++ {
		o.changed = false
		o.walkNode(root, nil)
		parser.RebuildBlockIndex(root)
		if !o.changed {
			break
		}
	}
}
