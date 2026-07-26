# Synthesis-Calibrated VQ Review Resolution

This document resolves findings from
`reviews/synthesis_calibrated_vq_v3_review.md`. The original review is preserved
unchanged. V3 evidence affected by leakage or unverified compile-mode provenance
is superseded rather than silently rewritten.

## Resolution Status

| Original finding | Resolution | Evidence |
|---|---|---|
| Held-out leakage through row importance and candidate selection | **Resolved in strict V4** | `collect_vq_task_signals.py` assigns 256/128/128 positions to disjoint 4/2/2 full-sequence groups. `train_hierarchical_vq.py` rejects artifacts without this contract. Sparse and low-rank selection use selection NMSE; exactly one selected K point is evaluated on final test. |
| Requested `compile` did not match archived `compile_ultra` | **Resolved by rerun** | The EDA renderer replaces exactly one active compile command. `run_hvq_multicase_dc.py` requests `compile_ultra`, reads archived Tcl, and accepts a run only when it finds exactly `compile_ultra -no_autoungroup`. V4 uses shortened top names to avoid Windows archive truncation. |
| Paper claimed a surrogate fit to 19 rows while only seven exact-vs-direct comparisons existed | **Resolved** | Paper and consolidated status now state seven paired comparisons. The V3 surrogate is rejected and is not used for V4 route acceptance. |
| Publication artifacts contained host-absolute paths | **Resolved** | `freeze_synthesis_calibrated_v4_results.py` parses JSON/CSV structurally, excludes binary/log payloads, converts external references to stable `external://` URIs, and fails if an absolute path remains. |
| Incomplete or weakly audited DC archives | **Resolved for V4 measured cases** | Every V4 archive contains payload, one-file flist, generated Tcl, log, netlist, area/QoR/setup/hold/constraint/check reports, and mode verification. `summarize_synthesis_calibrated_v4_dc.py` records black boxes, errors, warning IDs, WNS, mapped cells, area, and optimizer effects. |
| Final `LINT-1` / constant-output warnings were insufficiently surfaced | **Resolved** | The DC audit retains and counts final `LINT-1` and `LINT-52` warnings. They are reported as explained optimizer evidence, never removed from the record. |

## No-Leakage Replay

- Eight cached C4 sequences, 64 selected positions per sequence.
- Calibration/Fisher: sequences `[0,4)`, activations `[0,256)`.
- Route selection: sequences `[4,6)`, activations `[256,384)`.
- Final test: sequences `[6,8)`, activations `[384,512)`.
- Recollection preserved all six activation and Fisher hashes.
- Retraining with CLI base seed `20280163` reproduced every published VQ
  selection NMSE, final-test NMSE, and description-rate field exactly. The
  artifact's derived final-fit seed remains `20299609`.
- Six predeclared bases are each reported once on final test without using that
  metric for fitting or selection. Across 108 correction candidates, one and
  only one `final_test_evaluated=True` row remains: K at 1.525224609375
  bit/weight and final-test NMSE 0.0006314210700708468.

## Claim Corrections

- K is the only V4 exact hybrid below 1.58 bit/weight.
- Zero of six exact hybrid streams beats the matched direct lossless stream.
- Passing a task-distortion/rate gate is not described as source compression.
- Low-rank rates remain factor-only estimates and no low-rank candidate sees
  final-test data.
- Window term reduction remains a structural proxy, not PPA.
- DC values are selected `16 x 128` pre-layout crop estimates, not full-layer or
  routed PPA.
- Vectorless power is diagnostic only and excluded from positive claims.

## Verification

- Python unit suite: 188 tests passed, one optional `networkx` test skipped.
- Generic hardware matrix: 18 Verilator lint, six independent three-way Icarus
  simulations, and 18 Yosys synthesis runs passed.
- Strict scientific audit checks ternary source hashes, signal hashes, split
  isolation, candidate/final-test policy, complete codec roundtrip, RTL evidence,
  DC report health, compile command, source closure, and path portability.

## Remaining Boundary

The evidence remains limited to one checkpoint, layer 0, six deterministic
256-row crops, and selected `16 x 128` synthesis windows at one library corner.
No full-model quality, full-layer area/timing, routed PPA, or activity-based power
claim is made.

Independent re-review status: **PASS**. See
`reviews/synthesis_calibrated_vq_v4_rereview.md`; no major issue remained, and
its two documentation clarifications were incorporated before release.
