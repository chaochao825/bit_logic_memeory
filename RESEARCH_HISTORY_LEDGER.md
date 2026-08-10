# Research History, Attempts, and Results

Updated: 2026-08-10

This is the canonical history of the repository. It records successful,
negative, invalid, superseded, parked, and still-planned work. The linked raw
tables and review reports remain authoritative when a summary and an artifact
differ.

## Status Vocabulary

| Status | Meaning |
|---|---|
| `POSITIVE` | The frozen test passed within its declared boundary. |
| `MIXED` | The method works functionally or locally, but does not generalize across the tested scope or metrics. |
| `NEGATIVE` | A valid frozen test failed its decision rule. This is retained evidence, not an implementation failure. |
| `INVALID` | The run cannot support a scientific claim because identity, accounting, or control closure was incomplete. |
| `SUPERSEDED` | A later replay corrects or strengthens the same experiment. The older result remains provenance only. |
| `PARKED` | Deliberately inactive until a stated revival condition is met. |
| `PLANNED` | Protocol or idea exists, but no accepted result exists. |
| `EXTERNAL` | Prior work or a systems reference, not evidence produced by this repository. |

`BOUNDARY` and `BASELINE` identify comparison points rather than pass/fail
claims. Qualified labels such as `LOCAL_POSITIVE`, `NEGATIVE_GLOBAL`, or
`POSITIVE_ATTRIBUTION` inherit the base status but narrow its scope; they must
not be shortened when cited.

## Bottom Line

The project did not find one universal ternary-weight compression mechanism.
It found four different cost domains that must not be collapsed:

```text
exact source bits
  -> task-preserving rate-distortion
  -> arithmetic circuit structure
  -> deployed topology and dataflow cost
```

The strongest repeatable source signal is row-wise ternary-composition
heterogeneity. The strongest functional signal is projection/layer-dependent
error tolerance. Exact long-pattern reuse is weak globally, and mapped CSE is
local and synthesis-dependent. These observations led to the accepted
[Information-to-Topology mainline](docs/INFORMATION_TO_TOPOLOGY_MAINLINE.md)
and its sharper scientific hypothesis, Conditional Functional
Rate-Distortion. RC-PATC is retained as a prototype and historical paper
direction; it is not the current novelty claim.

## Complete Method Ledger

### Exact Source Representation

| Attempt | Accepted result | Status | Decision and evidence |
|---|---|---|---|
| Nominal `1.58 bpw` / `log2(3)` | Useful alphabet reference only | `BOUNDARY` | It is neither a complete codec nor a hardware-area baseline. |
| Raw 2-bit trits / base-3 packing | Correct baseline; avoidable redundancy remains | `BOUNDARY` | Retained for container comparisons. |
| Generic zlib/Zstd/bzip2/LZMA | Base-3 plus generic compression improves raw packing but loses to row-aware models | `MIXED` | [Lossless boundary report](results/lossless_entropy_boundaries_v3/LOSSLESS_ENTROPY_CODEC_REPORT.md) |
| Global Huffman/arithmetic/rANS | Executable and exact, but pays one global source model | `MIXED` | Establishes the global-model baseline. |
| Per-row arithmetic/rANS | Exact and much better than global coding | `POSITIVE` | Shows row identity carries source information, but transmits many row models. |
| Per-row enumerative/type-class coding | Full Q/K/V rates `1.283430/1.248009/1.260454 bpw`; aggregate `1.263964 bpw` | `POSITIVE` | Best measured exact storage endpoint; near its declared row-exchangeable bound. |
| Row-cluster rANS, 2/4/8/16 tables | Aggregate K=16 rate `1.280073 bpw` | `POSITIVE` | Preferred deployment candidate because the small rate penalty buys fewer tables and independent streams. Python throughput is insufficient. |
| Zero-mask plus sign factorization | Useful exact factorization; no broad extra short-range grammar | `MIXED` | Order-0 is useful; order-1/2 are worse after overhead. |
| Horizontal order-1/order-2 contexts | Do not beat order-0 in the tested ordering | `NEGATIVE` | CTW/PPM-style expansion is deprioritized until a new controlled ordering or context gives material gain. |
| Matched-marginal, per-row, and zero-mask/sign shuffles | Per-row shuffles retain nearly all exact gain | `POSITIVE_ATTRIBUTION` | The measured source gain is row composition, not adjacent-column order. |
| Shape-reweighted sampled exact rates | `1.506598 bpw` for 3B and `1.574341 bpw` for large | `BOUNDARY` | Ideal payload reductions are `4.65%` and `0.36%`. Applying TOM's reported ROM-area fraction gives only illustrative die-area upper bounds of `2.69%` and `0.21%`; these are not local PPA. |

### Lossy and Functional Representation

| Attempt | Accepted result | Status | Decision and evidence |
|---|---|---|---|
| Scalar ternary quantization | Rate-matched lossy baseline | `BASELINE` | Used to separate generic rate-distortion from vector effects. |
| Standard VQ/PQ | Improves MSE on both real and matched-random ternary sources | `MIXED` | VQ/PQ exploits lossy rate-distortion, not necessarily trained coordinate grammar. [Attribution report](results/attribution_stage1_q64_s4/INFORMATION_ATTRIBUTION_ANALYSIS.md) |
| Activation-aware/task-aware VQ | Stronger output NMSE than weight-MSE VQ | `POSITIVE_TREND` | Earlier matched comparisons reduce median output NMSE by `54.23%`, but model-quality gates remain required. |
| Exact VQ/PQ residual | `0/1365` complete exact streams beat the best same-source direct lossless codec | `NEGATIVE` | Closed as a general exact codec unless a new residual model beats the same-source enumerative baseline. |
| Entropy-constrained task-PQ (ETPQ) | Complete executable PQ/rANS streams; V is strongest | `MIXED` | Crop points do not reach the frozen `1e-2` NMSE target. Full layer-0 V-only passes the PPL gate; Q, K, and joint QKV fail. |
| Sparse sensitive correction | Adds about `0.060-0.071 bpw` for passing Q/K/V crop points | `LOCAL_POSITIVE` | K reaches `6.31e-4` final-test NMSE at `1.5252 bpw`; selection and final test are disjoint. |
| Fisher-weighted dense low-rank correction | Needs rank 64-96 and an estimated `2.16-3.24 bpw` | `NEGATIVE` | Uneconomical on the tested residuals; revive only where a predeclared spectral gate passes. |
| Additive multi-codebook, lattice, and trellis quantization | Literature-motivated alternatives | `PLANNED` | Not implemented or measured in this repository. |

### Conditional PQ Index Models

| Attempt | Accepted result | Status | Decision and evidence |
|---|---|---|---|
| Fixed row-histogram classes for frozen PQ indices | Full layer-0 Q/K/V rate `1.072151 -> 0.950346 bpw`, saving `0.121805 bpw` or 11.36% | `POSITIVE_BOUNDED` | Reconstruction and task behavior are unchanged. Conditional entropy coding is prior art; the contribution is the BitNet context and executable audit. [Validation](docs/ROW_CONDITIONED_INDEX_PRIOR_VALIDATION.md) |
| Six multi-layer context priors on 24 crops | Global `1.160714`, learned hyperprior `1.141997 bpw`; 6/12 confirmation endpoints positive | `NEGATIVE_BROAD_GATE` | Attention aggregate is positive, FFN aggregate negative. The broad crop gate fails, so full matrices and conditional ECVQ were correctly not run. [Gate closure](docs/CONTEXT_PRIOR_MULTILAYER_RESULT.md) |
| Projection-adaptive full-matrix row prior | Confirmation Q/K/V `1.109692 -> 0.996464 bpw`; all seven projections save `0.028073 bpw` with fallback | `NEGATIVE_ATTRIBUTION_GATE` | Coding gain is real, but it exceeds per-row-shuffle q95 by only `0.004256 bpw`, below the frozen `0.03` margin. Conditional ECVQ remains closed. [Full result](results/attention_adaptive_full_v1/ATTENTION_ADAPTIVE_FULL_RESULT.md) |
| Python conditional decode | All 12 adaptive endpoints are slower; I/O break-even `0.347 MB/s` | `NEGATIVE_ENGINEERING` | No load-time or inference acceleration claim. A fused compiled consumer is a separate experiment. |
| Conditional ECVQ assignment under the row prior | Not executed because its prerequisite gate failed | `PARKED` | Do not revive by silently weakening the null-control margin. |

### Fixed-Model Logic and Hardware Lowering

| Attempt | Accepted result | Status | Decision and evidence |
|---|---|---|---|
| Address-only logic ROM | Mean/median total cost `6.4482/6.2417 bpw`, balanced accuracy `0.3334`, zero successful rows | `NEGATIVE` | A local-address truth-table decoder plus exact correction is much worse than raw storage under complete accounting. [Legacy report](results/legacy_shared_decoder/report.md) |
| Dictionary plus exact residual | Mean/median total cost `3.6225/2.6918 bpw`, balanced accuracy `0.7326`, zero aggregate wins | `NEGATIVE_GLOBAL` | It is a stronger weak baseline than address-only ROM, but codebook, codes, residuals, and metadata erase the gain. |
| Shared differentiable logic decoder, Route A | Soft decoder plus code and exact residual does not beat aggregate raw rate | `NEGATIVE` | Soft gates are not a hardened netlist and cannot support a hardware claim. [Legacy report](results/legacy_shared_decoder/report.md) |
| Classical clustered decoder, Route B | Mean/median total cost `3.8625/2.9512 bpw`; some individual blocks are compressible, but no aggregate row is below `1.58 bpw` | `NEGATIVE_GLOBAL` | The per-block tail is an adaptive-hybrid clue only; it does not establish global compression. |
| Direct hardwired ternary V0 | Bit-exact add/sub/skip Python and synthesizable RTL | `FUNCTIONAL_POSITIVE` | Baseline with no runtime scalar-weight port; this is a change of realization, not zero physical storage. |
| Tile-local exact COPY/NEG K=2 V1 | Bit-exact pair fusion passes | `MIXED` | Tile-8 raw reuse is inflated by zero segments; nonzero-weighted reuse falls from 9.76% at tile 8 to zero at tile 128. Broad learned exact reuse is Negative. |
| K<=4 group fusion | Proposed extension | `PARKED` | Not run because K=2 broad reuse did not justify a larger exact search. |
| Approximate COPY/NEG plus residual | Proposed extension | `PARKED` | Not run in the hardwire track; approximation belongs under an explicit task-quality gate. |
| Exact Signed CSE | Structural proxy falls `37.84%-42.61%` | `MIXED` | Delay improves in 15/18 mapped points, but area is positive in only 1/18 and mean area/power worsen. Retain only through synthesis-gated regional selection. |
| Hardwired ternary VQ/codebook engine | High reuse can amortize codebook arithmetic | `NEGATIVE_QUALITY` | `0/2400` points jointly meet `<1.2 bpw` and `<1e-3` output NMSE. A smaller mapped high-reuse point has unusable quality. |
| Hierarchical VQ V2 | Task-aware fitting wins 38/48 approximate comparisons | `NEGATIVE_JOINT_GATE` | `0/48` points jointly meet `<1.58 bpw` and `<1e-3` NMSE; mapped result is Mixed. |
| Synthesis-calibrated hybrid V3/V4 | RTL validation passes; selected exact mapped changes range from `-17.298%` to `+17.941%` area | `LOCAL_MIXED` | Exact-route incidence and structural proxies do not predict mapped cost. Direct fallback and synthesis-in-the-loop selection are mandatory. |
| Full-layer PPA, place and route, silicon power | Not performed | `PLANNED` | No post-layout area, power, timing, or silicon claim is allowed. |

### Integrated Source-Function and System Work

| Attempt | Accepted result | Status | Decision and evidence |
|---|---|---|---|
| RC-PATC paper direction | Unified row-conditioned exact/PQ codec proposal | `SUPERSEDED_AS_MAINLINE` | Useful prototype, but too close to established conditional coding and mixed-precision allocation to be the core insight. Preserved under [paper/rc_patc](paper/rc_patc/README.md). |
| Information-to-Topology | Source, function, circuit, and system cost are separate compiler stages | `ACCEPTED_MAINLINE` | [Decision record](.research-control/docs/decisions/RDR-0001-adopt-information-to-topology-mainline.md) |
| Static block-diagonal Source-Function allocator | Cross-model Combined wins 4/4 common-feasible targets, but only 1/4 within-model aggregate targets | `NEGATIVE_TRANSFER` | Strong rank signal remains (`0.8972` overall Spearman), but the frozen universal transfer rule is refuted. [Decision](docs/SOURCE_FUNCTION_MAINLINE_DECISION.md) |
| Conditional Functional Rate-Distortion | Scientific refinement after the adverse transfer result | `BOUNDED_HYPOTHESIS` | Context-dependent task curvature may matter; no new codec is implied. |
| Functional Topology Resynthesis | Search the task-equivalent ternary class for a lower-cost directly mapped representative | `PROPOSED` | This is the candidate non-incremental core, not an accepted decision. It removes runtime decoder/residual machinery and is promoted only if functional-topology slack transfers under full-model quality and common-boundary synthesis. [Proposal](docs/FUNCTIONAL_TOPOLOGY_RESYNTHESIS_PROPOSAL.md) |
| Exact topology transfer `EXP-001` | Direct/COPYNEG/Signed-CSE on 12 untouched 3B tiles, 36 DC points | `PLANNED` | Protocol exists; it has not been executed. It remains the current topology gate. |
| Context-stability diagnostic | Proposed test for the layer-0 transfer boundary | `PROPOSED` | Pending researcher priority and must not replace `EXP-001` silently. |

### Separate Side Study and External References

| Attempt | Accepted result | Status | Decision and evidence |
|---|---|---|---|
| Streaming hidden-state raw PQ | PQ4 cosine `0.9835/0.9887` on frozen states | `MIXED` | Different source and objective; never pooled with fixed-weight evidence. |
| Fourier predictor | No useful predictive gain | `NEGATIVE` | Closed in the streaming side study. |
| DLGN controller / conditional encoder skip | Does not lower true encoder-required rate below 30% | `NEGATIVE` | Closed pending a different causal signal and an end-to-end task. |
| Taalas model-specialized silicon | Supports the systems relevance of fixed-model specialization | `EXTERNAL` | Public information is not a local transistor-level baseline. |
| TOM standard-cell ternary ROM | Closest public logic-ROM/P&R baseline | `EXTERNAL` | Local source-matched reproduction is still pending; an addressable ROM still performs a logical read. |

## Superseded, Invalid, and Failed Runs

These records are intentionally not hidden by the final result.

| Run or version | Classification | Why it stopped or was replaced | Accepted successor |
|---|---|---|---|
| Shared-decoder aggregate experiment | Valid Negative | Decoder, code, residual, and metadata remained above the raw aggregate boundary | Direction switched from logic-memory compression to fixed-model lowering. |
| Lossless codec V1 | Integrity `FAIL` | The original container did not close both source and encoded-stream identity | V2 dual-digest container; V3 adds row-cluster granularity and passes review. |
| Entropy-task-PQ V1 | Review `FAIL` | Executable streams and accounting passed, but the two-pass centroid updater did not implement the claimed exact argmin and 8/13 selected fits had an unconverged component | V2 exhaustively checks all 81 four-trit centroids, rejects nonconverged fits, replays 405/405 streams, and passes rereview. [V1 status](results/entropy_constrained_task_pq_v1_20260730/STATUS.md) |
| VQ/PQ attribution first review | Review `FAIL` | Task operating points were conflated, task-signal/source identities were not fail-closed, real-source identity was too weak, and iid COPY/NEG scope was unstated | Same reviewer closed all findings after distinct-rate reporting, full identity binding, adversarial tests, exact matrix checks, and heterogeneous-source qualification. [Review](reviews/vq_information_attribution_review.md) |
| Synthesis-calibrated VQ V3 first review | Review `FAIL` | Heldout Fisher/NMSE leaked into fitting or selection, and archived Tcl used `compile_ultra` while metadata reported `compile` | V4 recollected split-isolated signals, regenerated results, verified executed compile mode and source closure, and passed rereview. [Initial review](reviews/synthesis_calibrated_vq_v3_review.md) [resolution](reviews/synthesis_calibrated_vq_v3_review_resolution.md) |
| Row-conditioned crop | `SUPERSEDED` | Standalone index experiment did not yet integrate the complete ETPQ stream | `crop_executable`. |
| Row-conditioned full | `SUPERSEDED` | Full rows were present, but integrated executable/provenance closure was incomplete | `full_executable`, then reviewed `full_validated`. |
| Multi-layer context `crop` | `SUPERSEDED` | maxT candidates did not share one synchronized row permutation | `crop_syncmaxt`. |
| Multi-layer context `crop_syncmaxt` | `SUPERSEDED` | The review amendment was not yet recorded in the protocol snapshot | `crop_syncmaxt_final`; the broad gate remains FAIL. |
| Attention-adaptive probe 1 | Fail-closed engineering failure | The audit incorrectly required numeric code IDs to survive canonicalization, even when reconstruction and frozen-codeword provenance were unchanged | Audit now checks reconstruction and codeword provenance; failed artifacts remain in remote trash. |
| Attention-adaptive probe 2 | Fail-closed engineering failure | Runner serialized an obsolete heldout metric key | Updated to `heldout_net_gain_bits/bpw`; regression test added; third probe passed. |
| SFCT frontier V1 / `EXP-000` | `INVALID` | Projection/count joins lacked complete source and case-level identity closure; a generic circuit ratio was easy to overread | V2 tightens boundaries; V3 / `EXP-002` is the accepted fail-closed audit. |
| Information-to-Topology initial release review | Review `FAIL` | `EXP-000` could silently join different artifacts, mapped scope was asserted rather than proved, `EXP-001` was unbounded/unfair across service contracts, and the ROM/runtime-read claim was too broad | `EXP-002` closes identities and circuit cases; `EXP-001` is narrowed to 36 exact full-vector points; direct topology and addressable ROM claims are separated. [Review](reviews/information_to_topology_mainline_review.md) [resolution](reviews/information_to_topology_mainline_review_resolution.md) |
| Mainline technical report first review | Review `FAIL` | RC-PATC's conditional PQ-index prior was presented above its evidence level, and codec differences were over-attributed to entropy engines despite probability/framing confounds | Seven claim, accounting, and gate fixes closed; final review PASS. [Review](reviews/bitnet_mainline_technical_report_review.md) |
| Source-Function PQ fit, max 30 iterations | Engineering failure | Several product codebooks hit the frozen convergence cap | Retry only failed jobs at max 80. |
| Source-Function PQ fit, max 80 iterations | Engineering failure | Large-model jobs converged, but at least two 3B jobs still hit the cap | Retry only failed jobs at max 200; candidate grid and seeds unchanged. |
| Source-Function allocator raw-Fisher preflight | Fail-closed implementation mismatch | Verifier omitted the collector's `1e-8` floor on zero-Fisher rows; no selection manifest or heldout values were exposed | Floor replay fixed; final selection/result unchanged. |
| Static Source-Function transfer V1 | Valid adverse result | Cross-model transfer is strong, but frozen within-model support rule fails | Narrow to Conditional Functional Rate-Distortion; do not patch the allocator post hoc. |
| RC-PATC manuscript draft | Historical draft | It predates the Source-Function adverse result and accepted Information-to-Topology decision | Retain as a paper-development artifact, not current status. |

## Evidence and Publication Boundary

Code, configs, compact CSV/JSON/Markdown results, reviews, and research-control
records are versioned. Large regenerated bitstreams and intermediate arrays are
kept outside Git via `.gitignore`; their sizes and SHA-256 identities remain in
the corresponding manifests. See
[GitHub Evidence Manifest](docs/GITHUB_EVIDENCE_MANIFEST.md).

## Current Decision Surface

```text
Exact storage:                  Positive in the tested row-aware model class
Task-aware lossy representation: Mixed and projection-specific
Conditional index recoding:    Real coding gain, trained-structure gate failed
Broad exact logic reuse:        Negative
Mapped exact topology:          Local/Mixed
Static Source-Function transfer: Negative under the frozen rule
Accepted mainline:              Information-to-Topology
Immediate unexecuted gate:      EXP-001 exact topology transfer
```

The current status and machine-readable experiment registry are
[.research-control/STATUS.md](.research-control/STATUS.md) and
[.research-control/experiments/registry.csv](.research-control/experiments/registry.csv).
