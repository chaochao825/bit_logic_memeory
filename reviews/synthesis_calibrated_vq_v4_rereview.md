# Synthesis-Calibrated VQ V4 Independent Rereview

## Major Issues

None.

## Minor Issues

1. **[Minor] The high-level DC summary flattens three retained `WARN` rows into a `10/10` report-health PASS.** `README.md:82` and `README.md:128`, and similarly `CURRENT_METHODS_AND_RESULTS.md:275`, say that all ten rows pass report health. The underlying evidence correctly retains K direct, K exact-residual, and Up exact-residual as raw `WARN` rows (`results/synthesis_calibrated_vq_v4/hardware/dc_synthesis.csv:2`, `:3`, and `:9`) and classifies them separately as `PASS_WITH_EXPLAINED_OPTIMIZER_WARNING`. The warnings are explained `LINT-52` constant-output folding or `LINT-1` final optimizer residue, so they do not invalidate the measured comparisons, but a raw WARN should remain visibly distinct in the public summary. Prefer: `7 PASS_WITH_WAIVER; 3 WARN with explained optimizer warnings; 10/10 archives passed the secondary report-health contract`.

2. **[Minor] One explanatory document does not place the crop/PPA boundary directly beside the quoted K/V percentages.** `RANDOM_TERNARY_PQVQ_ANALYSIS.md:197-204` calls V a selected/localized crop but states K `+17.941%` and V `-17.298%` without explicitly saying in that paragraph that both are selected `16x128`, SCC28 pre-layout crop estimates. `paper/paper/main.tex:451-489`, `CURRENT_METHODS_AND_RESULTS.md:267-276`, and the source artifact do state the boundary correctly. Add the same one-sentence boundary here to remove any projection-wide reading.

## Verdict

**PASS**

| Dimension | Sub-verdict | Basis |
|---|---|---|
| Functional | **PASS** | Six generated cases trace to ternary source crops and hashes; direct and exact-residual reconstruction are bit-exact; all six three-way Icarus simulations pass. |
| Scientific | **PASS** | The 4/2/2 sequence split is genuinely disjoint; row importance is calibration-only; correction selection is selection-only; six fixed bases and only selected K receive permitted final-test reports. |
| RTL / synthesizability | **PASS** | Chisel and emitted flat-port SystemVerilog use bounded signed arithmetic and synthesizable synchronous logic; Verilator/Icarus/Yosys evidence is 18/6/18 PASS. |
| Evidence / claims | **PASS** | Codec, hashes, DC deltas, and paper numbers reproduce. V/K are selected `16x128` pre-layout crop results, not full-layer PPA. Minor wording precision remains as listed above. |
| Release readiness | **PASS** | The original V3 blockers are resolved. The two documentation clarifications should be made before public release; no experiment or synthesis rerun is required for them. |

The broad lossless conclusion remains correctly Negative: one exact hybrid stream is below 1.58 bpw, but **0/6** exact hybrid streams beat their measured direct lossless ternary streams. The selected K sparse point is a task-rate operating point, not a source-compression success.

## Audit Checklist

1. **PASS - Strict 4/2/2 information flow and no final-test leakage.** `scripts/collect_vq_task_signals.py:380-420` enables gradients only for the first four calibration sequences; `:476-479` records calibration-only importance and three-way sequence isolation. The artifacts independently reproduce `[0,256) / [256,384) / [384,512)` activations and `[0,4) / [4,6) / [6,8)` sequences for all six projections. `scripts/train_hierarchical_vq.py:414-433` computes selection and final metrics separately, while `:492` records `joint_score_split=selection`. The frozen run has one fixed VQ configuration per projection, hence six predeclared bases. Sparse ranking uses calibration importance/activations (`scripts/synthesis_calibrated_hybrid.py:1190-1195`) and candidate tables initially leave final test blank (`:1227-1234`, `:1257-1280`). Aggregate selection ranks by measured rate and selection NMSE only (`scripts/run_synthesis_calibrated_suite.py:39-59`), then evaluates only the selected point (`:126-136`). Actual tables contain 42 sparse plus 66 low-rank candidates: exactly one correction candidate, K sparse, has final test; all 66 low-rank candidates are blank. Six base final-test values are reported but never enter fitting, route selection, correction selection, or hardware-window selection.

2. **PASS - Ten matched DC archives and source closure.** Independent archive parsing found ten unique run IDs, ten unique tops, and ten unique one-file source closures. Every archive contains exactly one generated Tcl whose sole active compile command is exactly `compile_ultra -no_autoungroup`; Tcl TOP, payload TOP, flow-status role TOP, CSV TOP, flist source, and local generated module all agree. All runs have zero DC errors, zero black boxes, and no timing violations under matched 6 ns constraints. Raw status remains seven `PASS_WITH_WAIVER` plus three `WARN`; secondary report health is seven `PASS` plus three `PASS_WITH_EXPLAINED_OPTIMIZER_WARNING`.

3. **PASS - Legacy V3 surrogate is excluded.** `results/synthesis_calibrated_vq_v3/hardware/multicase/synthesis_cost_model.json` records `training_case_count: 7` and non-transferability. `results/synthesis_calibrated_vq_v3/README.md:1-11`, `paper/paper/main.tex:493-498`, and `CURRENT_METHODS_AND_RESULTS.md:278-282` label V3 as superseded and explicitly exclude its seven-pair surrogate from V4 acceptance.

4. **PASS - Portable V4 publication tree and superseded V3.** Both the repository portability function and an independent broader scan found zero Windows or private Unix absolute paths in `results/synthesis_calibrated_vq_v4` (57 publication text files) and zero in the sanitized V3 tree. V4 references use stable `external://` identifiers; V3 has an explicit superseded notice.

5. **PASS - Ternary provenance, hashes, codec, and RTL evidence.** All six local weight mirrors contain only `{-1,0,+1}` and independently reproduce region hashes and trit counts in `layer0_six_weight_manifest.csv`; all are marked `real_model` with `fallback_used=False`. Signal arrays and calibration-only importance reproduce their recorded hashes. An independent in-memory reconstruction regenerated all six direct streams and all 42 hybrid streams: byte count, every bit-accounting field, roundtrip flag, and exact-source flag match the CSVs; all direct streams and 24 exact hybrid rows decode to the original weights. Low-rank rows explicitly set `complete_stream=False`, so their payload is correctly treated as an analytical factor estimate.

6. **PASS - Chisel/RTL source trace and arithmetic.** Deterministically rerendering each `GeneratedCase.scala` from the weight mirror, route artifact, crop coordinates, seed, and generator produced byte-identical source for all six cases. For each crop, `reconstructed + residual == original`; the reviewed Q case is a `16x128` crop at row 208/column 2176. `StreamingLayer.scala:6-71` uses explicit signed extension and fixed-width modular add/subtract; `:74-174` implements flat ports, synchronous active-low reset, start/valid sequencing, and registered output. A 16-bit accumulator covers the signed 128-term int8 bound. Static scanning of 18 design SV files found no design-side `initial`, file I/O, DPI, delays, dynamic arrays, or runtime weight memories. The archive reports 18 Verilator lint PASS, six Icarus three-way PASS (`105` vectors and `5040` comparisons each), and 18 Yosys PASS.

7. **PASS - Numerical and claim consistency.** Recomputed complete exact/direct rates confirm one exact stream below 1.58 bpw and zero exact streams below direct. K's selected sparse point is `1.525224609375` bpw with final-test NMSE `0.0006314210700708468`. The DC audit reproduces V area `-17.298412%` and K area `+17.940888%`; both rows carry the boundary `Selected 16x128 RTL crop; SCC28 TT 0.8V 25C pre-layout compile_ultra estimate`. `paper/paper/main.tex:331-344`, `:451-489`, and `:550-561` exclude routed/signoff/full-layer PPA and power claims. README and consolidated methods preserve the same bounded interpretation. Minor wording exceptions are listed above.

## Commands And Evidence

- `python -B -m pytest -q -p no:cacheprovider`: **188 passed, 1 skipped in 4.73 s**.
- Read-only invocation of every function in `scripts/audit_synthesis_calibrated_v4.py`: **PASS**, no failures; the recomputed object exactly equals `results/synthesis_calibrated_vq_v4/audit_summary.json`.
- Independent candidate scan: **42 sparse + 66 low-rank = 108**; six predeclared base final reports; **one** correction final evaluation, selected K; zero low-rank final evaluations.
- Independent codec regeneration: **42/42** hybrid rows and **6/6** direct rows match archived byte/bit accounting; **24** hybrid rows are exact and reconstruct source.
- Independent Chisel trace: **6/6** `GeneratedCase.scala` files match deterministic rerender; all exact residuals recover the original crop and all weight/route hashes match.
- Independent RTL evidence scan: **18 Verilator + 6 Icarus + 18 Yosys = 42/42 PASS**; 18 emitted design modules contain none of the prohibited nonsynthesizable/runtime-weight constructs.
- Independent DC archive scan: **10/10** archives have one Tcl, one source, exact compile command, matching TOP/manifest/source closure; raw statuses are **7 PASS_WITH_WAIVER + 3 WARN**, not 10 raw PASS rows.
- Portability scans and `assert_portable`: **PASS**, zero absolute-path findings in V4; V3 is sanitized and marked superseded.
- Existing Tectonic evidence was inspected: the current build log records a six-page output with no undefined references. A fresh paper build was not run because the requested mandatory checks were pytest/scientific audit and the review was constrained to one output file.

Limitations: remote DC was not rerun; this review validated the ten retained local archive bundles and their reports. The full checkpoint tensors were not reloaded solely to recompute full-tensor hashes; the six model-derived crop mirrors, row metadata, region hashes, ternary values, strict replay, and generated-source closure were independently checked. These limits do not affect the crop-scoped verdict.

## Recommended Next Step

Before public release, revise the two high-level passages so the three raw DC `WARN` rows remain explicit and every K/V area percentage is immediately labeled as a selected `16x128` pre-layout crop estimate. Then rerun the portable freeze, pytest, and scientific audit; no model training, RTL generation, simulation, Yosys, or DC rerun is indicated by this rereview.
