# RC-PATC 论文方向历史总结

> 状态（2026-08-10）：**已暂停，并已被 Information-to-Topology 主线取代。**
> 本文档保留 RC-PATC 这一阶段的思考、证据和未完成项，不代表仓库当前的最终结论。

## 当时的一句话主线

原生三值 BitNet 权重经过 ternarization 后，仍然存在两类不同的信息：

1. **Source information**：不同行的 `-1/0/+1` 比例不同；
2. **Functional redundancy**：不同 layer/projection 对权重误差的容忍度不同。

RC-PATC 当时提出：

```text
row-conditioned exact/entropy coding
        +
projection/layer-adaptive task-aware ternary PQ
        +
fail-closed exact fallback
```

其中 RC-PATC 表示 Row-Conditioned, Projection-Adaptive Ternary Codec。

## 已验证的信号

- layer-0 Q/K/V 无损 enumerative aggregate 为 `1.263964 bpw`；
- layer-0 Q/K/V 16-table row-cluster rANS 为 `1.280073 bpw`；
- layer-0 Q/K/V 的 row-conditioned PQ-index recoding 从
  `1.072151` 降到 `0.950346 bpw`，节省 `0.121805 bpw`；
- 后续多层实验说明 Q/K/V 往往有正收益，而 O/FFN 并不稳定；
- per-row shuffle 保留了几乎全部条件编码收益，说明主要信号是 row
  composition，而不是 within-row grammar；
- layer-0 V-only ETPQ 在两个冻结 PPL 集合上分别变化
  `+0.587%/+0.273%`，通过 1% gate；Q-only、K-only 和 joint QKV 失败；
- exact VQ/PQ residual、全局 shared decoder 和 broad COPY/NEG 都没有形成
  普适正结果。

## 为什么没有继续把 RC-PATC 当作核心创新

条件熵编码、conditional VQ prior、task-aware VQ 和 mixed-rate allocation
都已有成熟先例。BitNet row histogram 是有价值的应用信号，但不足以单独支撑
一个强的基础创新主张。

更关键的是，后续实验给出了两个边界结果：

1. full attention-adaptive gate 虽然有真实码率收益，但相对 per-row
   shuffle q95 的额外优势只有 `0.004256 bpw`，低于冻结阈值 `0.03 bpw`；
2. Source-Function allocator 在跨模型上表现很强，但 frozen within-model
   aggregate 只通过 1/4 个目标，因此总体结论为 `NEGATIVE_TRANSFER`。

这说明“row context + 一个静态局部 sensitivity metric”不能自动组成可迁移的
统一 codec。继续叠加局部模块会变成增量式优化。

## 当前被接受的主线

项目已经转向 **Information-to-Topology**：

```text
exact source class + task sensitivity/context
  -> permitted representation
  -> stream / codebook / ROM / direct topology
  -> common-boundary physical implementation
```

科学问题进一步收敛为 **Conditional Functional Rate-Distortion**：同一个权重
误差在不同 projection、layer、模型和上下文中具有不同功能代价；保留下来的
信息最终还要在 stream、ROM 或电路拓扑中支付实现成本。

RC-PATC 因此保留为 source/function prototype，而不是主创新。Direct hardwire、
Signed CSE、logic ROM、entropy decoder 和 codebook engine 都是候选 lowering
backend，也都必须在统一边界下单独验证。

## 未完成且仍受约束的工作

- Conditional ECVQ 没有执行，因为其 frozen attribution prerequisite 失败；
- 统一 RC-PATC container、compiled/fused decoder 和全模型质量没有完成；
- 第二模型的静态 Source-Function transfer 已完成，但结论是 adverse；
- full-layer PPA、place-and-route 和 silicon power 没有执行；
- 当前计划中的硬件 gate 是 `EXP-001`：在 untouched 3B Q/K/V tiles 上，
  对 Direct、COPYNEG 和 Signed CSE 做 36 个同边界 DC 点。它仍是 planned，
  不是已完成结果。

## 权威入口

- [完整研究历史](../../RESEARCH_HISTORY_LEDGER.md)
- [当前方法与结果](../../CURRENT_METHODS_AND_RESULTS.md)
- [Information-to-Topology 主线](../../docs/INFORMATION_TO_TOPOLOGY_MAINLINE.md)
- [Source-Function 主线决策](../../docs/SOURCE_FUNCTION_MAINLINE_DECISION.md)
- [Research-control 状态](../../.research-control/STATUS.md)
