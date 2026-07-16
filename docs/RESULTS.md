# 当前方法与结果

## 1. 实验范围

- 模型：BitNet b1.58 BF16 checkpoint 的第 0 层。
- 矩阵：`q_proj`, `k_proj`, `v_proj`, `o_proj`, `up_proj`, `down_proj`。
- 三值化：`round_mean_abs`，所有层只包含 `{-1,0,+1}`。
- exact reuse sweep：`tile_m = 8,16,32,64,128`，K=2，不近似、无 residual。
- 发布 RTL crop：`q_proj`, `M=16`, `N=64`, `XW=8`, `ACCW=32`。
- crop 是为了同时包含 1 个 COPY 和 1 个 NEG pair 的功能/综合测试样本，不是随机代表性样本。

## 2. 历史 Shared-Decoder 结论

早期实验比较 raw 1.58 bpp、address-only ROM、dictionary+residual、Route A differentiable decoder 和 Route B classical decoder。

| 方法 | mean total_bpp | median total_bpp | aggregate `<1.58` |
|---|---:|---:|---:|
| raw storage | 1.5800 | 1.5800 | baseline |
| address-only logic ROM | 6.4482 | 6.2417 | 0 |
| dictionary + residual | 3.6225 | 2.6918 | 0 |
| Route A differentiable logic | 6.8241 | 6.7760 | 0 |
| Route B classical logic | 3.8625 | 2.9512 | 0 |

结论为 **Negative**。少量 per-block 项低于 1.58 bpp 不构成 aggregate compression 成功；Route A 也只是 soft relaxation，不能当作 hardened gate net。

## 3. 功能验证

| 检查 | 结果 |
|---|---|
| 6 层权重三值集合 | PASS |
| 30 个 layer/tile mapping 的 `W_recon == W` | PASS |
| Python direct / reconstructed / pair-fused | PASS |
| 发布 crop 权重哈希 | `8619235c7c3f4fcad2f927f20804fa6f9687dbcd8a0823feb66417c342004278` |
| 发布 crop hardwire equivalence | 110/110 PASS |
| Verilator strict lint | PASS |
| 当时的 Verilator simulation | PARTIAL，4.036 不支持脚本使用的 `--binary` |

## 4. Exact Reuse 结果

每层的最高复用率都出现在 `tile_m=8`：

| layer | COPY pairs | NEG pairs | reuse ratio |
|---|---:|---:|---:|
| q_proj | 221,291 | 53,418 | 67.07% |
| k_proj | 53,451 | 13,988 | 65.86% |
| v_proj | 48,894 | 14,756 | 62.16% |
| o_proj | 170,598 | 58,379 | 55.90% |
| up_proj | 474,396 | 194,979 | 60.53% |
| down_proj | 663,935 | 188,910 | 77.12% |

这说明短 segment 存在大量 exact copy/negate 机会，但机会对 tile 长度非常敏感。例如 q_proj 的复用率从 tile 8 的 `67.07%` 降到 tile 16 的 `14.70%`，tile 64 仅约 `0.09%`，tile 128 为 `0`。

结构 term proxy 的最佳值同样位于 tile 8：q/k/v/o/up/down 分别约为 `28.76% / 29.44% / 29.02% / 22.33% / 29.28% / 37.56%`。这仍未计入 pair preadd/sub、位宽、routing 和 fanout。

## 5. 发布 Crop 的 RTL 结构

| metric | direct | pair-fused |
|---|---:|---:|
| nonzero hardwired terms | 592 | 575 |
| generated tree adders | 576 | 559 |
| explicit negative terms | 311 | 303 |
| activation preadd/sub | 0 | 2 |

pair-fusion 在 RTL 结构上减少 17 个非零项，但新增 2 个 9-bit activation 加/减器。综合结果说明这项交换目前没有稳定获益。

## 6. Yosys/ABC

Yosys 没有使用真实 PDK Liberty；`transistor proxy` 与最长拓扑路径层数只用于相对比较。

| implementation | post cells | transistor proxy | LTP levels |
|---|---:|---:|---:|
| Python SV direct | 23,150 | 170,618 | 26 |
| Python SV pair | 23,913 | 169,168 | 28 |
| Chisel direct | 33,553 | 235,158 | 106 |
| Chisel pair | 33,536 | 234,690 | 105 |

- Python SV pair：cells `+3.30%`，transistor proxy `-0.85%`，路径 `+2` levels。
- Chisel pair：cells `-0.05%`，transistor proxy `-0.20%`，路径 `-1` level。
- 两种前端都只显示微小且不一致的变化，不能形成 PPA positive claim。

Yosys 自动执行了常量/无用位消除、位宽收缩、tree balancing、word-level arithmetic techmap 和 ABC Boolean cone 优化；它没有自动发现新的高层 COPY/NEG pair，pair sharing 来自生成 RTL。

## 7. Design Compiler

DC 在 EDA 169 flow 中成功 elaborate 和映射两个组合设计，但 3 ns virtual-clock 约束下均未通过 timing constraints。

| implementation | cell area | cells | setup WNS | data arrival |
|---|---:|---:|---:|---:|
| direct | 26,772.606 | 48,339 | -1.80 ns | 3.45 ns |
| pair-fused | 27,378.162 | 50,774 | -1.77 ns | 3.42 ns |

pair-fused 的 area `+2.26%`、cell count `+5.04%`；WNS 仅改善 `0.03 ns`，且两者都未收敛。当前 crop 的 library-mapped 结论因此是 **pair-fusion area Negative，timing Inconclusive/Mixed**。

## 8. 总结

```text
Functional validation:        PASS
Structural reuse opportunity: Positive, strongly tile-sensitive
Gate proxy benefit:           Positive on short tiles, not PPA
RTL synthesizability:         PASS for lint/Yosys/DC elaboration and mapping
Current crop PPA direction:   Negative/Mixed
```

下一步应先做多 crop、固定约束、同一库的 synthesis sweep，并让 pair selection 显式考虑 segment nnz、preadder 成本、列距离和 fanout。只有跨代表性样本获得稳定 library-mapped 改善后，才值得扩展 K=4 或进入 physical design。
