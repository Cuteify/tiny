# Go 编译器中间层 AST 优化器

## 1. 目标与位置

`optimize` 包为当前 Go 版 Cute 编译器提供中间层 AST 优化。它位于 **Parse/Check/包合并之后、GC 分析与代码生成之前**：

```text
.cute 源码
  -> package.GetPackage (parse + merge + check)
  -> optimize.Run(root)          # 中间层优化
  -> gc.Analyze(root)            # GC 摘要 + LLR，分析优化后的 AST
  -> compile.Compile(root)       # 代码生成
```

集成点：

- `main.go`：`GetPackage` 后、`gc.Analyze` 前调用 `optimize.Run`。
- `compile/compiler.go`：顶层 `Compile` 入口在 `gc.Analyze` 前再次调用，保证直接调用编译器 API 也生效。

优化器不构建 CFG；采用 **树分析遍历** 与 **布尔事实图** 两种方法，在 AST 作用域树上完成保守优化。

## 2. 包结构

| 文件 | 职责 |
|---|---|
| `optimize/optimize.go` | 入口 `Run`，多轮迭代直到不动点 |
| `optimize/walk.go` | AST 树遍历、作用域事实管理、分支裁剪、死代码消除 |
| `optimize/fold.go` | 常量折叠、代数简化、纯度判断、常量节点构造 |
| `optimize/boolgraph.go` | 布尔事实图：原子键、条件事实提取、蕴含边、事实查询 |
| `optimize/facts.go` | `BoolGraph` 数据结构与作用域失效 |

## 3. 方法一：树分析遍历

树分析遍历是主框架。`opt.walkNode` 按节点类型分派，递归访问子节点，并携带当前作用域的 `*BoolGraph` 事实环境。

### 3.1 遍历规则

- `FuncBlock`：创建独立空事实环境，函数体不继承调用方事实。
- `IfBlock`：先折叠条件；若条件为常量或事实图可求值则裁剪分支；否则 then 分支注入 `cond=true` 事实，else 分支注入 `cond=false` 事实。
- `ForBlock`：折叠 init/cond/increment/range；`range==nil && cond==const false && init pure` 时删除整循环；body 遍历前保守失效循环体内所有赋值目标，并注入 `cond=true` 事实。
- `SwitchBlock/CaseBlock`：折叠 target/case values，在新事实作用域中遍历子节点。
- `VarBlock`：折叠初始值；定义/赋值使同名变量事实失效；简单局部标量常量定义写入事实图。
- `Expression`：递归折叠；赋值/复合赋值/`++/--` 失效目标变量事实。
- `ReturnBlock/CallBlock`：折叠内部表达式。

### 3.2 死代码消除

`pruneDeadAfterTerminator` 在作用域块子节点中发现终结语句后删除后续节点：

```text
ReturnBlock / BreakBlock / ContinueBlock / FallthroughBlock
```

删除只发生在同一子节点列表内，不跨 CFG，不跨标签。

### 3.3 常量折叠与代数简化

`fold.go` 对表达式做递归后序折叠：

- 一元：`!bool`, `-num`, `~int`
- 二元数值：`+ - * / % & | ^ << >>`（除零不折叠）
- 比较：bool/num/string/nil 的 `== != < > <= >=`
- 字符串：常量 `+` 拼接
- 逻辑/代数：`true&&x=>x`、`false&&x=>false`（仅右侧纯）、`x&&true=>x`、`x&&false=>false`（仅左侧纯），`||` 对称；`x+0`、`x-0`、`x*1`、`x/1`、`0+x`、`1*x`；`x*0`/`0*x` 仅在另一侧纯时折叠。

纯度判断 `isPureExpr` 保守：含 Call、赋值、`++/--`、复合赋值视为非纯；变量读取、普通算术/索引读取视为纯。

### 3.4 分支裁剪

`IfBlock` 条件为 `true` 时，提升 then 子节点替换 if；为 `false` 时提升 else 子节点或 else-if 内层 IfBlock；无 else 则删除 if 节点。替换后对提升节点继续优化。

## 4. 方法二：布尔事实图

布尔事实图用于路径敏感事实传播，不构建 CFG。它把结构化 if/loop 条件下可证明的事实沿 AST 作用域树传递。

### 4.1 数据结构

`BoolGraph`：

```go
type BoolGraph struct {
    parent *BoolGraph          // 作用域父图
    atoms  map[string]constVal // 原子键 -> 已知常量/布尔
    imply  map[string][]implication // 蕴含边
    defs   map[string]bool     // 当前作用域失效标记
}
```

- `lookup` 沿父链查找；遇到 `defs[name]` 遮蔽停止，避免跨赋值误用旧事实。
- `set` 写入原子并触发蕴含传播。
- `invalidate` 在赋值/定义/循环保守失效时删除相关原子与蕴含边。

### 4.2 原子键

`atomKey` 为简单表达式生成稳定键：

- `var:x`：单段变量
- `bool:true/false`、`int:N`、`str:s`、`nil`
- `cmp:<lhs><op><rhs>`：简单比较
- `!atom`：简单否定

复杂/可能有副作用的表达式不生成原子键。

### 4.3 条件事实提取

`applyCondFacts(cond, truthy, facts)`：

- `!A`：反转 truthy
- `A && B`：truthy 时注入 A、B；falsy 时加入蕴含 `A真=>B假`、`B真=>A假`
- `A || B`：falsy 时注入 !A、!B；truthy 时加入蕴含 `A假=>B真`、`B假=>A真`
- `x == C`：truthy 时 `var:x = C`；若 C 为变量且已知值可传播
- `x != C`：falsy 时等价 `x==C`；truthy 时记录比较原子，bool 常量不等可反推
- 普通 bool 变量/原子：按 truthy 写入

这形成一个轻量“布尔事实图”：节点是原子键，边是蕴含。查询时可直接命中原子、通过蕴含传播得到结论，或对 `&&/||/!/==/!=` 递归求值。

### 4.4 使用场景

- if 条件已知：裁剪分支。
- if then/else 内部：用事实折叠冗余条件、替换已知 bool/标量变量。
- for body：注入条件为真事实，同时保守失效循环体赋值变量。

## 5. 安全性与保守策略

优化器优先正确性：

- 只在明确纯/常量时删除或折叠。
- 赋值、`++/--`、复合赋值、函数调用会失效或阻止事实传播。
- 循环体先保守失效所有可能赋值目标，避免跨迭代错误传播。
- 不删除有副作用的 init/表达式。
- 不构建 CFG，不做跨 break/continue/goto 的复杂控制流推理。
- 每轮结束 `RebuildBlockIndex`，修复块索引。

## 6. 限制与后续扩展

当前是保守中间层优化，适合作为“中端优化骨架”。可继续扩展：

1. **更强的常量传播**：SSA-less 支配近似、跨块但受 CFG-less 约束的可证明传播。
2. **无用纯赋值消除**：需要 use-def/last-use 分析，必须与 GC/LR 语义兼容。
3. **循环不变量外提**：需副作用与别名分析，当前未做。
4. **代数规范化**：交换律归一化、强度削减、比较链简化。
5. **布尔图增强**：2-SAT 风格蕴含闭包、区间事实、nil/non-nil 事实。
6. **优化报告**：输出折叠/裁剪统计，方便回归与性能评估。

## 7. 验证

已验证：

- `go build ./optimize/...`
- `go build -o /tmp/opencode/bin/cuteify_opt .`
- `test_run.sh` x86_64 冒烟：`gcfree,gcCondTemp,gcRetFree,gcBlocks,gcOverwrite,gcfree2,gc_complex,gc_cond,gc_deep,gc_loop,gcOwnership,gcprobe,gc_ptr,gc_string,gcStructFree` 均可编译运行（退出码为测试自身约定值）。

说明：并行同时运行多个 `test_run.sh` 会竞争仓库根 `_main.asm` 与 `.tmp/cuteify2`，导致误报 nasm bus error/label redefined；需顺序运行或隔离工作目录。
