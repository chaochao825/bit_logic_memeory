# Current Methods and Results

This document is the consolidated status of the checked-in experiments as of
2026-08-10. It separates functional validation, structural opportunity,
model-quality evidence, and synthesis evidence so that a PASS in one category
is not promoted into a broader hardware claim.

For the complete history, including failed reviews, invalid audits,
fail-closed retries, superseded runs, abandoned directions, and unexecuted
protocols, see [Research History, Attempts, and Results](RESEARCH_HISTORY_LEDGER.md).

## Project Mainline

The current project is organized into three orthogonal tracks. The detailed
decision contract is [docs/RESEARCH_MAINLINE.md](docs/RESEARCH_MAINLINE.md).

| Track | Primary objective | Current anchor | Verdict |
|---|---|---|---|
| Exact storage | Bit-exact recovery at minimum complete executable rate | Full `3200x3200` Q/K/V per-row enumerative at `1.283430`, `1.248009`, and `1.260454 bpw` | Positive inside the tested row-exchangeable model class |
| Task-aware lossy codec | Minimize task distortion plus actual index, sparse, and codebook rate | Full-projection ECVQ/rANS screening: V-only PPL PASS; Q/K/joint FAIL | Mixed / projection-specific |
| Fixed-model hardwired compute | Replace runtime scalar-weight reads with fixed add/sub/skip topology | Direct RTL with synthesis-gated exact sharing | Functional PASS; mapped/system opportunity Local/Mixed |

For exact storage, per-row enumerative is the rate diagnostic and row-cluster
rANS/tANS is the deployment candidate. For lossy storage, the target is

```text
minimize D_task
       + lambda_i * R_actual_index
       + lambda_s * R_actual_sparse
       + lambda_c * R_codebook.
```

V2 fitting minimizes `D_task + lambda_i[-log2 p(i)]`, where the occupancy term
is an index code-length proxy rather than the physical rANS byte count. It then
encodes and charges the transmitted histogram, framing, rANS state/payload,
codebook, and sparse stream, and selects from that measured complete-rate
frontier. It does not yet solve all physical rate terms jointly inside one
optimizer. For hardwired compute, `1.58 bpw` is no longer an acceptance
criterion; the relevant evidence is bit-exact behavior, mapped logic, and
eventually avoided memory-system cost.

## Executive Decision

There is no single aggregate GO/NO-GO because the three tracks answer different
questions. The current decisions are:

- direct exact storage is Positive under the measured row-aware model; the
  Python row-cluster decoder is bit-exact but too slow to establish deployment
  throughput, so compiled CPU/GPU or hardware decoding remains open;
- fixed row-conditioned recoding of frozen PQ indices is a real coding gain,
  but the later multi-layer and full attention-adaptive gates show that the
  gain is primarily explained by row composition and is projection-specific;
  the frozen prerequisite for conditional ECVQ failed, so that experiment was
  not run;
- entropy-constrained task-PQ produces useful sub-lossless-rate layer-output
  trade-offs; full-projection screening passes the frozen PPL gate for V-only
  and fails it for Q-only, K-only, and joint QKV, so the route is Mixed and
  projection-specific;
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
- the static block-diagonal Source-Function allocator has a valid adverse
  transfer result: cross-model ranking and allocation are strong, but the
  frozen within-model aggregate support rule fails. The accepted mainline is
  therefore Information-to-Topology with Conditional Functional
  Rate-Distortion as a bounded hypothesis, not a patched allocator;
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
| Direct lossless entropy V3 | Row type class or clustered row probability model | Complete entropy-coded ternary stream | Yes | `702/702` crop round trips plus full `3200x3200` Q/K/V streams and Python decode benchmark | Row-aware exact storage Positive; compiled deployment throughput unresolved |
| Entropy-constrained task-PQ V2 | Ternary product codebooks, rANS indices, sparse correction | Complete lossy codec stream | No | `405/405` crop replay plus full-projection Q/K/V fits and model PPL screening | Mixed / projection-specific; continue V only |
| Row-conditioned fixed-index prior | Frozen PQ indices with `p(index | row_class)` | Complete conditional rANS stream plus transmitted classes/models | Same reconstruction as ETPQ | Full layer-0 Q/K/V integrated streams and label-permutation controls | Coding Positive; novelty and attribution bounded |
| Multi-layer context prior sweep | Six frozen priors over the same PQ representation | Complete CTXPQ streams | Same reconstruction as ETPQ | 24 crops, 144 decoded streams, synchronized maxT control | Broad gate Negative; attention/FFN split is a hypothesis |
| Attention-adaptive full prior | Row prior for Q/K/V, global fallback elsewhere | Complete CTXPQ streams | Same reconstruction as ETPQ | 28 full matrices and 144 controls | Coding Positive; trained-structure attribution gate Negative |
| Source-Function allocation V1 | Complete PQ/exact candidates allocated by source and calibration sensitivity | Per-endpoint PQ or exact stream | Hybrid | 48 endpoints, leave-one-layer-out and unseen-model transfer | Frozen transfer Negative; rank signal remains strong |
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
| Direct lossless entropy V3 | current branch | `bitnet_b1_58-3B` | Layer-0 Q/K/V `64x3200` crops plus 36 null controls, then full `3200x3200` real Q/K/V | Full-scale attribution controls remain crop-only; Python decode timing is not optimized deployment throughput |
| Entropy-task-PQ V2 | current branch | `bitnet_b1_58-3B` | Layer-0 Q/K/V crop frontier, then full `3200x3200` fits and frozen PPL screening | Layer-0 screening on two small fixed corpora is not broad downstream validation |
| Row-conditioned index prior | current branch | `bitnet_b1_58-3B` | Layer-0 full Q/K/V and complete integrated streams | One model/layer; label controls do not establish a novel conditional-coding principle |
| Multi-layer context prior | current branch | `bitnet_b1_58-3B` | Layers 0/10 development and 20/25 confirmation, six projections on 256-row crops | Broad gate failed; no full matrices or conditional ECVQ followed |
| Attention-adaptive full prior | current branch | `bitnet_b1_58-3B` | Four layers, seven full projection types, Q/K/V adaptive dispatch | Per-row shuffle retains almost all gain; Python decoder is slower |
| Source-Function transfer V1 | current branch | `bitnet_b1_58-3B` and `bitnet_b1_58-large` | 48 source-closed 128-row endpoints and five aggregate budgets | Calibration-enabled crop transfer, not full-model PPL or hardware PPA |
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

## 8. VQ/PQ Information-Source Attribution Screening

A literature-grounded source-control experiment now separates generic lossy
rate-distortion gain from trained-coordinate structure. It compares real
ternary Q/K/V weights with matched-global-marginal, per-row-shuffled, and
zero-mask/sign-shuffled sources under scalar, VQ, PQ, task-aware PQ, and exact
residual representations. Candidate selection uses calibration/selection data;
final-test metrics are exposed only after selection.

At the nearly rate-matched high-rate point, scalar and PQ use `1.0035` and
`1.0059 bit/weight`. PQ lowers weight MSE versus scalar by `27.3%`, `24.9%`,
and `12.1%` on real Q/K/V, but it also lowers MSE by `12.6%`, `14.1%`, and
`14.0%` on matched-marginal nulls. Real-over-null PQ gains are therefore
`+16.9%`, `+12.5%`, and `-2.2%`; after preserving each row histogram they
shrink to `+2.9%`, `+0.6%`, and `-8.4%`. This establishes generic VQ/PQ
rate-distortion gain, but not a robust trained-coordinate short-vector grammar.

Task-aware PQ has two distinct selected operating points. At the higher
`1.0059 bpw` point its difference-in-differences is directionally inconsistent
and never exceeds `1.54` null standard deviations. At the lower
`0.5044 bpw` point, K and V are positive against all three null controls, with
exploratory z-scores up to `16.55`; Q does not reproduce that pattern. With
only four null seeds the minimum empirical p-value is still `0.2`, so this is a
targeted replication signal rather than a significance result. Exact VQ/PQ
residuals are Negative: after the entropy-codec rebaseline, `0/1365` complete
exact streams beat the best complete direct lossless stream on the same
source. Per-row shuffle retains nearly all observed direct lossless
compressibility, indicating that row-level trit-distribution heterogeneity,
not adjacent-column order, is the dominant measured lossless signal.

This was a resource-bounded screening run using layer-0 Q/K/V deterministic
64-row crops, four null seeds, one restart, and four fitting iterations. The
minimum empirical one-sided p-value is `0.2`; z-scores are effect-size
diagnostics, not significance tests. No full-model perplexity or downstream
claim follows from this result. At that screening stage, the next candidates
were entropy-constrained additive or product codebooks, task-aware
lattice/trellis quantization, and calibrated sparse correction. The subsequent
V2 stage completed entropy-constrained product PQ plus calibrated sparse
correction, and the preregistered full-projection screening subsequently
completed. Additive codebooks and lattice/trellis routes remain prospective;
the current product-PQ gate is V-only multi-layer validation on an untouched
quality set, not another blind grid.

## 9. Direct Lossless Entropy Rebaseline

A complete bitstream comparison now covers radix-3 packing, zlib, Zstd, bzip2,
LZMA, global Huffman/arithmetic/rANS, per-row arithmetic/rANS/enumerative, and
order-0/1/2 adaptive zero-mask/sign arithmetic. It also sweeps independent-row
rANS with 2/4/8/16 shared histogram clusters. All `702/702` streams are
bit-exact and have balanced accounting for probability models, framing,
payload, padding, headers, and SHA-256 checksums; all `39/39` real/null sources
pass preservation audits.

Per-row enumerative is the best measured real-weight stream:

| Projection | Complete enumerative | Complete model-class bound | Cluster rANS K=16 | Per-row rANS | base3+zlib |
|---|---:|---:|---:|---:|---:|
| Q | `1.258086` | `1.252729` | `1.275625` | `1.278633` | `1.384922` |
| K | `1.167188` | `1.162075` | `1.185273` | `1.187930` | `1.311641` |
| V | `1.183008` | `1.178021` | `1.201055` | `1.204141` | `1.332969` |

The `0.0050-0.0054 bpw` gap between the executable enumerative stream and its
complete per-row type-class bound includes both source and encoded-stream
SHA-256 digests and leaves little room inside that model class.
Per-row and zero-mask/sign shuffles leave per-row rates unchanged, while
matched-global shuffling removes `0.220-0.331 bpw`; the measured lossless source
is row histogram heterogeneity, not horizontal grammar. KT order-1/order-2
code lengths are worse than order 0, so CTW/PPM-style sequential modeling is
deprioritized rather than expanded blindly.

For storage rate, full-row enumerative is the current winner. For deployment,
the measured 16-table row-cluster rANS stream is the leading candidate: it is
only `0.0175-0.0181 bpw` above enumerative, is `0.0027-0.0031 bpw` smaller than
64-table per-row rANS, and exposes independent row streams. The full-projection
Python reference decoder reaches only about `0.00283-0.00286 Gtrit/s`;
compiled CPU/GPU throughput and fused decode remain unmeasured. Full-row
enumerative remains a diagnostic because its big-integer rank/unrank is serial.
Potential custom hardware includes multi-lane tANS/rANS, short-block
enumerative lookup, and zero-mask/sign decode; no PPA is claimed.

The sole independent reviewer gives V2 **PASS** after replaying all 546 remote
streams and rejecting all 32,676 corruption/truncation probes. The original V1
integrity FAIL is retained as audit history; its blocking issue is resolved by
the dual-digest V2 container. V3 retains that container and adds the
row-cluster model-granularity sweep. The same sole reviewer gives V3 **PASS**
after replaying all 702 rows, all 39 source controls, all 54 saved streams, and
all 12 deterministic clustered streams. Its one low-severity canonical-padding
finding was fixed and independently closed with no remaining review item.

## 10. Executable Entropy-Constrained Task-PQ

The follow-up experiment implements the lossy route that the attribution and
lossless studies motivated. Ternary product codebooks are trained with a
calibration-only task covariance and Fisher row weights. An ECVQ penalty
shapes component-index occupancy; each component index sequence is then stored
in an executable static byte-rANS stream whose exact histogram is transmitted.
Calibration-sensitive sparse corrections use Rice-coded sorted positions and
2-bit correction values. Selection and final-test activation sequences remain
disjoint.

The frozen layer-0 Q/K/V `64x3200` experiment evaluates 405 complete streams.
All `405/405` replay with matching source, reconstruction, and stream digests;
physical bytes, codebooks, index models/states, sparse payloads, and padding
balance exactly. The unified table also carries all 54 same-source lossless
rows as `D=0` endpoints. Recomputed Pareto, rate-target selection, and
post-selection final-test gates pass.
Every four-trit centroid is the exact minimum over all `3^4=81` ternary
vectors. All 45 K/lambda fits stabilize both assignments and codebooks in all
four components; the maximum observed component count is 27 iterations.
The sole independent reviewer reproduced the centroid condition, convergence,
decoder-derived accounting, full-source SHA joins, and malformed-padding
rejection, and gives the corrected V2 release **PASS**. The original V1 FAIL
report is retained as audit history.

At representative complete-rate budgets:

| Projection | Budget | Selected bpw | Selection weighted NMSE | Final-test weighted NMSE |
|---|---:|---:|---:|---:|
| Q | `0.5` | `0.465859` | `0.270898` | `0.265538` |
| K | `0.6` | `0.596797` | `0.146162` | `0.143835` |
| V | `0.5` | `0.499688` | `0.073738` | `0.070568` |
| Q | `1.2` | `1.135547` | `0.053580` | `0.049301` |
| K | `1.2` | `1.120234` | `0.015289` | `0.014538` |
| V | `1.2` | `1.049570` | `0.035804` | `0.028334` |

No tested lossy point reaches the preregistered `1e-2` weighted-output-NMSE
target. The exact per-row enumerative endpoints at `1.258086`, `1.167188`, and
`1.183008 bpw` therefore remain the only validated near-zero-error storage
points. This crop-stage lossy result is **Weak Positive / Mixed**, not a model-quality
success claim: V has the strongest low-rate behavior, K approaches the exact
anchor with the lowest measured error, and Q remains comparatively difficult.
This targeted stage runs real Q/K/V sources only. It uses the earlier null
study to motivate the search but does not independently repeat real-versus-null
information attribution for entropy-constrained assignments.

The physical rANS index rate is only `0.002771-0.007314 bpw` above ideal index
entropy across uncorrected candidates. This confirms that the main lossy rate
change comes from index-distribution shaping, not from substituting ideal
entropy for a real stream. Selected sparse corrections add
`0.0021-0.1025 bpw` and reduce their own base selection NMSE by `3.62-17.47%`;
the most economical V points use only 32 or 64 corrections. Dense exact
residual is still unsupported.

## 11. Full-Projection Transfer and Model Gate

The preregistered transfer uses complete layer-0 Q/K/V tensors of shape
`3200x3200`. All extracted artifacts and executable streams close against their
source hashes. The exact-storage rates are:

| Projection | Per-row enumerative | Row-cluster rANS K=16 | Per-row rANS | Base3+Zstd |
|---|---:|---:|---:|---:|
| Q | `1.283430` | `1.299523` | `1.304384` | `1.371164` |
| K | `1.248009` | `1.264202` | `1.268962` | `1.334073` |
| V | `1.260454` | `1.276494` | `1.281495` | `1.337610` |

The QKV aggregate row-cluster stream is `1.280073 bpw`, or 18.98% smaller
than nominal `1.58 bpw` storage at the declared stream boundary. This is a
lossless storage result, not a hardwired-area claim. The full run contains real
weights only; source attribution still relies on the reviewed 64-row null
controls.

Full-projection task-PQ fitting rejects every tested sparse-correction prefix
on its selection split and freezes the zero-correction candidates before model
evaluation. At `1.037651`, `1.085555`, and `1.093246 bpw`, Q/K/V-only relative
PPL changes are respectively `+4.479%/+2.929%`, `+2.511%/+1.606%`, and
`+0.587%/+0.273%` on Wikitext-2/C4. V-only passes the 1% gate; Q-only and
K-only fail. Joint QKV changes are `+8.561%/+5.311%` and fail the 3% gate.
These sequences are now evaluation evidence and must not be reused to retune
the current candidates. The next lossy experiment is V-only across layers on
a new untouched quality set.

The release rerun is fail-closed to the unique selected rows, physical stream
and source/reconstruction hashes, exact rates, FP32 checkpoint manifest, and
dataset/token-sequence identities. It reproduced every PPL and relative-delta
value from the initial run exactly; this strengthens provenance without
changing the Mixed quality verdict.

## 12. Row-Conditioned Fixed-Index Recoding

The first conditional-index experiment keeps the trained task-PQ codebooks,
indices, sparse corrections, and reconstructed weights frozen. It replaces the
global component-index model with `p(index | row_class)`, where each row class
is determined only from its `-1/0/+1` histogram. Class IDs, conditional count
models, rANS states, framing, padding, and integrity fields are all transmitted.

On full layer-0 Q/K/V, the complete aggregate ETPQ stream changes from
`1.07215078125` to `0.95034609375 bpw`, a saving of `0.1218046875 bpw` or
11.36%. K=16 is the executable optimum for every projection after class/model
overhead. All integrated streams decode to the same canonical representation,
so distortion and model quality do not change.

The result is **Positive with bounded novelty**. Conditional VQ/PQ entropy
coding is established prior art. The supported contribution is the native
BitNet row-composition context, complete executable accounting, held-out row
fit, and class-size-preserving controls. Sixteen permutations resolve only
`1/17 = 0.0588235`, so the run does not claim conventional `p < 0.05`.

## 13. Multi-Layer Context-Prior Gate

A follow-up compares six priors on the same frozen PQ representations over 24
deterministic 256-row crops from layers 0, 10, 20, and 25. The authoritative
replay uses one synchronized row permutation across all maxT candidates and
records the post-review amendment in its protocol.

The global complete rate is `1.160714 bpw`; the learned hyperprior reaches
`1.141997 bpw`, a `0.018717 bpw` physical gain. The held-out net gain is
`0.044572 bpw`, but only 6/12 confirmation endpoints are positive. Attention
Q/K/V aggregate gain is positive while O/Up/Down is negative. Therefore the
frozen broad crop gate is **FAIL**, even though the family-wise permutation
value is `0.001`. Full matrices and conditional ECVQ were correctly not run.

The initial `context_prior_multilayer_v1_crop` and intermediate
`crop_syncmaxt` directories are retained as superseded review history. Only
`crop_syncmaxt_final` is authoritative.

## 14. Full Attention-Adaptive Gate

The narrower full-matrix experiment dispatches Q/K/V to the row-histogram
prior and keeps O/Gate/Up/Down on the global stream. Across confirmation Q/K/V,
the rate falls from `1.109692` to `0.996464 bpw`, saving `0.113228 bpw` or
10.20%. Across all seven projection types, explicit fallback yields a smaller
but positive `0.028073 bpw` gain.

The frozen trained-structure attribution gate nevertheless fails. Real
confirmation exceeds the matched-marginal control by `0.116999 bpw`, but it
exceeds the per-row-shuffle q95 by only `0.004256 bpw`, below the required
`0.03 bpw`. Row composition is sufficient to retain nearly all measured coding
gain under this transform. This does not prove that order is irrelevant to
distortion, other codecs, or task behavior.

All 28 full endpoints and 144 controls round-trip. The post-gate sequential
Python benchmark is also Negative as an engineering result: all 12 adaptive
endpoints are slower, with summed medians `26.789293 s` global versus
`31.195902 s` adaptive and an I/O break-even of only `0.347183 MB/s`. No
loading or inference acceleration is claimed.

## 15. Source-Function Transfer and Mainline Decision

The Source-Function experiment asks whether a fixed, calibration-only,
block-diagonal distortion model can allocate one common set of executable PQ
and exact candidates across unseen layers and a second BitNet model. It uses 48
source-closed endpoints, five aggregate budgets, disjoint calibration,
selection, and heldout sequences, and a selection manifest hashed before
heldout values are loaded.

The frozen result is **NEGATIVE_TRANSFER**. Combined Source-Function allocation
wins all four common-feasible cross-model targets by `26.74%-51.90%` and has
cross-model Spearman `0.9111`. It also wins every budget on 3B layers 10, 20,
and 25 against projection sensitivity. Layer 0 loses four of five budgets, and
only 1/4 common-feasible within-model aggregate targets is a material win,
below the required three. The correct conclusion is that source/function
features carry useful rank information but a universal static local allocator
is refuted under the frozen rule.

Engineering failures remain part of the record. PQ fits that hit max-iteration
ceilings 30 and 80 were retried only for failed jobs at 200 without changing
the grid, seeds, or convergence rule. A later allocator preflight stopped
before selection because the verifier omitted the collector's `1e-8` Fisher
floor; the verifier was corrected before heldout exposure and the final result
did not change.

The accepted direction is now **Information-to-Topology**, with Conditional
Functional Rate-Distortion as a bounded scientific hypothesis. RC-PATC is a
prototype, not the core novelty. The current unexecuted hardware gate is
`EXP-001`: 36 source-matched Direct/COPYNEG/Signed-CSE Design Compiler points
on untouched 3B Q/K/V tiles. It remains planned, not completed.

The version-by-version record, including invalid and abandoned work, is in
[Research History, Attempts, and Results](RESEARCH_HISTORY_LEDGER.md).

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

- Complete method and failure history: [RESEARCH_HISTORY_LEDGER.md](RESEARCH_HISTORY_LEDGER.md)
- GitHub artifact boundary: [docs/GITHUB_EVIDENCE_MANIFEST.md](docs/GITHUB_EVIDENCE_MANIFEST.md)
- Project research mainline: [docs/RESEARCH_MAINLINE.md](docs/RESEARCH_MAINLINE.md)
- Accepted Information-to-Topology mainline: [docs/INFORMATION_TO_TOPOLOGY_MAINLINE.md](docs/INFORMATION_TO_TOPOLOGY_MAINLINE.md)
- Research-mainline independent rereview: [reviews/research_mainline_rereview.md](reviews/research_mainline_rereview.md)
- Exact hardwire and Signed CSE method: [docs/METHOD.md](docs/METHOD.md)
- Reuse definitions and null models: [docs/THEORY.md](docs/THEORY.md)
- Exact hardwire results: [docs/RESULTS.md](docs/RESULTS.md)
- Synthesis interpretation: [docs/SYNTHESIS_ANALYSIS.md](docs/SYNTHESIS_ANALYSIS.md)
- VQ theory and accounting: [docs/VQ_THEORY.md](docs/VQ_THEORY.md)
- VQ final analysis: [docs/VQ_FINAL_ANALYSIS.md](docs/VQ_FINAL_ANALYSIS.md)
- Hierarchical VQ V2: [docs/HIERARCHICAL_VQ_V2_RESULTS.md](docs/HIERARCHICAL_VQ_V2_RESULTS.md)
- Random-looking ternary PQ/VQ analysis: [RANDOM_TERNARY_PQVQ_ANALYSIS.md](RANDOM_TERNARY_PQVQ_ANALYSIS.md)
- VQ/PQ attribution protocol: [docs/VQ_INFORMATION_ATTRIBUTION_PROTOCOL.md](docs/VQ_INFORMATION_ATTRIBUTION_PROTOCOL.md)
- VQ/PQ attribution report: [results/attribution_stage1_q64_s4/INFORMATION_ATTRIBUTION_ANALYSIS.md](results/attribution_stage1_q64_s4/INFORMATION_ATTRIBUTION_ANALYSIS.md)
- VQ/PQ attribution review: [reviews/vq_information_attribution_review.md](reviews/vq_information_attribution_review.md)
- Lossless entropy boundaries: [docs/LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md](docs/LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md)
- Unified entropy/rate-distortion protocol: [docs/UNIFIED_ENTROPY_RATE_DISTORTION_PROTOCOL.md](docs/UNIFIED_ENTROPY_RATE_DISTORTION_PROTOCOL.md)
- Lossless executable-stream report: [results/lossless_entropy_boundaries_v3/LOSSLESS_ENTROPY_CODEC_REPORT.md](results/lossless_entropy_boundaries_v3/LOSSLESS_ENTROPY_CODEC_REPORT.md)
- Exact residual entropy rebaseline: [results/lossless_entropy_boundaries_v3/EXACT_RESIDUAL_REBASELINE.md](results/lossless_entropy_boundaries_v3/EXACT_RESIDUAL_REBASELINE.md)
- Lossless V3 independent review: [reviews/lossless_entropy_codec_v3_review.md](reviews/lossless_entropy_codec_v3_review.md)
- Lossless V2 independent rereview: [reviews/lossless_entropy_codec_rereview.md](reviews/lossless_entropy_codec_rereview.md)
- Entropy-constrained task-PQ theory: [docs/ENTROPY_CONSTRAINED_TASK_PQ.md](docs/ENTROPY_CONSTRAINED_TASK_PQ.md)
- Entropy-task-PQ experiment report: [results/entropy_constrained_task_pq_v2_20260730/ENTROPY_TASK_PQ_REPORT.md](results/entropy_constrained_task_pq_v2_20260730/ENTROPY_TASK_PQ_REPORT.md)
- Entropy-task-PQ executable audit: [results/entropy_constrained_task_pq_v2_20260730/ENTROPY_TASK_PQ_RESULT_AUDIT.md](results/entropy_constrained_task_pq_v2_20260730/ENTROPY_TASK_PQ_RESULT_AUDIT.md)
- Entropy-task-PQ independent rereview: [reviews/entropy_task_pq_rereview.md](reviews/entropy_task_pq_rereview.md)
- Full-projection preregistered protocol: [docs/ENTROPY_TASK_PQ_FULL_MODEL_PROTOCOL.md](docs/ENTROPY_TASK_PQ_FULL_MODEL_PROTOCOL.md)
- Full-projection mainline report: [results/mainline_full_projection_v1/MAINLINE_FULL_PROJECTION_REPORT.md](results/mainline_full_projection_v1/MAINLINE_FULL_PROJECTION_REPORT.md)
- Full-projection independent rereview: [reviews/mainline_full_projection_rereview.md](reviews/mainline_full_projection_rereview.md)
- Row-conditioned index-prior validation: [docs/ROW_CONDITIONED_INDEX_PRIOR_VALIDATION.md](docs/ROW_CONDITIONED_INDEX_PRIOR_VALIDATION.md)
- Multi-layer context-prior closure: [docs/CONTEXT_PRIOR_MULTILAYER_RESULT.md](docs/CONTEXT_PRIOR_MULTILAYER_RESULT.md)
- Attention-adaptive full result: [results/attention_adaptive_full_v1/ATTENTION_ADAPTIVE_FULL_RESULT.md](results/attention_adaptive_full_v1/ATTENTION_ADAPTIVE_FULL_RESULT.md)
- Source-Function transfer report: [results/source_function_transfer_v1/allocation/SOURCE_FUNCTION_TRANSFER_REPORT.md](results/source_function_transfer_v1/allocation/SOURCE_FUNCTION_TRANSFER_REPORT.md)
- Source-Function mainline decision: [docs/SOURCE_FUNCTION_MAINLINE_DECISION.md](docs/SOURCE_FUNCTION_MAINLINE_DECISION.md)
- Research-control status and registry: [.research-control/STATUS.md](.research-control/STATUS.md), [.research-control/experiments/registry.csv](.research-control/experiments/registry.csv)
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
