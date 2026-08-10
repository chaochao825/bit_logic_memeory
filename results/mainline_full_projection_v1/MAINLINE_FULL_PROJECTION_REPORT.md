# BitNet Mainline Full-Projection Validation

## 1. Executive Decision

| Track | New full-projection evidence | Decision |
|---|---|---|
| Exact storage | Q/K/V executable enumerative rates `1.283430 / 1.248009 / 1.260454 bpw` | Positive |
| Deployable exact storage | 16-table row-cluster rANS `1.299523 / 1.264202 / 1.276494 bpw` | Rate Positive; throughput unresolved |
| Task-aware lossy PQ | V-only PPL gate PASS; Q-only, K-only, and joint QKV FAIL | Mixed; continue V only |
| Fixed-model hardwire | Runtime scalar-weight traffic can be removed, but full-layer topology cost is unknown | Functional PASS; system benefit unresolved |

The technical integrity gate passed. All weight artifacts are complete
`3200x3200` layer-0 projections, all exact streams round-trip, every ETPQ fit
converged, stream/source hashes match, and the model's FP32 runtime ternary
source matches the encoded source before substitution.

The release rerun uses fail-closed protocol v2. It freezes the unique selected
row, candidate/selected-table SHA-256 values, source/reconstruction/stream
SHA-256 values, exact bits/bytes/bpw, FP32 dtype, two dataset and token-sequence
digests, four scenarios, and a 15-file checkpoint manifest. The rerun reproduced
all archived PPL and relative-delta values exactly (`max delta = 0`). Its config
SHA-256 is `f611a79736b7e564c6f346f4cd427cde30772a64bf798bc42d413bf8dd698d89`.
The same sole reviewer independently closed every initial finding and gives
the v3 release a PASS within this screening boundary.

## 2. Experiment Scope

- Checkpoint: local `bitnet_b1_58-3B` on server 210.
- Projections: layer-0 `q_proj`, `k_proj`, and `v_proj`.
- Weight shape: `3200x3200` per projection; 30,720,000 QKV weights total.
- Codec/fitting environment: requested `.../env/bitnet`.
- PPL fallback environment: existing `base-2-bitnet`, because `bitnet` is
  CPU-only and `bitnet-trans` lacks the required Transformers `StaticCache`.
- PPL source dtype: FP32. BF16 loading changed 5,907 Q trits at threshold and
  was correctly rejected by the source-integrity gate.
- PPL data: eight fixed 2,048-token sequences each from Wikitext-2 test and C4
  validation.

The PPL run is a layer-0 screening gate, not a whole-model quantization or
downstream benchmark.

## 3. Exact Entropy Results

| Projection | Enumerative bpw | Row-cluster rANS bpw | Per-row rANS bpw | Base3+Zstd bpw |
|---|---:|---:|---:|---:|
| Q | 1.283430 | 1.299523 | 1.304384 | 1.371164 |
| K | 1.248009 | 1.264202 | 1.268962 | 1.334073 |
| V | 1.260454 | 1.276494 | 1.281495 | 1.337610 |
| QKV aggregate | 1.263964 | 1.280073 | 1.284947 | 1.347616 |

The aggregate complete stream sizes are:

- nominal `1.58 bpw`: 6,067,200 bytes;
- per-row enumerative: 4,853,622 bytes;
- row-cluster rANS K=16: 4,915,481 bytes.

Thus the executable row-cluster stream is 18.98% smaller than nominal 1.58-bit
traffic at this boundary and only `0.016109 bpw` above enumerative. The full
projection preserves the crop-stage ordering, although absolute rates are
higher than the earlier 64-row estimates.

## 4. Deployment Baseline

The legacy singleton-agglomeration encoder scaled cubically in row count and
was replaced by deterministic smoothed-cross-entropy Lloyd clustering over
three-bin row histograms. On the real Q tensor, model construction fell from
more than six minutes without completion to 0.037 seconds. The BLMEC container
and decoder format did not change.

| Projection | Row-cluster median decode | Output Gtrit/s | Per-row rANS median decode |
|---|---:|---:|---:|
| Q | 3.6050 s | 0.002841 | 3.7713 s |
| K | 3.5783 s | 0.002862 | 3.7459 s |
| V | 3.6237 s | 0.002826 | 3.7447 s |

These are single-threaded Python reference timings. Sixteen minimal 12-bit
rANS symbol LUTs require 64 KiB, with approximately 384 bytes of shared
frequency/cumulative state. Adding 3,201 32-bit offsets costs `0.010003 bpw`
and changes row lookup from a length scan to O(1). No GPU, tANS, SIMD, or fused
decoder has been implemented, so deployment throughput remains open.

## 5. Task-PQ and PPL

Density-scaled sparse prefixes were rejected on the full-projection selection
split before PPL: they worsened weighted output NMSE for all three projections.
The frozen PPL candidates therefore use zero corrections.

| Scenario | Complete bpw | Selection NMSE | Final activation NMSE | Wikitext PPL delta | C4 PPL delta | Gate |
|---|---:|---:|---:|---:|---:|---|
| Q only | 1.037651 | 0.048377 | 0.044018 | +4.479% | +2.929% | FAIL |
| K only | 1.085555 | 0.016898 | 0.015672 | +2.511% | +1.606% | FAIL |
| V only | 1.093246 | 0.041992 | 0.037472 | +0.587% | +0.273% | PASS |
| QKV joint | 1.072151 | n/a | n/a | +8.561% | +5.311% | FAIL |

Baseline perplexities are 36.1153 on Wikitext-2 and 40.7424 on C4. The result
is projection-sensitive: K has the smallest layer-output NMSE but still fails
the 1% PPL gate, while V passes. Layer-output surrogates are useful for
selection but cannot replace model evaluation.

Track-B decision:

- proceed with V-only multi-layer validation under a new untouched quality set;
- stop the current Q/K and joint operating points;
- do not retune on these PPL sequences;
- treat scaled singleton-ranked sparse correction as Negative at full scale.

## 6. Hardwired Boundary

For one declared QKV layer invocation:

| Representation | Runtime weight bytes | Exact | Quality status |
|---|---:|---|---|
| Nominal 1.58 | 6,067,200 | yes | exact |
| Per-row enumerative | 4,853,622 | yes | exact |
| Row-cluster rANS | 4,915,481 | yes | exact |
| ETPQ c0 | 4,117,059 | no | joint gate FAIL |
| Direct hardwired topology | 0 scalar-weight bytes | yes | topology cost unresolved |

Hardwired `bpw` is **not applicable**, not zero. Weight information becomes
logic and routing, so a fair comparison must charge topology, activation
fanout, accumulators, routing/congestion, and compile-time specialization. The
current full `3200x3200` layer has not been synthesized or placed.

The separate 2,560-wide direct-row probe remains the only full-width mapped
anchor: 22,794 cells, 29,892.744 library area units, and a 1.704 ns path.
Signed CSE improved sampled delay but increased mean mapped area and vectorless
power. Those results are risk evidence, not a 3B full-layer PPA estimate.

## 7. Failures and Fallbacks

1. `/home/bit_logic_memory` does not exist on server 210; the established
   writable project root is `/home/wangmeiqi/bit_logic_memory`.
2. The requested `bitnet` environment has CPU-only PyTorch. It was retained for
   extraction, codecs, PQ fitting, and tests.
3. `bitnet-trans` has CUDA but Transformers 4.36.2 and failed model import.
4. Existing `base-2-bitnet` loaded the model on A800 and was used only for PPL.
5. BF16 model loading changed the ternary source; FP32 was required for exact
   source closure.
6. Row-cluster v1 exposed cubic encoder scaling; v2 fixed model construction.
7. A focused-codec report assumed Zlib; the report now accepts arbitrary codec
   subsets, and the completed streams were audited without re-encoding.
8. The first full-projection release review found that PPL provenance was
   consistent but not fail-closed. Protocol v2 now rejects candidate, stream,
   checkpoint, dtype, dataset, sequence, and scenario drift before inference;
   the same frozen experiment was rerun without numerical change.

No fallback changes the source tensor, candidate choice, PPL data, or reported
rate.

## 8. Completion and Open Work

Completed:

- full Q/K/V weight extraction and source closure;
- six-codec exact comparison with complete rate accounting;
- full-projection ETPQ fitting and frozen selection;
- model-level single/joint PPL screening;
- fail-closed candidate/model/data identity enforcement and adversarial tests;
- repeated Python rANS deployment baseline;
- explicit storage-versus-hardwire system boundary.

Not yet completed:

- compiled CPU/GPU rANS or tANS and fused decode-to-MAC throughput;
- V-only evaluation across layers and a larger untouched quality suite;
- full-scale or tiled fair synthesis of hardwire versus entropy decoder plus
  accumulator and memory boundary;
- placed/routed area, timing, activity-based power, or energy;
- full-projection null-source reruns (the attribution controls remain the
  reviewed 64-row experiment);
- a stronger interaction-aware sparse correction optimizer.

## 9. Artifacts

- Exact codec report: `remote_snapshot_v3/lossless/full_qkv/LOSSLESS_ENTROPY_CODEC_REPORT.md`
- PPL results: `remote_snapshot_v3/results/etpq_full_projection_ppl.csv`
- PPL frozen config: `remote_snapshot_v3/runtime/configs/entropy_task_pq_full_projection_preregistered.json`
- Deployment report: `remote_snapshot_v3/results/lossless_deployment/LOSSLESS_DEPLOYMENT_BASELINE.md`
- System boundary: `remote_snapshot_v3/results/system_boundary/HARDWIRED_SYSTEM_BOUNDARY.md`
- Independent rereview: `../../reviews/mainline_full_projection_rereview.md`
- Remote summary archive: `manifests/mainline_summary_artifacts_v3.tar.gz`
- Remote summary archive SHA-256: `4b0a4f59a99245aac1ebfaf9c3b963ff5cd0f30ba5d0e8fdff93f3fdbe963a2a`

Executable streams and full weight artifacts remain preserved under
`/home/wangmeiqi/bit_logic_memory/work/mainline_full_projection_v1` on server
210. The local snapshot contains tables, reports, protocols, hashes, and run
status files.
