# BitNet Ternary Mainline Technical Report Sole Review

## PASS / FAIL

**CURRENT FINAL VERDICT: PASS**

**Required fixes: 7/7 CLOSED**

The Final Rereview at the end of this document supersedes the initial verdict below.

## Initial Review History

### Initial Verdict

**FAIL**

数值与文件边界审计为 **PASS**，但报告整体尚不能通过最终 claim-boundary 审核。阻塞项不是实验数据错误，而是两处关键表述把尚未隔离或尚未实现的机制写得比本地证据更强：

1. `row class -> lossy PQ index prior` 仍是待验证假设，不是 verified signal；
2. crop 上 global arithmetic、Huffman 与 rANS 的差值是完整 codec 差值，不是严格隔离的 entropy-engine redundancy。

本轮仅静态核对以下本地证据，未联网、未运行远程任务：

- `docs/BITNET_TERNARY_MAINLINE_TECHNICAL_REPORT.md`
- `results/lossless_entropy_boundaries_v3/lossless_codec_results.csv`
- `results/mainline_full_projection_v1/remote_snapshot_v3/lossless/full_qkv/lossless_codec_results.csv`
- `results/mainline_full_projection_v1/MAINLINE_FULL_PROJECTION_REPORT.md`
- `CURRENT_METHODS_AND_RESULTS.md`

## Major Issues

### 1. RC-PATC 的核心条件先验被错误地靠近 verified 层级

报告执行结论称 RC-PATC “连接两类已经验证的信号”，并把 `row class` 同时写成 exact trit stream 和 lossy index stream 的 side information。现有本地证据只验证了：

- row identity/class 对 exact ternary symbol distribution 有信息；
- task-aware ETPQ 的模型质量具有 projection-specific sensitivity，当前仅 V-only 通过冻结 PPL gate。

本地结果没有给出 `I(Z;C)`、`p(z|C)` 的物理码率、global-prior 对 conditional-prior 的配对实验，或 class-conditioned ETPQ stream。报告自身在第 6.6 节把 `I(Z;C) > 0` 正确称为“新假设”，第 8 节 Phase A 也把该实验列为待完成事项。因此，执行结论与后文证据等级自相矛盾。

RC-PATC 可以被推荐为下一条研究主线，但目前只能写成：**由 verified exact row signal 和 verified projection sensitivity 所激发、其 lossy conditional-index 核心仍待验证的 hypothesis**。在 `I(Z;C)` 及净物理码率收益完成前，不能把 RC-PATC 的算法核心标成 supported inference，更不能作为已成立的创新贡献。

### 2. 18-codec crop 的 engine 归因存在可观察混杂

第 4.1.1 节所有聚合数值都正确：

- global Huffman / arithmetic / rANS：`1.478320 / 1.471016 / 1.470807 bpw`；
- arithmetic 与 rANS 差 `0.000208333 bpw`；
- Huffman 与 rANS 差 `0.007513021 bpw`。

但 CSV 明确显示，这三行并未严格冻结同一个可执行概率模型和 framing：

- Huffman/arithmetic 使用 `global ternary histogram`；
- rANS 使用 `quantized global ternary histogram`；
- Huffman/arithmetic 计入 `64` framing bits，而 rANS 为 `0`；
- payload、padding 与 engine-specific state 也不同。

所以这些数值只能支持“在当前完整容器实现中，三个 global codec 的总码率很接近”，不能把差值严格归因为 `Delta_engine`。第 4.1.2 节提出的 model x engine full-layer benchmark 正是解决该混杂的未来实验，不能反过来当作已经完成的归因证据。

## Minor Issues

1. **互信息应明确为 empirical plug-in statistic。** `I(T;R)=H(T)-H(T|R)` 的公式与 Q/K/V 数值正确，但建议统一写成 `\hat H`、`\hat I`，并说明它描述当前固定张量及采样定义，不是未经模型假设即可外推的 population source law。

2. **“K=16 捕获绝大多数信息”需要限定比较口径。** `1.280073` 距 enumerative `1.263964` 为 `0.016109 bpw`，数值正确；但这是不同完整 executable endpoints 的 rate-gap 解释，不是对 `I(T;R)` 的无混杂直接估计。建议写成“在测得的 complete-rate gap 口径下捕获大部分收益”。

3. **`1.218990625 bpw` 的算术正确，但首处边界还可更醒目。** `1,663,390 + 1,618,179 + 1,399,355 = 4,680,924` bytes，对 `30,720,000` 个 QKV trits 得到精确的 `1.218990625 bpw`；相对 K=16、enumerative 和名义 1.58 的三个百分比也正确。这是三个 standalone matrix-stream 字节数的 layer-0 组合推论，不是统一 hybrid container、全层集合或完整 checkpoint 的实测结果。报告后文已有 caveat，建议在数字首次出现处直接附上。

4. **crop/full boundary 正确，但流数量可避免歧义。** crop CSV 是 `18 codecs x 3 real projections = 54` 个 real streams；完整 full-projection CSV 是 `6 codecs x 3 projections = 18` 个 streams。报告当前两个“18”的用法分别正确，最好显式写出乘法关系。

5. **horizontal grammar 的结论应保持 tested-model 限定。** crop null controls 与 order-0/1/2 结果支持“当前排列和已测短程模型没有额外收益”，但不能排除所有更长上下文或其他重排下的结构。报告大体使用“没有证据”措辞，应在摘要性句子中保持同样限定。

6. **创新性只能给 candidate-differentiator 结论。** 指定的本地实验文件能支持技术差异和负结果，不能独立验证论文级 novelty。报告已写“待查新与实现”，但“当前工作的独特价值”等措辞应改为“候选差异点”，直至完成独立 prior-art 核查和 RC-PATC 实现。

7. **应用判断仍是条件命题。** “edge/low-batch 中 weight traffic 是主要瓶颈”需要由目标设备、batch、算术强度和 roofline 测量确认。当前可称 candidate regime，不能称已验证应用优势；报告列出的 fused-kernel 条件是合理的。

8. **kill gates 基本可执行，但还缺统一分母和硬件终止条件。** Phase A/B/C 已有定量门槛；应预注册 physical-rate 分母、mode-map/table/state/scratch 计费、质量指标及统计容差。Phase D 目前只有公平比较条件，没有明确 GO/NO-GO 数值门。

## Claim-by-Claim Audit

| Claim | Verdict | Local evidence finding |
|---|---|---|
| 18-codec crop 表的 aggregate bpw | PASS | 18 个 codec 各有 3 个 `64x3200` real rows；54 行均 `PASS` 且 exact roundtrip；表内所有六位小数匹配 CSV 算术平均 |
| Crop arithmetic/rANS/Huffman 差值 | PASS, numeric only | `0.000208333` 与 `0.007513021 bpw` 均可复算，但不是纯 engine ablation |
| Crop 的最佳 measured endpoint | PASS | per-row enumerative 为 `1.2027604167 bpw`；K16 为 `1.2206510417 bpw` |
| Crop 不能替代 full projection | PASS | 报告明确限定 `64x3200` 只用于候选筛选 |
| Full QKV 六个 endpoint | PASS | `1.600071875 / 1.5049013021 / 1.347615625 / 1.2849471354 / 1.2800731771 / 1.2639640625 bpw` 均匹配 full CSV |
| Crop/full ordering boundary | PASS | 六个共同 endpoint 的排序一致，但绝对码率不同；报告没有把 crop 数值外推为 full 结果 |
| Row mutual-information 公式与数值 | PASS with qualification | 数学关系成立，数值与本地报告一致；应明确为 fixed-tensor plug-in estimate |
| Row heterogeneity 是主要 measured exact signal | PASS within tested controls | crop null controls、per-row rates和 full real rates共同支持；不能外推为排除所有可能的高阶结构 |
| `1.218990625 bpw` Q/K exact + V lossy | PASS as supported inference | 字节和百分比复算正确；Q/K bit-exact 使模型差异等于已测 V-only substitution，但该组合未作为统一 container/runtime 实验运行 |
| `p(z|C)` 已被 row 证据支持 | FAIL | 本地证据没有 conditional-index rate 或 `I(Z;C)` 结果；这是 Phase A hypothesis |
| RC-PATC 已形成强算法闭环 | PASS as negative claim | 报告明确写“尚无”并要求实现、跨层、全模型和 runtime 验证 |
| RC-PATC 的 novelty 已成立 | NOT ESTABLISHED | 本地实验文件不能验证 novelty；报告应只保留 proposal/candidate-differentiator 定位 |
| Packaging、runtime、ASIC 应用 | PARTIAL | storage opportunity 有实测 rate；compiled throughput、端到端系统收益和 full-layer PPA 均未建立，报告多数 caveat 正确 |

## Required Fixes

1. 重写执行结论中 RC-PATC 的证据句：把 verified exact row signal、verified projection sensitivity 与 hypothesized `p(z|C)` 分开。
2. 将第 4.1.1 节“同一 global model/主要隔离 engine redundancy”改为“同一 global marginal family 下的完整 codec 对照”，并明确 quantization、framing 和 state 混杂。
3. 明确第 4.1.2 节是 proposed benchmark，只有冻结 model、precision、tile/reset、framing 后才允许报告 `Delta_engine`。
4. 把互信息数值统一标记为 empirical plug-in estimates，并限制其统计外推范围。
5. 在 `1.218990625 bpw` 首次出现处注明：layer-0 QKV、三个 standalone matrix streams、mixed exact/lossy supported inference、非统一 container、非完整 checkpoint。
6. 将“独特价值/中等创新”等肯定措辞降为 candidate differentiator，直到独立查新和 RC-PATC 实现完成。
7. 为 Phase A/B/C 补齐物理字节分母、全部 metadata/scratch 计费和预注册质量统计规则；若保留 Phase D，则增加明确的硬件 kill gate。

完成第 1 至第 3 项后，报告的核心数值和 crop/full 证据链无需重跑即可通过静态数值复审。RC-PATC 的方法性 claim 则必须等待 `I(Z;C)`、class-conditional executable streams、跨层 allocation 和 runtime 实验，不能通过文字修订升级证据等级。

## Final Rereview

**Final verdict: PASS**

本节是对修订后 `docs/BITNET_TERNARY_MAINLINE_TECHNICAL_REPORT.md` 的最终静态复审，并取代本文件顶部的初始 FAIL 判定。本轮未联网、未运行远程任务，也未扩大证据范围。原 Required Fixes 已全部关闭，状态为 **7/7 CLOSED**。

| Required fix | Status | Rereview finding |
|---|---|---|
| 1. RC-PATC hypothesis boundary | CLOSED | 执行结论现已分别标注 verified exact row heterogeneity、observed projection sensitivity 和尚未验证的 `p(index | row_class)`；`I(Z;C)>0` 明确保留为可证伪 hypothesis |
| 2. Complete-codec vs pure-engine attribution | CLOSED | 第 4.1.1 节改为 global marginal-family complete-codec 对照，并明确 rANS histogram quantization、framing/state 混杂；不再把现有差值写成纯 `Delta_engine` |
| 3. Proposed frozen benchmark | CLOSED | 第 4.1.2 标题及正文明确为拟议 benchmark，并要求冻结 source model、frequency precision、tile/reset、framing 和 integrity policy 后才进行 engine 归因 |
| 4. Plug-in mutual information | CLOSED | 第 3.2/3.3 节统一使用 `H_hat`、`I_hat`，明确限定为当前固定张量的 empirical plug-in statistic，并禁止无条件外推到其他层或模型 |
| 5. First-occurrence `1.218990625` scope | CLOSED | 数字首次出现前已注明 layer-0 Q/K/V、三个 standalone matrix streams、mixed exact/lossy supported inference、非统一 hybrid container、非完整 checkpoint |
| 6. Candidate-differentiator language | CLOSED | “独特价值/已成立创新”措辞已降为可检验候选差异点；RC-PATC 标为待独立查新、实现和证伪的研究主线 |
| 7. Shared accounting/statistics and Phase-D kill gate | CLOSED | 第 8 节新增统一 physical-byte、metadata、mode-map、table/state、scratch 与统计契约；Phase A/B/C 分母和 gate 更明确；Phase D 新增 equivalence、timing、area/delay 的数值 GO/NO-GO 门 |

### Final Major Issues

None.

### Final Minor Issues

None blocking. RC-PATC 的 conditional-index 收益、跨层 allocation、runtime 和 full-layer hardware benefit 仍未建立，但修订报告已把它们正确列为 future hypotheses/experiments，而不是当前结果。

### Final Recommendation

该报告现可作为 evidence-first technical/characterization report 通过。此 **PASS** 仅确认数值、证据等级、归因边界、应用条件与 kill-gate 表述已经自洽，不代表 RC-PATC 算法、运行时优势、全模型码率或硬件 PPA 已获验证。
