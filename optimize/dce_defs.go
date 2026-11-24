package optimize

import "cuteify/parser"

// eliminateDeadDefs 移除函数体内未使用、纯 RHS、非取址、非全局的局部定义。
// 保守：只处理简单单名 VarBlock 定义；有副作用 RHS 不删除。
func (o *opt) eliminateDeadDefs(fnNode *parser.Node) {
	info := collectUseDef(fnNode)
	o.removeDeadDefsInNode(fnNode, info)
}

func (o *opt) removeDeadDefsInNode(n *parser.Node, info *UseDefInfo) bool {
	if n == nil {
		return false
	}
	changed := false
	// 先递归子节点
	for _, c := range n.Children {
		if o.removeDeadDefsInNode(c, info) {
			changed = true
		}
	}
	if ib, ok := n.Value.(*parser.IfBlock); ok && ib.ElseBlock != nil {
		if o.removeDeadDefsInNode(ib.ElseBlock, info) {
			changed = true
		}
	}

	// 过滤当前节点的子节点
	kept := n.Children[:0]
	for _, c := range n.Children {
		if o.canRemoveDeadDef(c, info) {
			o.changed = true
			changed = true
			continue
		}
		kept = append(kept, c)
	}
	n.Children = kept
	return changed
}

func (o *opt) canRemoveDeadDef(n *parser.Node, info *UseDefInfo) bool {
	vb, ok := n.Value.(*parser.VarBlock)
	if !ok {
		return false
	}
	if !vb.IsDefine || vb.IsGlobal || vb.IsConst {
		return false
	}
	if len(vb.MultiNames) > 0 {
		return false
	}
	name := varName(vb)
	if name == "" {
		return false
	}
	if info.AddrTaken[name] || info.Global[name] {
		return false
	}
	uses := info.Uses[name]
	defs := info.Defs[name]
	// 定义本身在 usedef 中计为 def；若 uses==0 且 defs==1，可删除
	if uses != 0 || defs > 1 {
		return false
	}
	// RHS 必须纯（无 call/alloc/副作用）
	if vb.Value != nil && !isPureExpr(vb.Value) {
		return false
	}
	// RangeVar/特殊标记不删
	if vb.RangeVar {
		return false
	}
	return true
}
