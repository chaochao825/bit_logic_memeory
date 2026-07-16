# 方法：Fixed-Model Hardwired Ternary Flow

## 1. 研究问题

给定固定 BitNet 层：

```text
W in {-1, 0, +1}^{M x N}
y = W x
```

目标不是继续压缩 runtime weight memory，而是把 `W` 编译进电路拓扑。设计模块没有权重读端口，不在运行时访问 SRAM/ROM，也不恢复一份权重矩阵后再计算。

如果输入 checkpoint 是浮点/BF16，当前脚本使用：

```text
scale = mean(abs(W_fp))
W = clip(round(W_fp / scale), -1, +1)
```

已经是 `{-1,0,+1}` 的张量保持不变。所有发布结果均来自真实 BitNet BF16 权重，没有使用 synthetic fallback。

## 2. V0 Direct Hardwire

dual-rail 语义为：

```text
+1 -> pos=1, neg=0
 0 -> pos=0, neg=0
-1 -> pos=0, neg=1
w  = pos - neg
```

RTL 生成时进一步展开：

- `+1`：activation 符号扩展后进入加法树。
- `-1`：activation 符号扩展后做二补码取负，再进入加法树。
- `0`：不生成 contribution term。

因此权重值只存在于生成后的连接和逻辑结构中。

## 3. Exact K=2 Reuse

对每个 row tile `[r0:r1)` 和每个输入列 `j`，定义 column segment：

```text
c_j = W[r0:r1, j]
```

只有以下两种**逐元素完全相等**关系允许复用：

```text
COPY: c_j =  c_i
NEG:  c_j = -c_i
```

匹配限制：

- 只在同一个 row tile 内匹配。
- 第一版 group size 固定为 `K=2`。
- 每个 column segment 最多属于一个 pair。
- 不看 activation、输出或训练数据，不做 approximate match，不做 residual。
- 未匹配列回退到 V0 direct hardwire。

COPY/NEG 在 dual-rail 上都可由直连或换线表示；本实验直接融合计算：

```text
COPY: W_i*x_i + W_j*x_j = W_i*(x_i + x_j)
NEG:  W_i*x_i + W_j*x_j = W_i*(x_i - x_j)
```

## 4. 复用率

一个 pair 覆盖两个 column segments。对一层在固定 `tile_m` 下：

```text
matched_column_segments = 2 * total_pair_count
total_column_segments   = matched_column_segments + unmatched_column_segments
reuse_ratio             = matched_column_segments / total_column_segments
```

若每个 tile 都有 `N` 列，则分母等价于 `ceil(M/tile_m) * N`。

这个指标回答“多少列段可归入 exact pair”，但不直接等于门数减少：

- 短 tile 的三值向量更容易偶然相同或相反，因此复用率通常更高。
- 全零 segment 也可能被统计为 matched，但复用它不会减少非零计算项。
- 每个 pair 引入一个 activation preadder/subtractor，可能抵消 base term 的减少。
- routing、fanout、adder width 和综合器布尔优化都未包含在 `reuse_ratio` 中。

因此同时报告 structural term proxy：

```text
term_reduction = 1 - (fused_base_terms + unmatched_terms) / direct_nonzero_terms
```

它仍不是 PPA，只比单纯复用率更接近 RTL 计算结构。

## 5. 验证链路

1. 审计三值化结果和每层 SHA/统计。
2. 对 `tile_m = 8,16,32,64,128` 生成 exact mapping。
3. 验证 `W_recon == W`。
4. 对随机 int8/int16 和边界向量验证 `W@x == pair_fused(W,x)`。
5. 生成 fixed-width flat-port SystemVerilog 与 Chisel 工程。
6. 执行静态可综合子集检查、Verilator lint/testbench、Yosys 和 DC 综合。
7. 由独立 review 检查权重一致性、RTL 规范和 claim 边界。
