package optimize

import "cuteify/parser"

// nodeTerminates 报告节点是否在正常控制流上必然终止（不落到后续兄弟节点）。
// 仅做结构化分析，不构建 CFG。
func nodeTerminates(n *parser.Node) bool {
	if n == nil {
		return false
	}
	switch v := n.Value.(type) {
	case *parser.ReturnBlock, *parser.BreakBlock, *parser.ContinueBlock, *parser.FallthroughBlock:
		return true
	case *parser.IfBlock:
		return ifTerminates(n, v)
	case *parser.SwitchBlock:
		return switchTerminates(n, v)
	case *parser.ForBlock:
		// for { ... } 无条件无break? 保守：仅识别 for true/无条件且 body 无 break 的情况很难；不处理
		return false
	}
	return false
}

// blockTerminates 报告子节点序列中是否存在必然终止点（且该点可达）。
func blockTerminates(children []*parser.Node) bool {
	for _, c := range children {
		if nodeTerminates(c) {
			return true
		}
	}
	return false
}

func ifTerminates(n *parser.Node, ib *parser.IfBlock) bool {
	if ib == nil || !ib.Else || ib.ElseBlock == nil {
		return false
	}
	thenTerm := blockTerminates(n.Children)
	elseTerm := elseBranchTerminates(ib.ElseBlock)
	return thenTerm && elseTerm
}

func elseBranchTerminates(elseNode *parser.Node) bool {
	if elseNode == nil {
		return false
	}
	// else-if: ElseBlock 节点包含一个 IfBlock 子节点
	if len(elseNode.Children) == 1 {
		if innerIf, ok := elseNode.Children[0].Value.(*parser.IfBlock); ok {
			return ifTerminates(elseNode.Children[0], innerIf)
		}
	}
	return blockTerminates(elseNode.Children)
}

func switchTerminates(n *parser.Node, sb *parser.SwitchBlock) bool {
	_ = sb
	// 保守：仅当有 default 且所有 case/default 终止，且无 fallthrough 到非终止 case。
	hasDefault := false
	for _, c := range n.Children {
		cb, ok := c.Value.(*parser.CaseBlock)
		if !ok {
			continue
		}
		if cb.IsDefault {
			hasDefault = true
		}
		if !caseTerminates(c, cb) {
			return false
		}
	}
	return hasDefault
}

func caseTerminates(n *parser.Node, cb *parser.CaseBlock) bool {
	if cb == nil {
		return false
	}
	// fallthrough 使控制流去下一个 case，除非自己终止；保守处理
	hasFallthrough := false
	for _, c := range n.Children {
		if _, ok := c.Value.(*parser.FallthroughBlock); ok {
			hasFallthrough = true
		}
	}
	if blockTerminates(n.Children) {
		// 如果终止在 fallthrough 之前，ok；但 blockTerminates 会把 fallthrough 当终止
		// 需要更精细：找 break/continue/return
		for _, c := range n.Children {
			switch c.Value.(type) {
			case *parser.ReturnBlock, *parser.BreakBlock, *parser.ContinueBlock:
				return true
			case *parser.FallthroughBlock:
				return false // fallthrough 到下个 case
			}
			if nodeTerminates(c) {
				// if/switch 终止
				return true
			}
		}
	}
	return hasFallthrough && false
}
