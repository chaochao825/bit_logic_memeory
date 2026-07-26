# Current Methods and Results

This document is the consolidated status of the checked-in experiments as of
2026-07-27. It separates functional validation, structural opportunity,
model-quality evidence, and synthesis evidence so that a PASS in one category
is not promoted into a broader hardware claim.

## Executive Decision

The fixed-model ternary generation and verification flow is functional. Exact
hardwiring, pair fusion, Signed CSE, VQ codebooks, and hierarchical VQ all have
bit-exact or explicitly bounded reference checks, and the selected generated
RTL passes the available simulation and synthesis health gates.

The present global deployment decision remains **NO-GO**, with a regional
adaptive route retained for further study:

- exact COPY/NEG pair reuse is useful for small local tiles but is not broad
  enough to support a whole-layer reuse claim;
- Signed CSE reduces a source-level arithmetic proxy and usually improves the
  sampled mapped combinational delay, but increases mapped area and vectorless
  power on average;
- VQ and hierarchical VQ can reduce description rate, but no evaluated
  exact hybrid stream beats the measured direct lossless stream, while sparse
  sensitive correction is rate-efficient at the tested sequence-disjoint
  selection quality gate; predeclared bases are reported once on final test,
  while only the selected K correction candidate receives final-test evaluation;
- weighted dense low-rank correction is uneconomical on the tested Q/K/V
  residuals, requiring rank 64-96 and an estimated 2.16-3.24 bit/weight;
- exact route incidence is common in short Q/K/V windows, but positive source
  proxies and mapped wins are rare and localized;
- no post-layout area, timing, or activity-based power result is claimed.

## Method Map

| Stage | Representation | Runtime weight state | Exact? | Strongest validation | Current verdict |
|---|---|---|---|---|---|
| Shared decoder + code + residual | Shared logic predicts dual-rail ternary values | Per-block code and residual | No | Python rate/accuracy audit | Negative: no non-raw aggregate row below 1.58 bpw |
| Direct hardwired ternary | `+1` adds, `-1` subtracts, `0` removes the path | None | Yes | Python equivalence and synthesizable RTL checks | Functional PASS; baseline only |
| Tile-local K=2 pair fusion | Exact COPY/NEG segments fuse `x_i +/- x_j` | Static pair mapping | Yes | Reconstruction, Python arithmetic, RTL validation | Functional PASS; broad reuse Negative |
| Signed CSE | Exact shared `x_i + x_j` and `x_i - x_j` arithmetic DAG | Static CSE graph | Yes | Python, Chisel, VCS, Design Compiler | Structural Positive; mapped QoR Mixed |
| Hardwired ternary VQ | Fixed codebook dot products plus runtime indices | VQ indices | Approximate unless escaped | Python, Chisel, VCS, Yosys, Design Compiler | Hardware amortization Conditional Positive; quality NO-GO |
| Hierarchical VQ V2 | Global/local codebooks, frequency head, exact fallback | Indices, selector metadata, fallback payload | Hybrid | Held-out quality, Python/Chisel VCS, controlled DC | Task-aware trend Positive; joint result Negative |
| Strict synthesis-calibrated hybrid V4 | Task-aware VQ, sparse/low-rank correction, exact route, direct fallback | Complete codec stream or fixed RTL topology | Hybrid | Sequence-disjoint calibration/selection/test NMSE, complete byte streams, Chisel/Icarus/Yosys/DC | Functional PASS; source compression Negative; sparse task-quality Positive; exact hardware Local/Mixed |
| Streaming hybrid state V0 | Predictor plus raw/residual PQ and controller | Bounded causal hidden state | Approximate | Frozen-feature component study | Separate side study; Mixed/Negative |

The streaming state experiment is not evidence for BitNet weight hardwiring and
is never combined with the weight results to strengthen a claim.

## Evidence Scope by Stage

| Stage | Commit | Model or corpus | Published evaluation scope | Important boundary |
|---|---|---|---|---|
| Shared decoder | `9794523` legacy evidence | `BitNet-b1.58-2B-4T-bf16` | Six projection types, block/rate sweeps | Route A is a soft relaxation, not a hardened gate net |
| Direct/pair hardwire | `9794523` | `BitNet-b1.58-2B-4T-bf16` | Six projection types, tile sweep, selected RTL crop | Exact arithmetic; functional PASS is not a PPA result |
| Signed CSE | `ed04b64` | `BitNet-b1.58-2B-4T-bf16` | Layers 0/10/20/29, 48 crops and one full-width row | Crop synthesis is not full-layer PPA |
| Hardwired VQ | `0aa141a` | `bitnet_b1_58-3B` | Layers 0/10/20/25, 600 artifacts and 2,400 rate/error rows | PPL changes one projection at a time; rate is analytical |
| Hierarchical VQ V2 | `a2c8cf1` | `bitnet_b1_58-3B` | Layer-0 `q_proj`, 256 calibration and 256 held-out samples | Small PPL smoke; 11 DC rows are waiver-qualified |
| Strict synthesis-calibrated V4 | current branch | `bitnet_b1_58-3B` | Six deterministic 256-row layer-0 crops with 256/128/128 samples from disjoint 4/2/2 C4 sequences; selected 16x128 RTL crops | No full-model quality or layer-wide PPA claim |
| Streaming state V0 | `13fd9c1` | Frozen CLIP hidden states | 30 clips, layers 15/22 | No Video-LLM task, measured latency, or RTL evidence |

The models, datasets, rate units, and hardware boundaries differ across these
stages. Their percentages must not be pooled or compared as one homogeneous
benchmark.

## 1. Fixed-Model Ternary Hardwiring

For a fixed ternary matrix `W in {-1, 0, +1}^{M x N}`, the direct datapath is:

```text
W[r,j] = +1  -> y[r] += x[j]
W[r,j] = -1  -> y[r] -= x[j]
W[r,j] =  0  -> no term
```

Dual rail is used as a correctness representation:

```text
pos = (W == +1)
neg = (W == -1)
W   = pos - neg
```

The generated fixed-model modules do not expose a scalar weight port and do
not contain a scalar weight SRAM/ROM. Weight values are elaboration-time or
generation-time constants that become connectivity and add/subtract logic.

## 2. Exact Pair Reuse and Its Metric

For row tile `t = [r0:r1)` and column `j`, define a column segment:

```text
c[t,j] = W[r0:r1, j]
```

Two segments are reusable only when they are in the same row tile and satisfy
one of the following bit-exact relations:

```text
COPY: c[t,j] =  c[t,i]
NEG:  c[t,j] = -c[t,i]
```

Each segment participates in at most one K=2 pair. The pair is fused into the
activation side:

```text
COPY: W_i*x_i + W_j*x_j = W_i*(x_i + x_j)
NEG:  W_i*x_i + W_j*x_j = W_i*(x_i - x_j)
```

The original functional flow reports raw segment reuse:

```text
reuse_ratio = matched_column_segments / total_column_segments
            = 2 * selected_pair_count / total_column_segments
```

This counts both segments in a selected pair, including all-zero segments. It
is useful for checking the mapping implementation, but it can overstate
arithmetic benefit. For example, the initial full `q_proj` tile-8 mapping has
`reuse_ratio = 67.07%`; much of that signal is caused by short or all-zero
segment collisions.

The stricter arithmetic metric is:

```text
nonzero_weighted_reuse = eliminated_nonzero_terms / direct_nonzero_terms
```

Across 48 representative real-weight crops, the mean values are:

| Tile rows | Raw segment reuse | Nonzero-weighted reuse |
|---:|---:|---:|
| 8 | 26.97% | 9.76% |
| 16 | 5.02% | 0.355% |
| 32 | 3.93% | 0.0491% |
| 64 | 3.74% | 0.00279% |
| 128 | 3.72% | 0% |

The residual raw rate at large tiles is primarily zero-segment pairing. A
per-row shuffle-null comparison gives a tile-8 median nonzero-weighted reuse
Z-score of `0.9704`, so the experiment does not establish broad learned
exact-segment redundancy. The correct combined statement is:

```text
V0/V1 functional flow:       PASS
Small-tile local reuse:      Positive/Mixed
Broad exact COPY/NEG reuse:  Negative
```

## 3. Exact Signed CSE

Signed CSE extends pair fusion from whole equal segments to exact binary
subexpressions shared across several fixed dot products. It creates a static
arithmetic DAG of terms such as `x_i + x_j` and `x_i - x_j`; it does not
approximate the weight matrix.

On the published crop sweep:

- the FA-equivalent structural proxy falls by `37.84%` to `42.61%`;
- mapped delay improves in `15/18` valid case/tile points;
- at tile 8, mapped area grows `5.56%`, delay improves `11.97%`, and
  vectorless power grows `11.45%` on average;
- at tile 16, mapped area grows `3.60%`, delay improves `9.83%`, and
  vectorless power grows `11.36%` on average.

The synthesis logs show constant propagation, Boolean simplification,
resource sharing, dead-logic removal, and timing-driven remapping. They also
show why source term reduction is not an area proof: sharing introduces
pre-adders, fanout, wider intermediates, and different adder-tree structure.

The real `1 x 2560` direct row probe maps to 22,794 cells, 29,892.744 library
area units, a 1.704 ns combinational path, and 7.120 mW vectorless power. The
published 2,560-row extrapolation is a linear first-order estimate, not a
full-layer synthesis or layout result.

## 4. Hardwired Ternary VQ

VQ replaces scalar ternary storage with block indices into a fixed ternary
codebook:

```text
W_hat[r,g] = C[I[r,g]]
p[g,k]     = dot(C[k], x[g])
y[r]       = sum_g p[g, I[r,g]]
```

Codebook dot products are hardwired. Runtime state consists of indices and,
when enabled, exact escape metadata rather than scalar ternary weights.

Published results cover 600 artifacts and 2,400 rate/error configurations:

- 2,218/2,400 rows are below `1.2 bpw` under the documented practical rate
  accounting;
- 0/2,400 rows jointly satisfy `bpw < 1.2` and output `NMSE < 1e-3`;
- the best evaluated point below `1.2 bpw` is `1.120673 bpw` with output NMSE
  `0.028842` and output cosine `0.992473`;
- activation-aware VQ wins all 384 matched comparisons, with median output
  NMSE reduced by `54.23%`;
- selected perplexity increases range from `5.82%` to `23.68%`;
- VCS passes 34,304 four-state comparisons with zero mismatch.

The perplexity rows are single-projection substitutions in the full model,
not a deployment in which every layer is replaced. Nine codebook-engine DC
rows pass; five separately labeled runtime-scalar comparison rows remain
`WARN` because of unresolved `LINT-1` messages.

At `d=16`, `K=64`, and 128 reused rows, the integrated VQ tile is 24.61%
smaller than the runtime scalar baseline at the synthesis boundary, with
0.45% more delay. That codebook has output NMSE `0.80536`, so this is a
hardware amortization result for a poor-quality point, not a deployable win.

## 5. Hierarchical VQ V2

V2 combines a global codebook, group-cluster-local codebooks, a
frequency-ranked hardwired head, and exact direct fallback. Its fair sweep
uses separate calibration and held-out samples.

- task-aware training wins held-out NMSE in 38/48 approximate matched pairs;
- median task-aware/matched NMSE ratio is `0.760498`;
- full layer-0 `q_proj` NMSE is `0.010079` versus `0.013210` for the matched
  activation baseline;
- 0/48 approximate rows jointly satisfy `bpw < 1.58` and `NMSE < 1e-3`;
- Python and Chisel RTL pass all three independent VCS runs;
- all 11 controlled Design Compiler rows are `PASS_WITH_WAIVER`; 10 carry the
  documented minimum-capacitance DRC waiver;
- mapped area/path behavior remains Mixed and pre-layout.

V2 therefore establishes a task-aware quality trend, not a joint
quality/hardware success.

## 6. Strict Synthesis-Calibrated Hybrid V4

V4 tests the decomposition

```text
W_hat = W_VQ + S_sensitive + UV_optional^T + W_direct_fallback
```

on deterministic layer-0 Q/K/V/O/Up/Down crops. Four C4 sequences provide 256
calibration and gradient/Fisher samples, two disjoint sequences provide 128
selection samples, and two further disjoint sequences provide 128 final-test
samples. Complete codec rate includes headers, codebooks, assignments, fallback,
residuals, byte alignment, and checksums.

- Only the exact hybrid K stream is below `1.58 bit/weight`, and zero of six
  exact streams beats measured direct lossless ternary coding. Exact source
  compression is therefore Negative in this set.
- Sparse corrections cross selection output `NMSE < 1e-3` for Q/K/V with
  `0.060-0.071 bit/weight` of measured stream delta. K alone also passes the
  `1.58 bpw` rate gate; it is the only correction candidate evaluated on final
  test and reaches `6.31e-4 NMSE` at `1.5252 bpw`. Each predeclared base also
  has one final-test report that is never used for candidate selection.
  O/Up/Down pass the selection gate without correction, although
  their VQ containers are above the rate anchor.
- Weighted low-rank correction needs rank 96 for Q/V and rank 64 for K. The
  factor-only estimate is `3.2401`, `3.2401`, and `2.1601 bit/weight`, so dense
  global low rank loses decisively to sparse correction here. This does not
  rule out low rank in a region with fast spectral decay.
- In non-overlapping `16x128` windows, any exact route appears in 97.0%,
  90.5%, and 95.25% of Q/K/V windows, while only 0.5%, 3.0%, and 3.5% have
  a positive exact-term proxy. Candidate incidence is not a hardware result.
- All 18 Verilator lint runs, six independent three-way Icarus simulations,
  and 18 Yosys synthesis runs pass for direct, approximate VQ, and
  exact-residual Chisel RTL across the six projections.
- V4 DC uses one explicit source file per run and verifies archived
  `compile_ultra -no_autoungroup`. O's no-route exact design collapses exactly
  to direct. Up maps to `+0.149%` area and `+1.262%` path despite an identical
  Yosys generic-cell count. K maps to `+17.941%` area with nearly unchanged path
  because its exact residual cancellation is not fully folded, while Q is near
  neutral at `+0.080%`. V is the localized positive case at `-17.298%` area and
  `-0.050%` path even though the mapped cell count rises by 574; its
  combinational area falls because DC chooses a different Boolean structure and
  standard-cell mix. Raw status is seven `PASS_WITH_WAIVER` plus three retained
  `WARN` rows with explained optimizer warnings; all 10 pass the secondary
  report-health contract. These are selected `16x128` crop estimates, not
  layer-wide PPA.

A legacy V3 nonnegative ridge surrogate fitted to seven exact-versus-direct
comparisons obtains training
`R^2=0.420`, grouped sign accuracy `0.714`, and area MAE `240.61 um^2`; it is
explicitly rejected as a transferable acceptance model. The defensible policy
is synthesis-in-the-loop regional selection with direct RTL fallback.

## 7. Streaming Hybrid-State Side Study

The current history also includes a causal frozen-hidden-state experiment on
30 clips. Its strongest result is raw PQ4 cosine `0.9835/0.9887`, compared
with scalar INT4 `0.9038/0.9368`. Fourier prediction and the hardened DLGN
controller are Negative, and no learned policy lowers true
encoder-required rate below 30%. End-to-end Video-LLM quality and measured
latency remain unvalidated.

This component study is retained for provenance, but it is outside the fixed
BitNet weight claim.

## Validation and Evidence Boundaries

| Evidence | What it supports | What it does not support |
|---|---|---|
| Python reconstruction/equivalence | Mapping and arithmetic correctness | Synthesizability or QoR |
| Chisel tests and emitted RTL | Generator correctness and source closure | Standard-cell PPA |
| VCS/Verilator comparison | RTL behavior for tested vectors | Formal proof for every input unless separately stated |
| Yosys generic mapping | Syntax, elaboration, generic optimization | Technology PPA |
| Design Compiler reports | Pre-layout mapped cells/path at one library and constraint | Routed timing, silicon power, or general process portability |
| Structural term proxy | Source arithmetic reduction | Area, power, or timing improvement |
| NMSE/cosine/perplexity samples | Quality on the stated protocol | Broad downstream task equivalence |

No result in this repository establishes post-layout PPA, measured silicon
power, compression below 1.58 bpw for the exact hardwired representation, or
a hardened success for the earlier soft differentiable decoder.

Three machine-readable tables intentionally contain non-finite sentinels:
`shuffle_null_analysis.csv` uses `inf` when a null distribution has zero
variance and the observed value is larger, while the streaming `vq_results.csv`
and derived `rate_quality_points.csv` use `nan` for scalar-quantization index
entropy because no index stream exists. Consumers should normalize those
values as zero-variance or N/A, respectively, rather than treating them as
measured finite quantities.

## Reproduction and Evidence Map

- Exact hardwire and Signed CSE method: [docs/METHOD.md](docs/METHOD.md)
- Reuse definitions and null models: [docs/THEORY.md](docs/THEORY.md)
- Exact hardwire results: [docs/RESULTS.md](docs/RESULTS.md)
- Synthesis interpretation: [docs/SYNTHESIS_ANALYSIS.md](docs/SYNTHESIS_ANALYSIS.md)
- VQ theory and accounting: [docs/VQ_THEORY.md](docs/VQ_THEORY.md)
- VQ final analysis: [docs/VQ_FINAL_ANALYSIS.md](docs/VQ_FINAL_ANALYSIS.md)
- Hierarchical VQ V2: [docs/HIERARCHICAL_VQ_V2_RESULTS.md](docs/HIERARCHICAL_VQ_V2_RESULTS.md)
- Random-looking ternary PQ/VQ analysis: [RANDOM_TERNARY_PQVQ_ANALYSIS.md](RANDOM_TERNARY_PQVQ_ANALYSIS.md)
- Synthesis-calibrated paper: [paper/paper/main.pdf](paper/paper/main.pdf)
- V3 evidence manifest: [paper/paper/results/verified_results_manifest.csv](paper/paper/results/verified_results_manifest.csv)
- Streaming side study: [docs/STREAMING_HYBRID_STATE_V0_ANALYSIS.md](docs/STREAMING_HYBRID_STATE_V0_ANALYSIS.md)
- Commands and external dependencies: [docs/REPRODUCIBILITY.md](docs/REPRODUCIBILITY.md)
- Mandatory audit rules: [docs/REVIEW_GATES.md](docs/REVIEW_GATES.md)
- GitHub release review: [reviews/github_sync_review.md](reviews/github_sync_review.md)

Machine-readable result tables live under `results/`; fixed mappings under
`mapping/`; generated RTL under `rtl/` and the Chisel project directories;
self-checking testbenches under `sim/`; and independent reports under
`reviews/` and `reports/`.

Original model checkpoints, training `.npz` payloads, activations, private EDA
libraries, credentials, compiled caches, raw logs, and archived netlists are
intentionally excluded. Generated source and RTL do include selected fixed
ternary codebooks and weight crops for hardware audit; redistribution remains
subject to the upstream model terms.
