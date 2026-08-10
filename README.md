# Bit Logic Memory

This repository studies ternary BitNet weights along three orthogonal research
tracks:

1. exact entropy-coded storage;
2. task-aware lossy VQ/PQ at complete executable rate;
3. fixed-model hardwired compute with no runtime scalar-weight read.

Start with the
[complete research history](RESEARCH_HISTORY_LEDGER.md). It includes positive,
negative, invalid, superseded, parked, and planned work; the project does not
hide failed reviews or abandoned directions behind the latest result.

The three track-level evidence boundaries are in
[BitNet Ternary Weight Research Mainline](docs/RESEARCH_MAINLINE.md). A positive
storage result is not a hardware result, a layer-output distortion result is
not full-model quality, and a structural RTL reduction is not mapped PPA.
The accepted system direction is
[Information-to-Topology](docs/INFORMATION_TO_TOPOLOGY_MAINLINE.md). The latest
transfer gate and resulting scientific refinement are summarized in
[Source-Function Mainline Decision](docs/SOURCE_FUNCTION_MAINLINE_DECISION.md):
the static block-diagonal allocator is Negative under its frozen rule, while
Conditional Functional Rate-Distortion remains a bounded hypothesis rather
than another codec proposal.
The proposed non-incremental refinement is
[Functional Topology Resynthesis](docs/FUNCTIONAL_TOPOLOGY_RESYNTHESIS_PROPOSAL.md):
search the task-equivalent ternary class for a cheaper directly mapped
representative instead of reconstructing the original random-looking
checkpoint. It remains pending explicit researcher acceptance and a positive
common-boundary gate.
The evidence-first reassessment of theory, experimental strength, novelty, and
the proposed row-conditioned projection-adaptive codec is in the
[BitNet Ternary Mainline Technical Report](docs/BITNET_TERNARY_MAINLINE_TECHNICAL_REPORT.md).
The latest whole-projection gate is the
[BitNet Mainline Full-Projection Validation](results/mainline_full_projection_v1/MAINLINE_FULL_PROJECTION_REPORT.md).
The central measured signal is row-wise ternary-distribution heterogeneity and
task-distortion anisotropy, not long exact logical weight patterns.

The lossy representation uses short ternary vectors and codebook indices:

```text
W_hat[r, g] = C[I[r, g]]
C in {-1, 0, +1}^{K x d}
```

The matrix-vector product is evaluated without reconstructing scalar weights:

```text
p[g, k] = dot(C[k], x[g])
y[r] = sum_g p[g, I[r, g]]
```

Codebook arithmetic may be compiled into hardwired add/subtract/skip logic,
but that is a separate implementation choice. Signed common-subexpression
elimination (CSE) can share exact `x_i + x_j` and `x_i - x_j` terms across
fixed expressions. Runtime-coded VQ still stores indices; direct hardwire
stores no runtime scalar ternary weights.

For a single cross-stage view of the direct hardwired, pair-fusion, Signed
CSE, VQ, hierarchical VQ, synthesis-calibrated hybrid, entropy/context models,
Source-Function transfer, and streaming side experiments, see
[Current Methods and Results](CURRENT_METHODS_AND_RESULTS.md). It records the
metric definitions and claim boundaries used below.

The latest exact-storage and lossy-codec evidence is available in the
[lossless entropy report](results/lossless_entropy_boundaries_v3/LOSSLESS_ENTROPY_CODEC_REPORT.md),
[entropy-task-PQ V2 report](results/entropy_constrained_task_pq_v2_20260730/ENTROPY_TASK_PQ_REPORT.md),
and [full-projection independent rereview](reviews/mainline_full_projection_rereview.md). Earlier
hardwired and synthesis-calibrated evidence remains linked below.

## Research Progression

| Stage | Functional result | Scientific or hardware result |
|---|---|---|
| Shared decoder + residual | Audited | Negative at aggregate `1.58 bpw` gate |
| Direct hardwire + K=2 COPY/NEG | PASS | Small-tile local reuse only; broad reuse Negative |
| Exact Signed CSE | PASS | Structural Positive; mapped QoR Mixed |
| Hardwired ternary VQ | PASS | High-reuse amortization Conditional Positive; quality NO-GO |
| Hierarchical VQ V2 | PASS | Task-aware trend Positive; joint result Negative |
| Strict synthesis-calibrated hybrid V4 | PASS on tested crops | Sparse correction task-positive; source compression Negative; exact hardware Local/Mixed |
| Direct lossless entropy full projection | PASS on Q/K/V `3200x3200` | Exact rate Positive; Python deployment throughput insufficient |
| Entropy-constrained task-PQ full projection | Integrity PASS | V-only PPL PASS; Q/K/joint FAIL |
| Row-conditioned fixed-index recoding | Full Q/K/V round-trip PASS | `0.121805 bpw` coding gain; novelty/attribution bounded |
| Multi-layer context-prior crop gate | 144/144 streams PASS | Attention positive, FFN negative; broad gate FAIL |
| Attention-adaptive full-matrix gate | 28 endpoints and 144 controls PASS | `0.113228 bpw` Q/K/V gain; trained-structure attribution FAIL |
| Source-Function allocation transfer V1 | Source/stream/split closure PASS | Cross-model signal strong; frozen aggregate transfer Negative |
| Streaming hybrid state V0 | Component checks PASS | Separate side study; Mixed/Negative |

## Prior Synthesis-Calibrated Hybrid V4

V4 evaluates six deterministic layer-0 projection crops from a cached BitNet
b1.58 3B checkpoint. Four C4 sequences provide 256 calibration/Fisher samples,
two disjoint sequences provide 128 selection samples, and two further disjoint
sequences provide 128 final-test samples. It deliberately keeps source rate,
task distortion, and hardware cost separate.

- Only the exact hybrid K stream is below `1.58 bit/weight`, and zero of six
  beats the measured direct lossless ternary stream. The broad exact
  compression claim remains Negative.
- At selection output `NMSE < 1e-3`, sparse sensitive corrections add only
  `0.060-0.071 bit/weight` for Q/K/V. Only K passes both rate and selection
  gates; among correction candidates, its sole final-test evaluation is
  `6.31e-4 NMSE` at `1.5252 bpw`. The six predeclared VQ bases are also reported
  once on final test, but those base metrics are not used to select a correction.
  Weighted dense low-rank corrections need
  rank 64-96 and an estimated `2.16-3.24 bit/weight`; sparse is the current
  default, while low rank remains region-gated.
- Exact routes occur in `90.5-97.0%` of non-overlapping Q/K/V `16x128`
  windows, yet only `0.5-3.5%` have a positive source-level exact-term proxy.
  Relation incidence is therefore not a mapped-cost decision.
- Chisel emits direct, approximate VQ, and exact-residual RTL. Eighteen
  Verilator lints, six independent three-way Icarus simulations, and eighteen
  Yosys runs pass.
- Every V4 DC run uses one explicit RTL source and verifies the archived Tcl
  command `compile_ultra -no_autoungroup`. The no-route O exact design collapses
  exactly to direct. Up has the same Yosys generic-cell count but maps to
  `+0.149%` area and `+1.262%` path, while K maps to `+17.941%` area with nearly
  unchanged path because exact cancellation is not fully folded. Q changes by
  only `+0.080%` area. The selected V crop is the localized positive case:
  `-17.298%` area and `-0.050%` path despite 574 more mapped cells, showing that
  Boolean restructuring and cell mix/sizing, rather than cell count alone,
  determine mapped cost. Raw DC status is `7 PASS_WITH_WAIVER + 3 WARN`; the
  three retained warnings are explained optimizer `LINT-1`/`LINT-52` cases, and
  all 10 archives pass the secondary report-health contract.

The resulting implementation policy is adaptive: task-aware VQ plus sparse
sensitive correction where rate-quality gates pass, optional low rank only
after a regional spectral/rate gate, exact COPY/NEG/Signed-CSE only after
mapped validation, and direct add/sub/skip RTL as the exact fallback. No
post-layout area, power, timing, full-model quality, or global compression
improvement is claimed.

## Hierarchical VQ V2

An earlier task-aware stage adds a hierarchy:

```text
global ternary codebook
+ group-cluster-local codebooks
+ frequency-ranked hardwired head
+ exact direct fallback
```

Against an activation-matched control, task-aware training wins held-out NMSE
on 38 of 48 approximate pairs and reduces the median NMSE by 23.95%. The
scientific result is still a joint Negative: no approximate row reaches both
`description_bpw < 1.58` and `output_nmse < 1e-3`.

Python and Chisel/CIRCT fixed-model RTL both pass independent VCS
testbenches. All 11 controlled Design Compiler rows are
`PASS_WITH_WAIVER`; 10 carry the documented minimum-capacitance waiver.
Mapped area/latency results are Mixed and remain pre-layout estimates.

## Current Verdict

The project no longer compresses all evidence into one GO/NO-GO label:

| Track | Current verdict | Decisive missing evidence |
|---|---|---|
| Exact storage | Positive in the tested row-exchangeable model class | Compiled row-cluster rANS/tANS or fused deployment throughput |
| Task-aware lossy codec | Mixed / projection-specific | V-only multi-layer validation on a new untouched quality suite |
| Fixed-model hardwired compute | Functional PASS; mapped benefit Local/Mixed | Declared system comparison including avoided weight-memory traffic |

Per-row enumerative coding is the exact-rate anchor, while row-cluster
rANS/tANS is the preferred deployment candidate. The lossy target is
`D_task + lambda_i R_index + lambda_s R_sparse + lambda_c R_codebook`, with all
rates measured from complete decodable representations. Hardwired compute no
longer uses sub-`1.58 bpw` as its success criterion.

The detailed earlier VQ/hardware evidence remains:

| Question | Result |
|---|---|
| Ternary extraction and artifact hashing | PASS |
| Complete rate accounting | PASS |
| V4 sequence-disjoint calibration/selection/final test | PASS, 256 / 128 / 128 from 4 / 2 / 2 sequences |
| V4 candidate points evaluated on final test | 1 / 108 (selected K sparse point only) |
| V4 exact hybrid beats direct lossless stream | 0 / 6 |
| V4 generic RTL validation | PASS, 42 / 42 rows |
| V4 matched DC status | 7 `PASS_WITH_WAIVER` + 3 explained `WARN`; report health 10 / 10 |
| Legacy V1 configurations below `1.2 bit/weight` | 2,218 / 2,400 |
| Legacy V1 joint `bpw < 1.2` and output `NMSE < 1e-3` | 0 / 2,400 |
| Legacy selected single-projection perplexity gate | FAIL |
| Python-generated RTL mapping reconstruction | PASS |
| Python + Chisel VCS validation | PASS, 34,304 comparisons |
| Yosys generic mapping | PASS, 7 / 7 designs |
| Design Compiler codebook engines | PASS, 9 / 9 |
| Design Compiler scalar comparison rows | WARN, 5 / 5 (`LINT-1`) |
| Integrated VQ tile area break-even | Conditional Positive at high reuse |
| V2 fair task-aware NMSE wins | 38 / 48 approximate pairs |
| V2 joint `bpw < 1.58`, `NMSE < 1e-3` | 0 / 48 |
| V2 Python + Chisel VCS | PASS, 3 / 3 runs |
| V2 controlled Design Compiler runs | `PASS_WITH_WAIVER`, 11 / 11 |
| Overall full-layer VQ + hardwired codebook GO | NO-GO; regional synthesis-gated route retained |

The best evaluated point below `1.2 bpw` is activation-aware `d=8, K=64`
with 10% exact escape correction:

```text
practical_bpw = 1.120673
output_nmse   = 0.028842
output_cosine = 0.992473
```

It is much better than weight-MSE VQ, but still far from the `1e-3` output
NMSE gate. The no-escape version reaches `0.917934 bpw` with output NMSE
`0.047732`.

## Streaming Hybrid State V0

The `exp/streaming-hybrid-state-v0` branch also contains a separate causal
video-state probe. It compares simple/Fourier predictors, raw and residual
multi-bit PQ, threshold/tree/MLP/DLGN controllers, and their open-loop
combination on the same 30-clip frozen-hidden corpus.

Its scientific result is intentionally split:

| Component | Result |
|---|---|
| Fourier predictor versus EMA | Negative |
| Residual VQ | Mixed |
| Hardened DLGN controller | Negative |
| Combined bounded-state representation | Mixed |
| Conditional visual compute | Negative |
| End-to-end Video-LLM quality | Unvalidated |

The strongest observation is that raw PQ4 reaches cosine `0.9835/0.9887`,
well above scalar INT4 at `0.9038/0.9368`. No learned policy reduces the true
encoder-required rate below 30%, because both innovation and refresh need the
current hidden state.

## Hardware Result

For the real layer-0 `q_proj`, `d=16, K=64` codebook, the width-aware
hardwired VQ tile is compared with a runtime 2-bit ternary arithmetic baseline
under the same 2 ns Design Compiler constraint:

| Reused rows `R` | Scalar area | VQ area | VQ area change | Scalar delay | VQ delay |
|---:|---:|---:|---:|---:|---:|
| 8 | 3,613.93 | 8,605.93 | +138.13% | 1.568 ns | 1.412 ns |
| 32 | 14,157.99 | 17,192.57 | +21.43% | 1.779 ns | 1.680 ns |
| 64 | 28,274.78 | 27,982.71 | -1.03% | 1.979 ns | 1.832 ns |
| 128 | 66,755.18 | 50,329.06 | -24.61% | 1.982 ns | 1.991 ns |

This is a synthesis-stage arithmetic-boundary comparison, not post-layout
PPA. Reported power is vectorless low-effort estimation. The hardware-positive
`d=16` codebook is also highly lossy (`output NMSE = 0.80536`), so it is not an
overall positive model result.

## Implementations

- Python VQ training: weight MSE, activation-aware, and product VQ.
- Task-aware hierarchical VQ: global/local codebooks, Fisher-style row
  importance, frequency-aware heads, and exact direct fallback.
- Practical rate accounting: indices, entropy, codebook, metadata, palettes,
  escape bitmap, and exact escape payload.
- Python RTL generation: direct, Signed CSE, width-aware Signed CSE,
  selectors, integrated VQ tiles, scalar baselines, and testbenches.
- Chisel 7.11 implementation: elaboration-time codebook and CSE constants,
  CIRCT-emitted synthesizable SystemVerilog, and an independent VCS testbench.
- EDA automation: explicit source closures, automatic top selection,
  per-connection environment initialization, archived logs/reports, strict
  warning classification, and malformed-payload recovery.

Hardwired VQ production RTL has no scalar weight SRAM/ROM or runtime scalar
weight port, and no file I/O, `initial`, dynamic array, DPI, or
simulation-only shortcut. The separately labeled scalar comparison module
does expose runtime 2-bit ternary coefficients by design.

## Evidence Map

- [Three-track research mainline](docs/RESEARCH_MAINLINE.md)
- [Research-mainline independent rereview](reviews/research_mainline_rereview.md)
- [Lossless entropy boundaries](docs/LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md)
- [Entropy-constrained task-PQ method](docs/ENTROPY_CONSTRAINED_TASK_PQ.md)
- [VQ theory and rate accounting](docs/VQ_THEORY.md)
- [Hardwired architecture and synthesis boundary](docs/VQ_HARDWARE_ARCHITECTURE.md)
- [Final VQ analysis](docs/VQ_FINAL_ANALYSIS.md)
- [Hierarchical VQ V2 method and results](docs/HIERARCHICAL_VQ_V2_RESULTS.md)
- [Hierarchical VQ V2 review](reports/HIERARCHICAL_VQ_V2_REVIEW.md)
- [Reproducibility commands](docs/REPRODUCIBILITY.md)
- [Mandatory review gates](docs/REVIEW_GATES.md)
- [One-page current summary](VQ_HARDWIRED_CODEBOOK_SUMMARY.md)
- [Chisel implementation](chisel_vq_codebook/README.md)
- [Chisel hierarchical VQ implementation](chisel_hierarchical_vq/README.md)
- [One-page V2 summary](HIERARCHICAL_VQ_V2_SUMMARY.md)
- [Streaming hybrid-state analysis](docs/STREAMING_HYBRID_STATE_V0_ANALYSIS.md)
- [Streaming related-work positioning](docs/STREAMING_HYBRID_STATE_RELATED_WORK.md)
- [Streaming one-page summary](STREAMING_HYBRID_STATE_V0_SUMMARY.md)

Machine-readable results are under [`results/`](results), codebook mappings
under [`mapping/vq_codebook/`](mapping/vq_codebook), generated SystemVerilog
under [`rtl/`](rtl), and self-checking testbenches under [`sim/`](sim).

## Quick Check

```bash
pytest -q
```

The release regression baseline is `283 passed, 1 skipped`; the skip is an
optional-dependency check.
Original model checkpoints, training `.npz` payloads, activations, private EDA
libraries, credentials, build caches, simulator logs, and archived netlists
are not published. Generated Chisel/SystemVerilog intentionally contains the
selected fixed ternary codebooks and weight crops needed to audit the hardware;
their redistribution remains subject to the upstream model terms.

## Historical Context

Earlier experiments remain in the repository:

- shared-decoder logic-memory compression was aggregate Negative: no non-raw
  aggregate row fell below the `1.58 bpp` reference;
- exact whole-matrix COPY/NEG reuse was weak beyond short row tiles;
- whole-matrix Signed CSE reduced structural terms but had mixed mapped PPA.

Those results motivated the current three-track direction. They are not
combined with entropy or VQ results to make a stronger cross-track claim.

## License

No open-source license has been selected. Do not assume redistribution rights
beyond what the repository owner explicitly grants.
