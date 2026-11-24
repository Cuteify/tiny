package optimize

// FactValue 三值布尔/常量事实：Unknown, True, False, 或已知常量。
type FactValue uint8

const (
	FactUnknown FactValue = iota
	FactTrue
	FactFalse
	FactConst
)

// constVal 已知常量值（用于简单常量传播/布尔图节点）。
type constVal struct {
	kind uint8 // 0 none,1 bool,2 int,3 float,4 string,5 nil
	b    bool
	i64  int64
	f64  float64
	s    string
}

const (
	cvNone = iota
	cvBool
	cvInt
	cvFloat
	cvString
	cvNil
)

func boolConst(b bool) constVal     { return constVal{kind: cvBool, b: b} }
func intConst(v int64) constVal      { return constVal{kind: cvInt, i64: v} }
func floatConst(v float64) constVal  { return constVal{kind: cvFloat, f64: v} }
func strConst(v string) constVal     { return constVal{kind: cvString, s: v} }
func nilConst() constVal             { return constVal{kind: cvNil} }

func (c constVal) known() bool  { return c.kind != cvNone }
func (c constVal) isBool() bool { return c.kind == cvBool }
func (c constVal) isNil() bool  { return c.kind == cvNil }

// BoolGraph 轻量布尔事实图：节点=原子（变量名/表达式键），边=蕴含。
// 不构建 CFG；按 AST 作用域树进入/退出分支时 push/pop 事实。
type BoolGraph struct {
	parent *BoolGraph
	atoms  map[string]constVal
	imply  map[string][]implication
	defs   map[string]bool
}

type implication struct {
	target string
	value  constVal
}

func newBoolGraph(parent *BoolGraph) *BoolGraph {
	return &BoolGraph{
		parent: parent,
		atoms:  map[string]constVal{},
		imply:  map[string][]implication{},
		defs:   map[string]bool{},
	}
}

func (g *BoolGraph) lookup(key string) (constVal, bool) {
	for cur := g; cur != nil; cur = cur.parent {
		if v, ok := cur.atoms[key]; ok {
			return v, true
		}
		if cur.defs[key] {
			return constVal{}, false
		}
	}
	return constVal{}, false
}

func (g *BoolGraph) set(key string, v constVal) {
	if key == "" || v.kind == cvNone {
		return
	}
	g.atoms[key] = v
	if v.kind == cvBool && v.b {
		for _, im := range g.imply[key] {
			g.atoms[im.target] = im.value
		}
	}
	if v.kind == cvBool && !v.b {
		for _, im := range g.imply["!"+key] {
			g.atoms[im.target] = im.value
		}
	}
}

func (g *BoolGraph) addImplication(from string, fromTrue bool, target string, val constVal) {
	k := from
	if !fromTrue {
		k = "!" + from
	}
	g.imply[k] = append(g.imply[k], implication{target: target, value: val})
}

func (g *BoolGraph) invalidate(name string) {
	if name == "" {
		return
	}
	g.defs[name] = true
	delete(g.atoms, name)
	delete(g.atoms, "!"+name)
	for k := range g.atoms {
		if mentionsName(k, name) {
			delete(g.atoms, k)
		}
	}
	for k := range g.imply {
		if mentionsName(k, name) {
			delete(g.imply, k)
		}
	}
}

func mentionsName(key, name string) bool {
	if len(key) < len(name) {
		return false
	}
	for i := 0; i+len(name) <= len(key); i++ {
		if key[i:i+len(name)] != name {
			continue
		}
		beforeOK := i == 0 || !isIdentChar(key[i-1])
		afterOK := i+len(name) == len(key) || !isIdentChar(key[i+len(name)])
		if beforeOK && afterOK {
			return true
		}
	}
	return false
}

func isIdentChar(b byte) bool {
	return (b >= 'a' && b <= 'z') || (b >= 'A' && b <= 'Z') || (b >= '0' && b <= '9') || b == '_'
}
