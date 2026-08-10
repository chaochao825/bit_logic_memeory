# BitNet 三值权重研究主线技术评估报告

> **Historical assessment (superseded 2026-08-09).** This report proposed
> RC-PATC before the multi-layer context, attention-adaptive attribution, and
> Source-Function transfer gates closed. Its evidence tables remain useful,
> but its recommended mainline is no longer current. Use
> [Research History](../RESEARCH_HISTORY_LEDGER.md) and
> [Source-Function Mainline Decision](SOURCE_FUNCTION_MAINLINE_DECISION.md) for
> the accepted status.

**日期：** 2026-07-31

**性质：** evidence-first 技术报告，不是论文定稿

**评估对象：** 原生三值 BitNet 权重的无损编码、task-aware 有损编码与 fixed-model 硬件实现

## 1. 执行结论

当前工作已经形成了足够清晰的科学 insight，但还没有形成一个已经被完整验证、同时在算法和系统两端都具有强创新性的闭环方法。

最重要的判断如下。

1. **理论分类是正确的，但预测性理论尚未闭合。** 当前已经严格区分 source redundancy、functional rate-distortion redundancy 和 circuit/topology opportunity。这个分类能够解释现有正负结果，但还不能从一个新层的统计量直接预测模型质量或硬件收益。
2. **实验最强的结果不是 exact COPY/NEG，也不是单独的 VQ。** 最稳定的信号是 row-wise ternary distribution heterogeneity；最有价值的有损信号是 projection-specific task sensitivity。
3. **直接硬连线不宜继续作为主要算法创新。** Unrolling TNN、TOM、TENET 等工作已经覆盖固定三值权重的拓扑化、ROM 化和 LUT 化实现。当前 hardwire 流程适合作为系统 baseline 和局部优化器。
4. **单独的 row-cluster ANS 也不足以成为主要创新。** 2026 年已有 tile-aligned ANS 和 fused lossless GEMM 工作。当前结果的重要差异在于它识别并量化了 native ternary BitNet 的 row-conditioned information，而不是发明 ANS。
5. **单独的 task-aware PQ 同样是 prior-art-grounded。** GPTVQ、AQLM、VPTQ、Radio 和 DeepCABAC 已经建立 Hessian/activation-aware VQ 或 rate-distortion coding。当前可检验的候选差异点是 ternary-constrained executable stream、严格 exact baseline、null-source attribution 和 fail-closed model gate。
6. **最有潜力的下一步假设是 Row-Conditioned Projection-Adaptive Ternary Codec，简称 RC-PATC。** 它由两类已经验证、但彼此尚未闭合的信号驱动：exact trit 的 row-distribution heterogeneity，以及有损替换的 projection-specific task sensitivity。`p(index | row_class)` 是待验证的算法核心，不是现有证据已经确认的事实：
   - row class 作为 exact trit stream 的 side information 已验证；
   - row class 能否降低 lossy PQ index stream 的物理码率，仍需 `I(Z;C)` 和 executable conditional stream 实验；
   - projection/layer sensitivity 已观测到，但多层 mixed-fidelity mode policy 尚未验证；
   - exact row-cluster rANS 是默认 fallback；
   - 只有通过 untouched model-quality gate 的单元才能切换到 task-aware ternary PQ；
   - proposed runtime backend 分别采用 fused ANS-to-ternary compute 和 codebook-centric GEMM。

按当前 layer-0 Q/K/V 证据，把 Q、K 的 row-cluster rANS 与 V 的 ETPQ 三个 standalone matrix streams 按字节相加，可得到下面的 mixed exact/lossy supported inference。它不是统一 hybrid container，也不是完整 checkpoint：

```text
complete bytes = 1,663,390 + 1,618,179 + 1,399,355
               = 4,680,924 bytes

aggregate rate = 1.218990625 bit/weight
```

它比同层全 row-cluster lossless 低 `4.7718%`，比全 enumerative lossless 低 `3.5581%`，比名义 `1.58 bpw` 低 `22.8487%`。因为 Q/K 保持 bit-exact，这个组合的模型差异等于已经测量的 V-only 替换：Wikitext-2 `+0.5871%` PPL，C4 `+0.2735%` PPL，均通过冻结的 `1%` gate。

这是一项**已由现有流和模型结果支持的 layer-0 组合推论**，不是全模型或 runtime 性能结论。它尚未被封装成单一 container，也没有 fused kernel、跨层验证或端到端吞吐结果。

### 1.1 主线逻辑链

本报告的推荐不是从预设方法出发，而是由下面七步证据链得到。

1. **先问 exact pattern 是否存在。** COPY/NEG 随 segment length 快速衰减，shuffle control 和 mapped results 均不支持 broad exact-logic redundancy。
2. **再问 exact source 是否仍可压缩。** Global rANS 只到 `1.504901 bpw`，但 row-aware exact coding 到 `1.263964-1.284947 bpw`，说明 row label 而非 local order 携带主要 exact information。
3. **选择真正的 exact endpoint。** Per-row enumerative 是 rate diagnostic；K=16 row-cluster rANS 以 `0.016109 bpw` 的 aggregate gap 换取低表数量和更清晰的并行实现路径。
4. **允许误差后切换到 task distortion。** VQ/PQ 不需要 exact duplicate；它用 codebook coverage 和 activation/Fisher anisotropy交换 rate 与模型误差。
5. **用模型 gate 否决局部 surrogate 的错误排序。** K 的 local NMSE 优于 V，但 K-only PPL 失败、V-only 通过，因此 mode selection 必须以 untouched model quality 收口。
6. **由此得到 mixed-fidelity policy。** Q/K 当前回退 exact，V 当前允许 lossy；其他 projection/layer 默认 exact，直到各自通过 gate。
7. **最后才讨论 runtime。** 只有 fused exact decode 和 codebook-centric compute 消除中间 weight materialization 后，storage gain 才可能转化为吞吐或能耗收益。

## 2. 评价问题与证据等级

本报告分别回答五个问题。

| 问题 | 当前结论 | 证据等级 |
|---|---|---|
| 三值 BitNet 是否存在低于名义 1.58 bpw 的无损表示？ | 是，full Q/K/V aggregate enumerative 为 `1.263964 bpw` | 强，完整 executable streams |
| 收益来自局部 weight grammar 吗？ | 主要不是；来自 row-wise trit-distribution heterogeneity | 中强，shuffle/null controls 为 crop，full rate 为整投影 |
| task-aware PQ 是否能继续降低码率？ | 可以，但模型容忍度强烈依赖 projection；当前仅 V-only 通过 | 中，layer-0 两个小型冻结 PPL 集合 |
| exact logic/hardwire 是否能成为普遍压缩或面积收益？ | 不能；功能可行，结构收益局部且 synthesis-sensitive | 中，crop RTL/DC；无 full-layer PPA |
| 是否已有可发表的强算法闭环？ | 尚无；RC-PATC 是最有潜力但仍需实现和跨层验证的主线 | 提案；两侧信号已验证，conditional-index 核心为 hypothesis |

证据术语：

- **verified：** 有机器可读结果、完整费用核算和对应审计。
- **supported inference：** 可由已经验证的独立结果严格组合，但未作为单独实验运行。
- **hypothesis：** 有机制依据，尚需新实验验证。
- **not established：** 当前材料不能支持。

## 3. 当前方法的理论表现

### 3.1 三种不同的信息

对固定三值矩阵

```text
W in {-1, 0, +1}^{M x N}
```

必须区分三个问题。

#### Source information

要求 bit-exact 恢复 `W`，最小平均码长由选定 source model 下的 entropy 决定。对全局三值变量 `T`：

```text
H(T) = -sum_t p(t) log2 p(t).
```

这回答“权重需要多少可执行存储位”，与任务误差无关。

#### Functional rate-distortion information

允许 `W_hat != W`，但要求模型功能损失受控。局部 task surrogate 可写为：

```text
E = W - W_hat
D_task(E) = tr(G E Sigma_x E^T),
```

其中 `Sigma_x` 是 activation covariance，`G` 是输出或 Fisher/Hessian 权重。它回答“哪些权重误差对模型便宜”。

#### Circuit/topology information

固定权重可被编译成 add/sub/skip、ROM 或 LUT。这里的成本是 mapped area、path、routing、fanout 和 memory traffic，不是 Shannon bit rate。一个 `0 runtime weight bytes` 的 hardwired design 不能被写成 `0 bpw`；它把信息转移到了电路拓扑。

这三个对象不能用一个未校准的标量相加。只有目标设备提供 byte、energy、area 和 latency 的转换权重后，才可以构造系统 objective。

### 3.2 Row identity 是可量化的 side information

令 `R` 是从当前固定张量均匀抽取的输出 row 标识，`T` 是该 row 中均匀抽取位置的 trit。以下均为该固定张量经验分布的 plug-in statistic，而不是无需额外假设即可外推到其他层或模型的 population law：

```text
I_hat(T; R) = H_hat(T) - H_hat(T | R).
```

在 full `3200x3200` layer-0 Q/K/V 中：

| Projection | `H_hat(T)` | `H_hat(T|R)` | `I_hat(T;R)` |
|---|---:|---:|---:|
| Q | 1.529563 | 1.278104 | 0.251459 bpw |
| K | 1.533577 | 1.242648 | 0.290929 bpw |
| V | 1.451326 | 1.255192 | 0.196134 bpw |

这些值不是“相邻权重重复率”，而是 row label 对当前固定张量 trit distribution 的经验预测信息。完整 type-class/enumerative 编码还必须发送 row counts、header、padding 和 digest；当前容器已经计入这些费用。

这个解释与控制实验一致：

- per-row shuffle 基本保留无损码率；
- matched-global-marginal source 会移除约 `0.220-0.331 bpw` 的 crop-stage 收益；
- order-1/order-2 ternary context 在模型费用后不优于 order-0；
- 因而在当前排列、shuffle controls 和已测 order-0/1/2 context 范围内，没有证据支持额外的 horizontal grammar 收益；这不排除未测试的长上下文或重排模型。

### 3.3 Row cluster 是 side-information complexity 的折中

逐 row 概率表接近 `H_hat(T|R)`，但需要大量表和 framing。令 `C=f(R)` 为 row histogram cluster，则：

```text
H_hat(T | C) >= H_hat(T | R),
I_hat(T; C) <= I_hat(T; R).
```

K=16 row-cluster rANS 只保留 16 套模型，却在 full Q/K/V aggregate 上达到 `1.280073 bpw`，距完整 per-row enumerative 的 `1.263964 bpw` 仅 `0.016109 bpw`。按这两个不同 executable endpoints 的 measured complete-rate gap 口径，低复杂度 row class 已保留大部分 row-aware 码率收益；这不是对 `I_hat(T;R)` 的无混杂直接估计。

这是当前最完整的理论到实验闭环：

```text
row identity carries information
    -> low-cardinality class approximates that information
    -> complete executable rate approaches the per-row endpoint.
```

### 3.4 有损端需要 conditional rate-distortion，而非只看 VQ MSE

对一个 block `B`、row class `C`、code index `Z`，建议的统一目标为：

```text
min E[d_task(B, codeword(Z))]
    + lambda * E[-log2 p(Z | C)].
```

现有 ETPQ 使用 component occupancy `p(Z)`，然后实际发送 histogram、rANS states、payload、codebook 和 sparse correction。现有 row class 只在 exact trit 端得到验证；下一步提出但尚未验证的假设，是把它引入 lossy index prior：

```text
assignment:
Z* = argmin_z d_task(B, codeword(z))
              + lambda[-log2 p(z | C)].
```

其理论意义是：如果 row class 同样能预测 PQ index occupancy，则条件 index rate 可减少约 `I(Z;C)`，而不必增加 codeword distortion。实际收益必须扣除 row-class labels、class models 和独立 stream state。

### 3.5 当前理论框架还缺什么

当前框架是**解释性完整、预测性不完整**。

1. 没有得到 native ternary source 在 task-weighted distortion 下的闭式 `R(D)`；现有 ECVQ 只是可执行 feasible upper bound。
2. block-diagonal covariance/Fisher surrogate 不能准确预测 full-model PPL。K 的 layer-output NMSE 最低却仍然失败，V 的 NMSE 更高却通过，这是直接反例。
3. sparse correction 的 benefit 受 covariance interaction 影响，Rice support cost 也非可加；当前 prefix ranking 不是全局最优。
4. 多 projection、多 layer 的模型误差不能假设独立相加。全局 mode allocation 必须显式测试 interaction。
5. Shannon entropy 不能预测 synthesized circuit area。hardwired route 需要 circuit complexity 和物理设计证据。
6. 当前没有 decoder/GEMM roofline，无法判断额外 entropy decode 是否被内存节省隐藏。

因此，不应把现有材料写成“完备理论”。更准确的说法是：已经有一个可证伪的统一框架，下一步要把 conditional source model、global allocation 和 hardware execution 三部分闭合。

## 4. 实验表现与可重复 insight

### 4.1 无损熵编码

Full layer-0 Q/K/V 共 `30,720,000` 个三值权重，六个完整 codec 的 aggregate 结果为：

| Codec | Aggregate bpw | 解释 |
|---|---:|---|
| Base-3 packing | 1.600072 | 固定 radix-3 baseline |
| Global rANS | 1.504901 | 仅利用全局三值边缘分布 |
| Base-3 + Zstd | 1.347616 | 通用 byte/dictionary baseline |
| Per-row rANS | 1.284947 | 精确 row probability model |
| Row-cluster rANS, K=16 | 1.280073 | 16 套共享模型，部署候选 |
| Per-row enumerative | 1.263964 | 最佳测得 exact rate diagnostic |

全部 `6 codecs x 3 projections = 18` 个 full-projection streams 均通过 bit-exact decode、source hash、stream hash 和 physical-byte accounting。

**Insight A：** 当前最主要的 measured exact gain 与 row conditioning 一致。Global rANS 到 per-row rANS 的约 `0.220 bpw` gap，加上 entropy bounds 与 shuffle controls，共同指向 probability model/context；现有 arithmetic、rANS 和 enumerative endpoints 并未冻结成纯 engine ablation，因此不能把它们之间的全部差值归因于编码引擎。

**Insight B：** 近随机 column order 与可无损压缩不矛盾。只要 row label 与 trit marginal 有互信息，交换 row 内位置仍然可压缩。

**Insight C：** rate winner 与 runtime winner 不同。Enumerative rank/unrank 串行；K=16 rANS 更适合 table-driven 并行实现，但当前 Python decoder 只有约 `0.00283 Gtrit/s`，不能称为 deployable。

#### 4.1.1 更广的无损 codec 对照已经完成到什么程度

仓库并不只有上表六种 full-projection codec。现有 `64 x 3200` layer-0 Q/K/V crop 已对 18 种 executable codec 做过统一容器、bit-exact round trip 和完整字节核算，即 `18 codecs x 3 real projections = 54` 个 real streams，包括：

- base-3 后接 Zlib、Bzip2、LZMA、Zstd；
- global Huffman、global arithmetic、global rANS；
- per-row arithmetic、per-row rANS、per-row enumerative；
- row-cluster rANS，`K = 2, 4, 8, 16`；
- zero-mask/sign factorization 后的 order-0/1/2 adaptive arithmetic。

三个 projection crop 的权重数相同，因此下表的 aggregate bpw 是三者 complete bpw 的算术平均。它只用于选择值得扩展到 full projection 的候选，不能替代 `3200 x 3200` 结果。

| 族 | Codec | 64-row Q/K/V aggregate bpw | 主要回答的问题 |
|---|---|---:|---|
| 固定表示 | Base-3 raw | 1.603594 | 固定三值打包基线 |
| 通用压缩 | Base-3 + Zlib / Bzip2 / LZMA / Zstd | 1.343177 / 1.370807 / **1.299583** / 1.331458 | byte-order/dictionary 是否还有可利用结构 |
| Global marginal-family complete codecs | Huffman / arithmetic / rANS | 1.478320 / 1.471016 / **1.470807** | 观察完整码率接近程度；纯 engine 归因待完成 |
| Row-aware complete codecs | Per-row arithmetic / rANS | **1.216276** / 1.223568 | 观察 row-conditioned complete rate；模型量化与 framing 未冻结 |
| 共享 row model | Row-cluster rANS K=16 | 1.220651 | 模型表开销与 rate 的部署折中 |
| type class | Per-row enumerative | **1.202760** | 当前 model class 的 rate diagnostic |
| zero/sign | Arithmetic order 0 / 1 / 2 | **1.223815** / 1.226354 / 1.230234 | dual-rail factorization 与短程 context 是否额外有用 |

这组结果支持三个更细的判断：

1. 在当前三个 global codec 的完整容器实现中，arithmetic 与 rANS 的 aggregate 差约 `0.000209 bpw`，Huffman 相对 rANS 多约 `0.007513 bpw`。但 rANS 使用量化 histogram，三者 framing/state 也不同，因此这里只能说 complete rates 接近，不能把差值严格归因为 `Delta_engine`。
2. 从 global rANS 的 `1.470807 bpw` 到现有 row-aware endpoints 的约 `1.22 bpw` 是更大的 observed gap，说明下一步应优先检验 context/model，而不是继续堆通用 compressor 名字；严格的因果分解仍依赖冻结模型的交叉实验。
3. Order-1/2 zero/sign context 反而比 order-0 更差，结合 shuffle controls，当前排列下没有证据支持复杂短程上下文模型。

完整 `3200 x 3200` projection 目前只运行了六个代表性 endpoint，也就是本节主表。未收尾的不是“完全没有 codec 对比”，而是还缺少 full-layer 的严格交叉实验：在同一个 probability model、同一个 tile/reset 边界和同一频率精度下，只替换 entropy engine。

#### 4.1.2 拟议的“模型 x 引擎”正交基准

后续实验应把任一完整无损码长拆成：

```text
L_total
  = -sum_i log2 p_theta(w_i | context_i)
  + Delta_engine
  + L_model
  + L_framing
  + L_integrity
```

其中第一项衡量 source model；`Delta_engine` 才是 Huffman、range/arithmetic、rANS、tANS/FSE 或 enumerative 相对该模型的实现冗余。若两种方法使用不同 context、不同分块或不同模型传输策略，就不能把 bpw 差归因于 entropy engine。

建议的 full-layer 对照矩阵为：

| 维度 | 必测设置 | 目的 |
|---|---|---|
| Probability model | global、per-row、row-cluster K=8/16/32 | 测 `H(W)` 到 `H(W | C)` 的条件信息 |
| Factorization | direct ternary、zero-mask + sign、可选 sparse index + sign | 判断三值分解是否只改实现，还是产生更便宜的 context |
| Entropy engine | canonical Huffman、range/arithmetic、rANS、tANS/FSE | 在冻结模型下比较 rate、table/state 和吞吐 |
| Exact diagnostic | per-row enumerative | 给出 type-class endpoint，不默认作为 runtime winner |
| Generic baseline | Zstd、LZMA；LZ4 只作高吞吐下界 | 检查 byte/dictionary structure 和工程速度边界 |
| Granularity | full row、固定 GEMM tile、独立多流 | 测随机访问、并行 decode 与 padding 开销 |

公平性要求是：同一批权重、同一遍历顺序、同一 block/tile、目标拟合模型全部随流发送，并分别报告 payload、model、framing、padding、checksum、table/state bytes、encode/decode throughput、首块延迟和随机访问粒度。通用 codec 自带 frame/dictionary 必须按实际字节计入。

这项扩展会显著增强实验完整性，但本身不是主要创新。ANS 已有成熟理论与高速实现路径，[原始 ANS 工作](https://arxiv.org/abs/0902.0271)给出了该编码族；[Zstandard 规范](https://www.rfc-editor.org/rfc/rfc8878.html)本身就组合了 Huffman 与 FSE；近期 [Shannonic](https://proceedings.mlsys.org/paper_files/paper/2026/hash/96f39c8de84678cb2a908cd52bfd7819-Abstract-Conference.html) 和 [Approaching Shannon Bound with Lossless LLM Weight Compression](https://arxiv.org/abs/2606.15789)也已把 ANS 用于 ML/LLM 权重。论文可成立的贡献仍应是 **BitNet-native row condition、信息来源归因、projection-adaptive exact/lossy allocation，以及可执行 fused backend**，而不是“使用了某个熵编码器”。

### 4.2 Task-aware ETPQ

Full projection ETPQ 的 frozen model-quality 结果为：

| Scenario | Complete bpw | Final activation NMSE | Wikitext PPL | C4 PPL | Gate |
|---|---:|---:|---:|---:|---|
| Q only | 1.037651 | 0.044018 | +4.479% | +2.929% | FAIL |
| K only | 1.085555 | 0.015672 | +2.511% | +1.606% | FAIL |
| V only | 1.093246 | 0.037472 | +0.587% | +0.273% | PASS |
| QKV joint | 1.072151 | n/a | +8.561% | +5.311% | FAIL |

**Insight D：** layer-output NMSE 不是可靠的跨 projection model-quality ranking。K 的 NMSE 显著低于 V，但 K-only 仍然失败。

**Insight E：** functional redundancy 是 projection-specific 的。统一给所有 Q/K/V 相同压缩策略不是合理默认值。

**Insight F：** full-scale singleton sparse corrections 在当前选择 split 上反而恶化 Q/K/V，因此被 gate 拒绝。crop 上的 sparse-correction 正信号不能自动外推到 full projection。

### 4.3 Exact residual 与 differential logic

- `0/1365` exact VQ/PQ residual streams 战胜同 source 的最佳 direct lossless codec。
- Exact COPY/NEG relation 随 segment length 指数衰减；大 tile 的 raw match 多由 zero segments 产生。
- 在 Q/K/V `16x128` windows 中，存在某种 exact route 的比例为 `97.0%/90.5%/95.25%`，但 source-level exact-term proxy 为正的只有 `0.5%/3.0%/3.5%`。
- 选定 DC crops 中，exact route 相对 direct 的 area change 从 V 的 `-17.298%` 到 K 的 `+17.941%`；Q 为 `+0.080%`，O exact collapse 为 `0%`。

**Insight G：** relation incidence、source term proxy、generic cell count 和 mapped area 是不同随机变量，不能互相替代。

**Insight H：** exact differential logic 并非理论上不可行，但它是局部 synthesis candidate，而不是全层 source-compression 原理。

### 4.4 Streaming hybrid state

Streaming hidden-state 实验给出 raw PQ4 的高 cosine，但 Fourier predictor、DLGN controller 和 conditional encoder-skip gate 均未通过。它研究动态 hidden state，不应与固定 BitNet weight 证据合并。当前不建议作为论文主线。

## 5. 创新性审计

### 5.1 与最新工作的关系

| 已有方向 | 代表工作 | 已覆盖内容 | 当前工作还能贡献什么 |
|---|---|---|---|
| Lossless neural weight coding | [DeepCABAC](https://arxiv.org/abs/1907.11900) | task-weighted quantization + CABAC | 不能声称 rate-distortion entropy coding 本身新 |
| Near-Shannon lossless inference | [Approaching Shannon Bound](https://arxiv.org/abs/2606.15789) | tile-aligned ANS、on-the-fly GPU decode、SGLang | native ternary row-conditioned source model，而非 ANS 本身 |
| Fused lossless GEMM | [ZipServ](https://arxiv.org/abs/2603.17435) | fixed-length parallel decode + fused GEMM | 只能将其作为 runtime 设计基准 |
| Task-aware VQ/AQ | [GPTVQ](https://arxiv.org/abs/2402.15319), [AQLM](https://arxiv.org/abs/2401.06118), [VPTQ](https://arxiv.org/abs/2409.17066) | Hessian/input-aware vector codebooks、residual/outlier | ternary-constrained conditional index model和严格 exact endpoint |
| General rate-distortion LLM compression | [Radio](https://arxiv.org/abs/2505.03031) | scalable rate-distortion allocation | 不能声称 rate-distortion formulation 本身新 |
| Mixed sensitivity allocation | [MXSens](https://arxiv.org/abs/2607.17733), [RateQuant](https://arxiv.org/abs/2605.06675) | layer/column/head mixed precision和反向注水 | projection-adaptive allocation 的一般思想不是新点 |
| Codebook-centric execution | [CodeGEMM](https://proceedings.neurips.cc/paper_files/paper/2025/hash/3151e460c41ba67dc55412861184ef35-Abstract-Conference.html), [VQ-LLM](https://arxiv.org/abs/2503.02236) | precomputed partial sums、fused VQ kernels | 可作为 lossy backend，不是算法 novelty |
| Ternary edge inference | [Bitnet.cpp](https://arxiv.org/abs/2502.11880), [TENET](https://arxiv.org/abs/2509.13765) | ternary packing、LUT compute、ASIC/FPGA dataflow | row-conditioned entropy和 mixed-fidelity routing |
| Fixed ternary ROM/hardwire | [TOM](https://arxiv.org/abs/2602.20662), [Unrolling TNN](https://arxiv.org/abs/1909.04509) | standard-cell ROM、固定 weight routing | direct hardwire 只能作为 baseline/局部 route |

### 5.2 当前证据支持的 contribution 层级

#### 已经成立的 insight contribution

1. 对 native ternary BitNet，把 lossless gain 因果归因到 row-distribution heterogeneity，而不是 column-order grammar。
2. 在同一研究框架中严格区分 `D=0` exact endpoint、task-aware lossy frontier 和 mapped topology cost。
3. 用 executable streams 验证 exact VQ residual 不如 direct conditional entropy coding。
4. Full-model substitution 显示 projection-local NMSE 不能替代模型质量门。
5. 标准单元结果显示 exact-route incidence 不能预测 mapped win。

这些 insight 足以支持一篇严谨技术报告，并可作为 characterization/workshop 投稿候选；论文级 novelty 仍需独立查新与同行评审确认。

#### 尚未成立但最有潜力的算法 contribution

```text
row-conditioned exact model
    + row-conditioned task-aware PQ index prior
    + projection/layer mixed-fidelity allocation
    + executable exact fallback
    + fused dual-backend inference
```

只有把这些部分实现并在全模型、多层和 runtime 上共同验证，才能形成强方法论文。当前不能把它写成已经完成的算法贡献。

### 5.3 当前创新性评级

| 路线 | 理论完整度 | 当前实验 | 候选差异性/查新状态 | 应用潜力 | 主线建议 |
|---|---|---|---|---|---|
| Direct hardwire/COPY-NEG | 中 | 功能强、系统弱 | 低 | 局部 | 降为 baseline |
| Signed CSE | 中 | crop synthesis Mixed | 低到中 | 局部 timing | 保留 ablation |
| Row-aware exact entropy | 高 | full projection 强 | 低到中，ANS 本身不新 | checkpoint/weight traffic 条件性高 | 作为 exact foundation |
| Current ETPQ | 中高 | layer-0 Mixed | 中低 | V projection 有希望 | 作为 lossy foundation |
| Streaming hybrid state | 中低 | Mixed/Negative | 中低 | 未建立 | 与主线分离 |
| Proposed RC-PATC | 中高 | exact/lossy 两侧信号已测，conditional-index 核心未测 | 候选中等，待独立查新与实现 | 条件性高 | 选为待证伪研究主线 |

## 6. 推荐主线：RC-PATC

### 6.1 问题定义

给定 projection/layer units `u in U`，为每个 unit 选择一种 representation mode：

```text
E: exact row-cluster entropy stream
P_j: task-aware ternary PQ operating point j
H: fixed hardwired implementation, only for fixed-device deployment
```

最初只允许 `E` 和 `P_j`，将 `H` 留作独立系统研究，避免混淆 rate 和 circuit cost。

### 6.2 Complete rate

对任一 unit 和 mode：

```text
R_u(m) = header
       + row-class labels/models
       + entropy states and framing
       + codebook
       + indices
       + sparse correction
       + padding and integrity fields.
```

所有选择必须使用实际 serialized bytes，不允许用 plug-in entropy 替代。

### 6.3 两级优化

第一层在 calibration/selection split 上构建每个 unit 的 physical rate-distortion frontier：

```text
F_u = {(R_u(m), D_u(m), decode_class_u(m))}.
```

第二层选择 mode assignment：

```text
minimize    sum_u R_u(m_u)
subject to  DeltaQuality({m_u}) <= epsilon
            decoder_memory <= B_table
            decode_time <= T_max.
```

因为 `DeltaQuality` 不可加，不能只按 `D_u/R_u` 贪心。推荐流程是：

1. exact mode 初始化；
2. 用 local frontier 生成候选替换；
3. 按收益筛选小 beam；
4. 在独立 selection sequences 上运行组合模型；
5. 检测 pairwise interaction；
6. 对选定 assignment 只运行一次 untouched final suite；
7. 任一 gate 失败即回退 exact mode。

### 6.4 Row-conditioned ETPQ

RC-PATC 的算法性核心不是 mode router，而是让 exact source model 和 lossy index model 共享 side information `C`：

```text
row histogram -> class C

exact mode:
    trit stream ~ p(t | C)

lossy mode:
    index stream ~ p(z | C)
    z* = argmin_z d_task(b, codeword_z)
                  + lambda[-log2 p(z | C)].
```

需要比较三种实现：

1. shared codebook + global index prior；
2. shared codebook + class-conditional index prior；
3. class-specific codebook + class-conditional prior。

第 2 种最值得先做，因为它只增加概率表，不线性复制 codebook。

### 6.5 Runtime backend

#### Exact path

```text
compressed row-class rANS tile
    -> warp/SIMD/table decode
    -> ternary packed tile
    -> ternary LUT/GEMM consumer
```

不应把完整权重先解压到 global memory。K=16 的 64 KiB symbol LUT 是当前起点，但 tile alignment、independent states 和 offset cost 必须重测。

#### Lossy path

```text
class-conditioned PQ indices
    -> codebook/Psum lookup
    -> precomputed codeword dot products
    -> accumulator
```

这一路应参考 CodeGEMM/VQ-LLM，而不是先重建 scalar ternary matrix。

### 6.6 为什么这条线比现有主线更强

1. 它把最强 exact insight 和最强 lossy insight 放进一个数学目标，而不是把三条路线并排展示。
2. 它有清晰的新假设：`I(Z;C) > 0`，并可通过真实/null source、physical bytes 和 ablation 直接证伪。
3. 它有安全默认值：任何不确定 unit 都回退 exact row-cluster stream。
4. 它自然适配 projection sensitivity，而不假设 Q/K/V 同质。
5. 它对应明确硬件：exact entropy consumer 与 codebook-centric consumer，而不是抽象 bpp。

## 7. 具体应用与性能机会

### 7.1 近期工程候选：BitNet ternary payload packaging

对模型下载、OTA 分发、SSD/flash footprint 和一次性 cold load，decode latency 可以被模型多次推理摊销。当前 layer-0 QKV K=16 row-cluster stream 已验证：

```text
4,915,481 bytes
1.280073 bpw
18.98% smaller than nominal 1.58-bpw accounting
bit-exact reconstruction
```

这些字节只覆盖三值 Q/K/V matrix containers，不覆盖 embedding、norm、scale、tokenizer 或其他非三值 checkpoint 状态。这个应用不需要先证明 fused GEMM，但仍需补全多层/全模型 rate、非三值 payload accounting 和 compiled CPU decode，才能形成产品级结论。

### 7.2 最有研究价值：low-batch memory-bound ternary inference

在部分 edge 或 low-batch decode 配置中，weight traffic 可能成为主要瓶颈；是否属于该 regime 必须由目标设备的 roofline、batch、shape 和实际访存测量确认。RC-PATC 的目标是：

- Q/K 或敏感层使用 exact conditional stream；
- V 或通过 gate 的单元使用低率 task-aware PQ；
- exact decode 和 codebook compute 均直接供给 GEMV/GEMM；
- 避免中间 scalar-weight materialization。

当前 layer-0 supported instance 为 `1.218991 bpw`，但没有 runtime speedup 证据。要称为“性能很好”的算法，至少必须满足：

```text
end-to-end memory saving > decoder metadata + scratch
fused kernel latency <= packed ternary baseline latency
full-model quality gate PASS
energy/throughput measured on the same device and batch regime
```

### 7.3 Fixed-model ASIC

Hardwire route只适合模型长期固定、NRE 可接受、ROM/SRAM traffic 显著的场景。TOM 已经说明这类设计有系统价值。当前项目更合理的角色是：将 synthesis-in-the-loop hardwire 作为 RC-PATC 之外的第三 backend，而不是论文的首要表示算法。

## 8. 下一阶段实验与 kill gates

### 共同计费与统计契约

- 除非单独声明，rate 分母固定为纳入比较的 ternary weight count；physical bytes 必须包含 payload、probability model、codebook、mode map、cluster ID、row/tile offset、stream state、framing、padding、correction、container header 和 integrity fields。
- Runtime memory 除 stream 常驻字节外，单独报告 decoder table/state 与 peak scratch；只有 `stream + resident metadata + peak scratch` 相对 baseline 有净收益时，才能声称 memory benefit。
- 每个 quality gate 在运行前冻结数据集、tokenization、sample count、calibration/selection/final split、随机种子、PPL/downstream 指标和容差；有采样波动时报告逐样本 bootstrap 置信区间或预注册的等价性容差。
- 所有百分比 saving 明确写出分母；所有 engine 对照冻结 source model、frequency precision、tile/reset boundary、framing 和 integrity policy。

### Phase A：先验证主假设，不先写大 kernel

1. 在所有层收集 Q/K/V/O/Up/Down 的 row-conditioned entropy 和 K=16/32 cluster rate。
2. 只对尚未触碰的新层 V projections 运行现有 ETPQ；使用新的 calibration/selection/final splits。
3. 比较 global prior 与 `p(z|C)` conditional prior 的 actual rANS bytes。
4. 对 real、per-row shuffle、matched-global 和 zero-mask/sign null 重复 `I(Z;C)` attribution。
5. 冻结 row-cluster model、tile/reset 边界和频率精度，在 full projection 上交叉比较 arithmetic、rANS 与 tANS/FSE；Huffman 和 enumerative 分别作为整数码长与 type-class diagnostic。

**Kill gate：** 以参与比较的全部 index 对应 weight count 为分母，并计入 class model、label、offset、state、padding 和 header 后，若 conditional prior 相对同配置 global prior 的 held-out aggregate physical gain 小于 `0.01 bpw`，或收益只在 calibration/selection split 出现，则不保留 row-conditioned lossy claim。

### Phase B：全模型 mode allocation

1. 以 exact row-cluster 为默认模型。
2. 构建 layer/projection candidate frontier。
3. 用 beam search 选择少量 V substitutions，并显式测试 interaction。
4. 在 untouched Wikitext、C4 和 downstream/reasoning suite 上评估最终 assignment。

**Kill gate：** 分母固定为同一纳入层集合的 full exact row-cluster container bytes；mixed stream 计入全部 codebook、mode map、class table、correction、offset 和 header。若最终模型相对该 exact baseline 的 physical-byte saving 小于 `5%`，或任一预注册 PPL/downstream quality gate 超出容差，则 RC-PATC 只保留 characterization 结论。

### Phase C：runtime

1. 编译 CPU SIMD row-cluster rANS/tANS decoder。
2. 实现 tile-offset、independent-state 和 fused ternary consumer。
3. 为 PQ path 接入 codebook-centric partial-sum kernel。
4. 比较 packed ternary Bitnet.cpp-style baseline、exact entropy、lossy PQ 和 RC-PATC。

**Kill gate：** 若同一 device、batch、shape、线程和 warm/cold policy 下，计入 table/state 初始化与 peak scratch 的 fused path 不能达到 packed ternary baseline 的 `0.95x` steady-state throughput，或实测 energy 与外存 byte traffic 均无净收益，则不做 runtime superiority claim。

### Phase D：硬件研究

仅在 Phase A/B/C 通过后，比较：

- entropy decode + ternary compute；
- codebook compute；
- direct hardwire/ROM；
- SRAM/ROM packed ternary baseline。

所有结果必须使用同一 process、clock、I/O boundary、activation format 和 memory assumption。

**Kill gate：** 首先要求 formal/bit-exact equivalence 和所有 target-clock runs 无负 slack；随后至少在三个预注册代表层中有两个满足以下任一条件，才继续硬件主张：`mapped area <= 0.95x` 且 critical delay 不劣于 `1.02x` baseline，或 `critical delay <= 0.95x` 且 mapped area 不劣于 `1.02x` baseline。否则硬件路线只报告 Negative/Mixed，不声称 area、timing 或 PPA 改善。

## 9. 论文准备度

### 当前可形成的稿件

一篇严谨的技术报告或 characterization paper 已经成立，中心结论是：

> Native ternary BitNet weights contain substantially more usable information in row-conditioned symbol statistics and projection-specific task tolerance than in long exact logical patterns.

它的价值在于完整 positive/negative evidence 和清晰边界，而不是宣称一个组件首创。

### 尚不足以支撑的强稿件

当前不够支撑以下标题级 claim：

- 首个 BitNet lossless entropy inference system；
- 首个 task-aware VQ codec；
- 首个 fixed ternary hardwire accelerator；
- 全模型低于 1.22 bpw 且质量无损；
- runtime/PPA improved。

### 完成 RC-PATC 后可能成立的 contribution set

1. **Theory/measurement：** native ternary row class 同时降低 exact trit entropy 和 lossy PQ index entropy。
2. **Algorithm：** conditional ECVQ + projection-adaptive exact fallback，在完整 physical rate 下优化全模型 assignment。
3. **System：** dual-path fused exact/PQ inference backend，不 materialize scalar weights。
4. **Evaluation：** 多层、全模型、null-source attribution、untouched quality、runtime 和 hardware co-measurement。

## 10. 最终主张边界

### 现在可以说

- Full layer-0 Q/K/V 的 complete exact aggregate rate 达到 `1.263964 bpw`。
- 16-table row-cluster rANS 达到 `1.280073 bpw`，距 enumerative `0.016109 bpw`。
- 在当前 full layer-0 Q/K/V 固定张量的经验抽样定义下，`0.196-0.291 bpw` 的 plug-in entropy difference 可归因于 row identity 对 trit distribution 的信息；该数值不自动外推到其他层或模型。
- V-only full-projection ETPQ 在两个冻结小型 PPL 集合上通过 `1%` gate；Q/K/joint 失败。
- Q/K exact + V lossy 的 layer-0 组合为 `1.218991 bpw`，其质量等于已测 V-only scenario。
- Exact logical reuse 是局部、synthesis-sensitive opportunity，而非普遍 source codec。

### 现在不能说

- 全 BitNet 模型达到 `1.218991 bpw`。
- Row-conditioned ETPQ 已经优于 global ETPQ。
- Fused entropy/PQ inference 已经加速。
- Hardwired logic 已经降低 full-layer area、power 或 latency。
- 当前组件本身构成强首创算法。

## 11. 结论

现有工作已经回答了一个重要问题：BitNet 权重看起来随机时，仍然有哪些信息可用？答案不是单一的“可压缩”或“不可压缩”。

```text
exact storage:
    information is mainly in row-conditioned trit statistics

lossy representation:
    information is mainly in task-distortion anisotropy

exact logic:
    opportunity is local and synthesis-dependent
```

因此最合理的待证伪研究主线不是继续扩大 shared logic decoder，也不是独立优化某个 VQ 点，而是检验一个 **row-conditioned、projection-adaptive、exact-fallback 的 ternary rate-distortion compiler**。它由当前最强的两类证据启发，但 `p(index | row_class)`、跨层 allocation 和 runtime backend 仍是必须分别通过实验的假设。

## 12. 本仓库证据入口

- [Current Methods and Results](../CURRENT_METHODS_AND_RESULTS.md)
- [Research Mainline](RESEARCH_MAINLINE.md)
- [Random Ternary PQ/VQ Analysis](../RANDOM_TERNARY_PQVQ_ANALYSIS.md)
- [Full-Projection Validation](../results/mainline_full_projection_v1/MAINLINE_FULL_PROJECTION_REPORT.md)
- [Lossless Codec Boundaries](LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md)
- [Entropy-Constrained Task-PQ](ENTROPY_CONSTRAINED_TASK_PQ.md)
- [Synthesis-Calibrated V4 Audit](../results/synthesis_calibrated_vq_v4/scientific_audit_report.md)
- [Mainline Sole-Reviewer Rereview](../reviews/mainline_full_projection_rereview.md)
