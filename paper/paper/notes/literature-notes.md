# Literature Notes And Claim Guardrails

These notes record how each cited primary source is used. They are not a
survey. Bibliographic metadata is kept in `ref.bib`; the links below point to
the paper or official proceedings page used for verification.

## Native Ternary Models

| Key | Source | Role in this draft | Claim guardrail |
|---|---|---|---|
| `ma2024bitnet` | [BitNet b1.58](https://arxiv.org/abs/2402.17764) | Establishes native `{-1,0,+1}` weights and the 1.58-bit reference | Does not imply a fixed hardwired implementation or a complete codec |
| `ma2025bitnet2b4t` | [BitNet 2B4T](https://arxiv.org/abs/2504.12285) | Checkpoint/model context | This draft evaluates selected layer-0 crops, not the report's complete quality suite |

## Task-Aware Scalar And Vector Quantization

| Key | Source | Mechanism used for positioning | Boundary |
|---|---|---|---|
| `frantar2022gptq` | [GPTQ](https://arxiv.org/abs/2210.17323) | Second-order post-training distortion | Scalar/multi-bit PTQ is not a ternary hardwired codec |
| `lin2023awq` | [AWQ](https://arxiv.org/abs/2306.00978) | Activation-derived salience | Salient-channel scaling does not establish complete-stream rate |
| `vanbaalen2024gptvq` | [GPTVQ](https://arxiv.org/abs/2402.15319) | Hessian-aware vector distortion and dimensionality | Runtime VQ evidence does not prove favorable fixed-logic cost |
| `egiazarian2024aqlm` | [AQLM](https://arxiv.org/abs/2401.06118) | Additive codebooks and input-aware optimization | Multiple codebooks add indices and decoder arithmetic that must be charged |
| `tseng2024quipsharp` | [QuIP#](https://arxiv.org/abs/2402.04396) | Incoherence processing and lattice codebooks | A transform is not free in a direct ternary fabric |
| `tseng2024qtip` | [QTIP](https://proceedings.neurips.cc/paper_files/paper/2024/hash/6de2e84b8da47bb2eb5e2ac96c63d2b0-Abstract-Conference.html) | Trellis codes enlarge effective code dimension | Computed decoding differs from compile-time add/sub/skip topology |

These papers justify the statement that VQ can exploit nonzero
rate-distortion and task anisotropy even when channel-order smoothness is weak.
They do not justify a lossless or hardware-positive claim for this repository.

## Sparse And Low-Rank Error Protection

| Key | Source | Mechanism used for positioning | Boundary |
|---|---|---|---|
| `dettmers2023spqr` | [SpQR](https://arxiv.org/abs/2306.03078) | Sparse outlier protection | Outlier payload and positions must be included in rate |
| `kim2024squeezellm` | [SqueezeLLM](https://proceedings.mlr.press/v235/kim24f.html) | Dense-plus-sparse quantization | Its empirical result is not imported into the BitNet crop table |
| `saha2024caldera` | [CALDERA](https://arxiv.org/abs/2405.18886) | Low-rank plus low-precision decomposition | Low-rank factor rate is only an estimate in this draft |
| `guo2024lqlora` | LQ-LoRA, ICLR 2024 | Quantized matrix plus low-rank factors | Finetuning evidence is not evidence for exact ternary residual coding |
| `zhang2024qera` | [QERA](https://arxiv.org/abs/2410.06040) | Data-aware quantization-error reconstruction | The current rank sweep is a bounded ablation, not a general rejection of low rank |

These sources motivate `W_VQ + S_sensitive + UV^T_optional`. The repository's
measured result selects sparse correction by default only for the tested
native-ternary residuals.

## Fixed-Weight And Ternary Hardware

| Key | Source | Closest prior contribution | Novelty restriction |
|---|---|---|---|
| `tridgell2019unrolling` | [Unrolling Ternary Neural Networks](https://arxiv.org/abs/1909.04509) | Embeds ternary weights in adder-tree topology and routing | Direct hardwiring is prior art, not this paper's novelty |
| `wang2019lutnet` | [LUTNet](https://arxiv.org/abs/1910.12625) | Learns FPGA LUT configurations | LUT co-design differs from post-training fixed BitNet compilation |
| `umuroglu2020logicnets` | [LogicNets](https://arxiv.org/abs/2004.03021) | Co-designs truth-table networks and circuits | Source truth-table count is not mapped cost |
| `guan2026tom` | [TOM](https://arxiv.org/abs/2602.20662) | Synthesizes ternary contents into standard-cell combinational ROM and uses factoring | Logic ROM and synthesis CSE are prior art |
| `geens2026lutaccelerators` | [ISPASS hardware generator](https://arxiv.org/abs/2604.25183) | Synthesis-validated ternary LUT design-space exploration | Analytical hardware models require mapped calibration |
| `huang2025tenet` | [TENET](https://arxiv.org/abs/2509.13765) | Sparsity-aware LUT-centric ternary accelerator | Full accelerator gains are not comparable to selected RTL crops |
| `oh2026tsar` | [T-SAR](https://past.date-conference.com/proceedings-archive/2026/DATA/705.pdf) | CPU SIMD ternary reorganization | Programmable CPU lookup behavior is not fixed-model logic |
| `park2025codegemm` | [CodeGEMM](https://proceedings.neurips.cc/paper_files/paper/2025/hash/3151e460c41ba67dc55412861184ef35-Abstract-Conference.html) | Co-designs codebook GEMM arithmetic and data movement | Model bits alone do not establish hardware savings |

The manuscript therefore positions its contribution as a bounded empirical
characterization: it puts complete rate, held-out distortion, and matched
mapped cost into one decision policy and retains contradictory results. It
does not claim invention of hardwired ternary compute, logic ROM, LUT mapping,
or common-subexpression elimination.

## Information Theory

| Key | Source | Use |
|---|---|---|
| `shannon1948communication` | Claude Shannon, "A Mathematical Theory of Communication" | Separates exact entropy from lossy rate-distortion reasoning |

For a uniform ternary source under symmetric Hamming distortion, the draft
uses `R(D) = log2(3) - H2(D) - D` on `0 <= D <= 2/3`. This analytical statement
is kept separate from the measured complete byte-stream rates.
