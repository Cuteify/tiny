# Go 编译器中间层 AST 优化器

## 1. 目标与位置

`optimize` 包为当前 Go 版 Cute 编译器提供中间层 AST 优化。它位于 **Parse/Check/包合并之后、GC 分析与代码生成之前**。

Release 模式（`-release` / `-O`）启用高级优化；Debug 模式默认跳过优化器，避免影响调试语义与编译行为。

```text
.cute 源码
  -> package.GetPackage (parse + merge + check)
  -> [Release] gc.AnalyzeSummaries(root)  # 共享跨函数摘要（复用 GC 摘要）
  -> [Release] optimize.Run(root)         # 中间层重优化
  -> [Release] gc.Invalidate() + gc.Analyze(root)  # 基于优化后 AST 重算 GC/LLR
  -> [Debug]   gc.Analyze(root)
  -> compile.Compile(root)
```

集成点：

- `main.go`：`-release/-O` 设置 `optimize.Release`；Release 下走“共享摘要 -> 优化 -> GC 重算”管线。
- `compile/compiler.go`：顶层 `Compile` 镜像同样管线，保证直接调用编译器 API 时行为一致。

优化器不构建 CFG；采用 **树分析遍历**、**布尔事实图**、**保守 use-def/DSE**、**小函数内联**、**跨函数摘要** 与 **CTFE 编译期求值** 组合，在 AST 作用域树上完成保守优化。

## 2. 包结构

| 文件 | 职责 |
|---|---|
| `optimize/optimize.go` | 入口 `Run`，Release 门控，多轮迭代直到不动点 |
| `optimize/walk.go` | AST 树遍历、作用域事实管理、分支裁剪、死代码消除、变更标记 |
| `optimize/fold.go` | 常量折叠、代数简化、纯度判断、常量节点构造 |
| `optimize/boolgraph.go` | 布尔事实图：原子键、条件事实提取、蕴含边、事实查询 |
| `optimize/facts.go` | `BoolGraph` 数据结构与作用域失效 |
| `optimize/usedef.go` | 保守 use-def 收集：uses/defs/addr-taken/global/loop-depth |
| `optimize/dce_defs.go` | 死定义消除：删除未使用的纯局部定义/赋值 |
| `optimize/dse.go` | 直线死存储消除：同一块内后写覆盖前写且中间无读 |
| `optimize/terminates.go` | 结构化终止分析：判断 if/switch/块是否必然终止 |
| `optimize/patterns.go` | 语句模式优化：纯表达式语句删除、无意义自赋值删除、bool-if 赋值简化 |
| `optimize/propagate.go` | 保守常量/拷贝传播：直线块内传播标量常量，控制流边界失效 |
| `optimize/inline.go` | 保守小函数内联：纯/简单单返回函数、调用点参数副作用安全时内联 |
| `optimize/summary.go` | 跨函数摘要：Pure/Evalable/Heap/GlobalRW/Calls；复用 `gc.Table` 种子；脏函数重算 |
| `optimize/ctfe.go` | CTFE 编译期求值：纯函数调用链在实参可确定时求值并替换为常量 |

## 3. 优化流水线

`Run` 仅在 `optimize.Release==true` 时执行。先 `BuildAnalysis` 构建跨函数摘要（复用 GC 已有摘要），再进入多轮迭代（上限 8 轮）：

1. `ctfeReplace`：对可求值纯函数调用做编译期求值替换。
2. `inlineSmallFuncs`：保守小函数内联。
3. `constCopyPropagate`：直线常量/拷贝传播。
4. `walkNode`：树遍历 + BoolGraph 事实传播 + 常量折叠/分支裁剪/终结后死代码。
5. `simplifyBoolAssignIf`：`if(c){x=true}else{x=false}` -> `x=c/!c`。
6. `removeNoopAssigns`：删除 `x=x`。
7. `eliminateDeadPureExprStmts`：删除无副作用纯表达式语句。
8. `RebuildBlockIndex`。

若本轮发生变化，调用 `refreshAnalysis` 增量刷新跨函数摘要：少量脏函数时 `MarkDirty+RecomputeDirty`，脏函数过多时回退全量 `BuildAnalysis`。

`walkNode` 进入 `FuncBlock` 时，在函数作用域内额外执行：

- `pruneDeadAfterTerminator`
- `eliminateDeadDefs`
- `eliminateDeadStores`
- `eliminateDeadDefs`（DSE 后再清理暴露的死定义）

## 4. 方法一：树分析遍历

`opt.walkNode` 按节点类型分派，递归访问子节点，并携带当前作用域的 `*BoolGraph` 事实环境。

### 4.1 遍历规则

- `FuncBlock`：创建独立空事实环境，函数体不继承调用方事实；函数内执行 DCE/DSE。
- `IfBlock`：先折叠条件；若条件为常量或事实图可求值则裁剪分支；否则 then 分支注入 `cond=true` 事实，else 分支注入 `cond=false` 事实；支持 if-all-terminate 后续死代码裁剪。
- `ForBlock`：折叠 init/cond/increment/range；`range==nil && cond==const false && init pure` 时删除整循环；body 遍历前保守失效循环体内所有赋值目标，并注入 `cond=true` 事实。
- `SwitchBlock/CaseBlock`：折叠 target/case values，在新事实作用域中遍历子节点。
- `VarBlock`：折叠初始值；定义/赋值使同名变量事实失效；简单局部标量常量定义写入事实图。
- `Expression`：递归折叠；赋值/复合赋值/`++/--` 失效目标变量事实。
- `ReturnBlock/CallBlock`：折叠内部表达式。

### 4.2 死代码消除

`pruneDeadAfterTerminator` 在作用域块子节点中发现终结语句后删除后续节点：

```text
ReturnBlock / BreakBlock / ContinueBlock / FallthroughBlock
```

`terminates.go` 额外识别“if 的所有可达路径都终止”等结构性终止，用于裁剪后续死代码。删除只发生在同一子节点列表内，不跨 CFG，不跨标签。

### 4.3 常量折叠与代数简化

`fold.go` 对表达式做递归后序折叠：

- 一元：`!bool`, `-num`, `~int`
- 二元数值：`+ - * / % & | ^ << >>`（除零不折叠）
- 比较：bool/num/string/nil 的 `== != < > <= >=`
- 字符串：常量 `+` 拼接
- 逻辑/代数：`true&&x=>x`、`false&&x=>false`（仅右侧纯）、`x&&true=>x`、`x&&false=>false`（仅左侧纯），`||` 对称；`x+0`、`x-0`、`x*1`、`x/1`、`0+x`、`1*x`；`x*0`/`0*x` 仅在另一侧纯时折叠；`!!x`、`x==x`/`x!=x` 等保守布尔恒等式。

纯度判断 `isPureExpr` 保守：含 Call、赋值、`++/--`、复合赋值视为非纯；`Var.Value!=nil` 的赋值/定义表达式视为非纯；变量读取、普通算术/索引读取视为纯。

## 5. 方法二：布尔事实图

布尔事实图用于路径敏感事实传播，不构建 CFG。它把结构化 if/loop 条件下可证明的事实沿 AST 作用域树传递。

### 5.1 数据结构

```go
type BoolGraph struct {
    parent *BoolGraph
    atoms  map[string]constVal
    imply  map[string][]implication
    defs   map[string]bool
}
```

- `lookup` 沿父链查找；遇到 `defs[name]` 遮蔽停止，避免跨赋值误用旧事实。
- `set` 写入原子并触发蕴含传播。
- `invalidate` 在赋值/定义/循环保守失效时删除相关原子与蕴含边。

### 5.2 原子键与事实提取

`atomKey` 为简单表达式生成稳定键：`var:x`、bool/int/str/nil 常量、简单比较、简单否定。`applyCondFacts(cond, truthy, facts)` 从 `!`、`&&`、`||`、`==`、`!=` 和 bool 原子提取事实，并建立轻量蕴含边。

## 6. 重型保守优化

### 6.1 Use-def / Dead Def Elimination

`usedef.go` 收集函数内保守 use-def 信息：`Uses`、`Defs`、`AddrTaken`、`Global`、`InLoop`。`dce_defs.go` 仅删除满足以下条件的定义/赋值：

- 简单局部变量名，非地址逃逸、非全局；
- 定义右侧纯；
- 变量后续无 use；
- 不在循环体内做激进删除。

### 6.2 Straight-line DSE

`dse.go` 在直线块内跟踪最近一次纯写入。若同一变量再次被纯写入且中间无读、无副作用屏障，则删除前一次写入。遇到调用、控制流、未知屏障时清空候选，保证保守。

### 6.3 常量/拷贝传播

`propagate.go` 在无 CFG 的直线作用域上维护 `propEnv`。仅传播标量常量；拷贝仅用于解析常量链，不做 var-var 替换，避免破坏 parser/codegen 期望的变量形态。遇到 if/for/switch/call/barrier 时保守失效受影响变量。赋值 LHS 不做常量替换，只传播索引/子表达式。

### 6.4 小函数内联

`inline.go` 只内联保守候选：

- 非方法、非匿名、非 env param、非泛型；
- 函数体为单个纯返回表达式；
- 参数使用次数与副作用安全（多次使用的非纯实参不内联）；
- 调用实参与返回表达式无副作用风险时替换为克隆并替换参数的表达式。

内联后继续交给 fold/propagate/DCE 清理。

### 6.5 模式简化

`patterns.go` 包含：

- `simplifyBoolAssignIf`：`if cond {x=true} else {x=false}` -> `x=cond/!cond`。
- `removeNoopAssigns`：删除简单 `x=x`。
- `eliminateDeadPureExprStmts`：删除纯且无副作用的表达式语句。

### 6.6 跨函数摘要与 GC 复用

`summary.go` 为每个函数构建 `FnInfo`：`Pure/Evalable/HasHeap/HasGlobalRW/ReadsGlobal/WritesGlobal/HasUnknown/Calls/CalledBy`。

- **复用 GC 摘要**：`BuildAnalysis` 在 `gc.AnalyzedRoot()!=nil` 时从 `gc.Table` 种子化 `HasHeap/HasGlobalRW/HasUnknown`，避免重复前端事实扫描。
- **Evalable 判定**：函数可 CTFE 需满足 Pure、无未知调用、参数/返回类型可表示（标量/string/void）、调用链上所有 callee Evalable。
- **增量刷新**：优化轮次发生变化后，`refreshAnalysis` 仅对脏函数执行 `MarkDirty+RecomputeDirty`（传播到调用者）；脏集合过大时回退全量重建。当前 AST 变更粒度以函数为单位追踪。

### 6.7 CTFE 编译期求值

`ctfe.go` 在 Release 模式下对纯函数调用做解释执行：

- 入口：`ctfeReplace` 递归遍历 AST，遇到表达式调用时尝试 `ctfeCall`。
- 条件：callee `Evalable`、实参在当前 AST 位置为常量、调用链可求值、类型可表示、步数/深度未超限（`maxSteps=100000,maxDepth=64`）。
- 求值：`ctfeEngine` 解释执行函数体（支持局部变量、if/for/break/continue/return、标量/字符串/布尔运算、纯函数调用链）。
- 替换：求值成功后将调用表达式替换为常量字面量节点；失败或不满足条件则保留原调用。
- 安全边界：不求值堆分配、全局读写、未知/外部调用、泛型/匿名/env/方法、非标量类型；求值异常/超限保守失败。

## 7. 安全性与保守策略

优化器优先正确性：

- 仅 Release 模式启用；Debug 模式完全跳过优化器。
- 只在明确纯/常量/可证明时删除、折叠或 CTFE。
- 赋值、`++/--`、复合赋值、函数调用会失效或阻止事实传播。
- 循环体先保守失效所有可能赋值目标，避免跨迭代错误传播。
- DSE/DCE 不处理地址逃逸、全局、循环内风险写入。
- 传播不替换赋值 LHS 根变量，不做 var-var 替换。
- CTFE 仅处理可表示标量/字符串返回；任何不确定性均回退原语义。
- 优化后 GC 通过 `Invalidate()+Analyze()` 重算，确保释放/LLR 基于优化后 AST。
- 不构建 CFG，不做跨 break/continue/goto 的复杂控制流推理。
- 每轮结束 `RebuildBlockIndex`，修复块索引。

## 8. 验证

构建：

```bash
GOCACHE=/tmp/opencode/gocache TMPDIR=/tmp/opencode go build ./optimize/... ./gc/... .
GOCACHE=/tmp/opencode/gocache TMPDIR=/tmp/opencode go build -o /tmp/opencode/bin/cuteify_opt .
```

Release GC 冒烟（顺序运行，避免 `_main.asm`/`.tmp` 竞争）：

```text
gcfree=60 gcCondTemp=0 gcRetFree=0 gcBlocks=0 gcOverwrite=0 gcfree2=0
gc_complex=8 gc_cond=3 gc_deep=3 gc_loop=3 gcOwnership=9 gcprobe=60
gc_ptr=77 gc_string=6 gcStructFree=4
```

CTFE 验证：纯函数调用链 `calc(10)` 在 Release 下折叠为 `mov RAX, 23`。

说明：并行同时运行多个 `test_run.sh` 会竞争仓库根 `_main.asm` 与 `.tmp/cuteify2`，导致误报 nasm bus error/label redefined；需顺序运行或隔离工作目录。
