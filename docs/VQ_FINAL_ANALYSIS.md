# VQ Hardwired Codebook Final Analysis

## 1. Executive Summary

The experiment validates a complete software-to-RTL flow for ternary VQ
codebooks:

```text
real BitNet ternary weights
  -> VQ codebook and indices
  -> direct / Signed-CSE hardwired codebook arithmetic
  -> runtime partial-sum selection
  -> Python and VCS validation
  -> Yosys and Design Compiler analysis
```

Functional validation is PASS. The joint research hypothesis is currently
NO-GO because no evaluated configuration simultaneously satisfies the rate
and layer-output error gates, and selected perplexity evaluations also fail.

The hardware result is conditionally positive. A `d=16, K=64` codebook tile
becomes smaller than the scalar runtime ternary baseline when reused across
enough rows, reaching 24.61% mapped-area reduction at `R=128`. That exact
codebook is too inaccurate for model use, so this hardware win cannot be
promoted to an overall result.

## 2. Scope And Boundaries

Model:

```text
bitnet_b1_58-3B
```

Software sweep:

- layers 0, 10, 20, and 25;
- q/k/v/o/up/down projections;
- `d in {8, 16, 32}`;
- `K in {16, 32, 64, 128, 256}`;
- weight-MSE, activation-diagonal, and product-VQ objectives;
- escape fractions `0, 0.01, 0.05, 0.1`.

The 2,400 published rate/error rows come from 600 trained artifacts and four
escape settings. The experiment does not include full-model VQ retraining,
post-layout PPA, index SRAM, activation SRAM, inter-group accumulation,
pipeline registers, or physical routing.

## 3. Rate And Distortion

The practical rate is:

```text
index bits
+ codebook payload
+ metadata
+ escape bitmap
+ exact escaped ternary payload
```

Ideal entropy and local-palette estimates are reported separately. They do not
replace practical rate.

Ternary codebook and escape payloads are charged at `log2(3)` bits/trit,
matching the raw ternary reference and assuming efficient packed base-3
storage. No serialized storage codec is implemented, so the rate is an
accounting result rather than a measured file size.

Results:

```text
rows below 1.2 bpw:                 2,218 / 2,400
rows with output NMSE below 1e-3:  0 / 2,400
joint Phase-A pass:                 0 / 2,400
```

Best row below `1.2 bpw`:

| Field | Value |
|---|---:|
| Artifact | `layer25_k_proj_d8_k64_activation_diag_s24769958` |
| Escape fraction | 0.10 |
| Practical rate | 1.120673 bpw |
| Weight MSE | 0.234114 |
| Exact weight fraction | 0.794004 |
| Output NMSE | 0.028842 |
| Output cosine | 0.992473 |

The no-escape version of the same codebook is:

```text
practical_bpw         = 0.917934
weight_exact_fraction = 0.751160
output_nmse           = 0.047732
output_cosine         = 0.989545
```

Activation-aware training beats its matched weight-MSE configuration in all
384 matched rows. The median output-NMSE reduction is 54.23%. This is a strong
objective-level improvement but is insufficient to pass the absolute error
gate.

For the 600 no-escape artifacts, ideal entropy saves an average of
`0.04144 bpw` over fixed-width indices, with median `0.03283` and maximum
`0.16930`. Local palettes are worse on average: mean delta `+0.08913 bpw`,
median `+0.03879`, with a best case of only `-0.01217 bpw`.

## 4. Single-Projection Model-Level Perplexity

Selected single-projection substitutions were evaluated on C4 and WikiText-2
using 8 sequences of length 2,048.

| VQ point | Rate | C4 PPL increase | WikiText-2 PPL increase |
|---|---:|---:|---:|
| `d=8, K=64`, weight MSE | 0.765559 | +20.54% | +23.68% |
| `d=8, K=256`, weight MSE | 1.079658 | +5.82% | +6.35% |
| `d=8, K=64`, activation-aware | 0.765560 | +16.48% | +19.46% |

The selected PPL rows are different codebook hashes from the main hardware
exemplar. They are reported as model evidence, not attached to unrelated
Pareto rows. No escape-enabled row inherits a no-escape PPL result.

## 5. Source-Level Codebook Arithmetic

Three real codebooks were emitted:

| Codebook | Direct terms | CSE terms | Term reduction | Direct tree adders | CSE tree adders |
|---|---:|---:|---:|---:|---:|
| layer 0 q, `d=16,K=64` | 637 | 352 | 44.74% | 574 | 289 |
| layer 10 down, `d=16,K=64` | 556 | 320 | 42.45% | 492 | 256 |
| layer 25 k, `d=8,K=64` | 356 | 202 | 43.26% | 293 | 139 |

Width-aware CSE also lowers the explicit adder-width sum:

```text
layer 0:  7,462 -> 3,596
layer 10: 6,396 -> 3,183
layer 25: 3,516 -> 1,676
```

These are structural source metrics, not PPA.

## 6. Codebook Engine Synthesis

Design Compiler, 2 ns virtual combinational constraint:

| Codebook | Method | Area | Delay | Area vs direct | Delay vs direct |
|---|---|---:|---:|---:|---:|
| layer 0 q, d16 | Direct | 6,072.32 | 1.324 ns | baseline | baseline |
| layer 0 q, d16 | Signed CSE | 6,058.96 | 1.172 ns | -0.22% | -11.49% |
| layer 0 q, d16 | Width-aware CSE | 5,943.42 | 1.183 ns | -2.12% | -10.67% |
| layer 10 down, d16 | Direct | 5,436.27 | 1.088 ns | baseline | baseline |
| layer 10 down, d16 | Signed CSE | 5,525.73 | 1.138 ns | +1.65% | +4.62% |
| layer 10 down, d16 | Width-aware CSE | 5,489.32 | 1.123 ns | +0.98% | +3.21% |
| layer 25 k, d8 | Direct | 2,641.84 | 1.118 ns | baseline | baseline |
| layer 25 k, d8 | Signed CSE | 2,592.95 | 1.106 ns | -1.85% | -1.05% |
| layer 25 k, d8 | Width-aware CSE | 2,710.01 | 1.040 ns | +2.58% | -6.95% |

The source CSE reduction does not translate monotonically into mapped area.
DC logs show design simplification, resource sharing, mapping, delay, leakage,
and global optimization on the direct RTL as well. The direct implementation
already exposes arithmetic that the synthesis tool can share and resize.

## 7. Integrated VQ Tile

The integrated tile computes all `K` hardwired partial sums once and selects
one for each of `R` output rows. The scalar baseline uses a runtime 2-bit
ternary coefficient per scalar term. Neither side includes runtime storage.

Layer-0 q, `d=16,K=64`, width-aware VQ:

| R | Scalar area | VQ area | VQ area change | Scalar delay | VQ delay | VQ delay change |
|---:|---:|---:|---:|---:|---:|---:|
| 8 | 3,613.93 | 8,605.93 | +138.13% | 1.568 ns | 1.412 ns | -9.97% |
| 32 | 14,157.99 | 17,192.57 | +21.43% | 1.779 ns | 1.680 ns | -5.57% |
| 64 | 28,274.78 | 27,982.71 | -1.03% | 1.979 ns | 1.832 ns | -7.40% |
| 128 | 66,755.18 | 50,329.06 | -24.61% | 1.982 ns | 1.991 ns | +0.45% |

Vectorless power at `R=128` is `32.785 mW` for scalar and `20.862 mW` for
VQ. This is a synthesis estimate without switching activity and is not used
as a power-success claim.

A linear fit over `R={8,32,64}` gives approximately:

```text
scalar area ~= 81 + 440.4 * R
VQ area     ~= 5948 + 345.5 * R
```

The inferred break-even is around `R=63`, consistent with the measured
`R=64` crossing. At `R=128`, the scalar mapped area grows above that simple
fit under the 2 ns constraint. Timing/fanout-driven mapping is a plausible
explanation, but this remains an inference until physical implementation.

The model-favorable layer-25 `d=8,K=64` codebook does not share this hardware
behavior at `R=64`:

```text
scalar area = 13,283.30
VQ area     = 23,450.62
area change = +76.54%
delay change = +14.65%
```

For this shape, selector cost per row exceeds the cheaper d8 scalar arithmetic,
so increasing reuse alone is unlikely to create a crossing without changing
`K`, selector structure, or the comparison boundary.

## 8. RTL And Chisel Validation

Python-generated RTL:

- three real codebooks;
- 36 vectors per codebook;
- direct, Signed CSE, and width-aware outputs;
- integrated direct/CSE/width-aware selector systems;
- 10,368 comparisons per codebook.

Chisel:

- Chisel 7.11.0, Scala 2.13.18;
- direct and Signed-CSE codebook engines plus selector;
- CIRCT emission PASS;
- local ChiselSim FAIL due the Windows/POSIX simulator-launch environment;
- independent VCS validation PASS.

VCS result:

```text
Python codebooks: 3 * 10,368 = 31,104 comparisons
Chisel suite:                    3,200 comparisons
Total:                          34,304 comparisons
Functional failures:                 0
```

All comparisons are four-state checks against generated Python oracles.

Yosys generic mapping passes 7/7 designs. For the layer-0 exemplar:

```text
Python direct engine:       18,232 generic cells
Python Signed CSE:          15,855
Python width-aware CSE:     15,652
Chisel direct engine:       21,237
Chisel Signed CSE:          15,575
Python selector R32:        56,020
Chisel selector R32:        51,004
```

These are generic Yosys/ABC topology counts, not standard-cell PPA.

## 9. EDA Warning And Tool Audit

All nine standalone codebook-engine rows and all integrated VQ rows pass the
strict DC health gate. Scalar baselines are retained as `WARN` because of a
conservative `LINT-1`, while having zero check-design, timing, constraint,
black-box, and error-line failures.

Accepted VQ warnings are structurally audited:

- complete explicit zero codewords;
- lane-local selector sign extension;
- exhaustive selector default pruning;
- child output pruning caused by selected code indices;
- pure wire feedthrough in emitted netlists;
- codebook-engine bit sharing with matching source hash and complete output
  assignments.

Malformed local payloads are rejected and recovered from the archived remote
payload before parsing.

## 10. Final Decision

```text
Software rate accounting:             PASS
Layer-output quality gate:            FAIL
Selected perplexity gate:             FAIL
Python/Chisel RTL functionality:       PASS
Codebook engine synthesizability:     PASS
High-R d16 hardware amortization:      Positive
Quality-usable d8 hardware result:     Negative
Overall VQ + hardwired codebook GO:    NO-GO
```

The current result supports the hardware mechanism, not the proposed
sub-1.58-bit inference claim. The strongest next experiment is a joint
software/hardware sweep over smaller `K`, per-projection `d/K`, frequency-aware
or hierarchical selectors, and activation/task-aware codebook training. Only
configurations that pass model quality should proceed to pipelining and
physical PPA.
