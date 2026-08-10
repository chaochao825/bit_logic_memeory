# Mainline Full-Projection Independent Review

- Review date: 2026-07-31
- Repository: `E:\Codex_work\ssh_experiment\bit_logic_memeory_github`
- Branch: `exp/vq_information_attribution`
- Canonical evidence: `results/mainline_full_projection_v1/remote_snapshot_v2`
- Scope: sole independent read-only review. No implementation, result, or source document was changed; only this report was added.

## Overall Verdict

**FAIL for release readiness.**

The executable evidence itself is substantially healthy: full-row provenance, all 18 physical lossless streams, complete-rate accounting, the selection-only ETPQ decision, archived PPL arithmetic, Python deployment scoping, and the hardwired system boundary all passed independent checks. Release is blocked by (1) a PPL preregistration/integrity contract that is not fail-closed to the selected stream and evaluation identity, and (2) contradictory current claims in the authoritative mainline documents.

| Area | Verdict |
|---|---|
| Full-projection source/protocol scope | PASS |
| Exact lossless artifacts and accounting | PASS |
| ETPQ artifact selection evidence | PASS |
| PPL numerical/source substitution evidence | PASS with provenance limitation |
| PPL preregistration enforcement | FAIL |
| Deployment/hardwired claim boundaries | PASS |
| Documentation consistency/release readiness | FAIL |

## Major Issues

1. **[P1] The evaluator cannot enforce the stated frozen-candidate and frozen-evaluation contract.**

   The protocol claims that candidate ID, K, lambda, correction count, bit count, and bpw all match the frozen config and stream at [docs/ENTROPY_TASK_PQ_FULL_MODEL_PROTOCOL.md:57](../docs/ENTROPY_TASK_PQ_FULL_MODEL_PROTOCOL.md#L57). The config actually freezes only candidate ID/K/lambda/correction count and selection metrics at [configs/entropy_task_pq_full_projection_preregistered.json:24](../configs/entropy_task_pq_full_projection_preregistered.json#L24); it contains no selected-results digest, source/reconstruction/stream SHA-256, `total_bits`, or `total_bpw`. It also names datasets but does not bind their file/sequence hashes or the complete model checkpoint identity at [configs/entropy_task_pq_full_projection_preregistered.json:68](../configs/entropy_task_pq_full_projection_preregistered.json#L68).

   Correspondingly, `load_candidate` checks only K, correction count, and lambda against the config at [scripts/evaluate_entropy_task_pq_ppl.py:119](../scripts/evaluate_entropy_task_pq_ppl.py#L119). It checks source/rate against the mutable candidate CSV and executable stream, not against frozen values, at [scripts/evaluate_entropy_task_pq_ppl.py:143](../scripts/evaluate_entropy_task_pq_ppl.py#L143), and never verifies that the row is the `SELECTED_ON_SELECTION_SPLIT` row in `selected_results.csv`. `_load_config` validates only a version and policy string at [scripts/evaluate_entropy_task_pq_ppl.py:209](../scripts/evaluate_entropy_task_pq_ppl.py#L209). The CLI can override sequence count/length at [scripts/evaluate_entropy_task_pq_ppl.py:340](../scripts/evaluate_entropy_task_pq_ppl.py#L340), and arbitrary `--dataset NAME PATH` inputs are hashed only after loading at [scripts/evaluate_entropy_task_pq_ppl.py:377](../scripts/evaluate_entropy_task_pq_ppl.py#L377).

   This review found **no observed PPL-to-selection leakage in the canonical artifacts**: each candidate table contains no PPL/final-test field, each selected row is `c0`, every scaled correction has worse selection NMSE and negative selection benefit, and metadata records the current config SHA-256. Nevertheless, a different self-consistent candidate stream, dataset sequence set, evaluation length, or model with the same checked layer-0 ternary Q/K/V source can pass the current loader while retaining the label `preregistered`. That makes the published fail-closed integrity claim stronger than the code.

   **Required fix:** freeze and enforce the selected-results SHA, candidate source/reconstruction/stream SHA-256, exact bits/bpw, full model/checkpoint identity, dtype, dataset file and sequence SHA-256, sequence count/length, and scenario list. Require the candidate to be the unique selection-chosen row, reject all CLI overrides that differ from the frozen values, and add adversarial tests for every field.

2. **[P1] The authoritative mainline still gives contradictory current rates and stale gate status.**

   README identifies `docs/RESEARCH_MAINLINE.md` as authoritative at [README.md:10](../README.md#L10). That document correctly gives full `3200x3200` K16 rates `1.299523 / 1.264202 / 1.276494 bpw` at [docs/RESEARCH_MAINLINE.md:45](../docs/RESEARCH_MAINLINE.md#L45), but then calls the old 64-row crop rates `1.275625 / 1.185273 / 1.201055 bpw` the current deployment result at [docs/RESEARCH_MAINLINE.md:59](../docs/RESEARCH_MAINLINE.md#L59). The latter numbers are not the full-projection operating point.

   In addition, the protocol's “Current Boundary” still says the next lossy gate is future full-model PPL at [docs/UNIFIED_ENTROPY_RATE_DISTORTION_PROTOCOL.md:157](../docs/UNIFIED_ENTROPY_RATE_DISTORTION_PROTOCOL.md#L157), although the full-projection PPL screening is complete. The newly revised `README.md`, `CURRENT_METHODS_AND_RESULTS.md`, and `RANDOM_TERNARY_PQVQ_ANALYSIS.md` correctly report V-only PASS and Q/K/joint FAIL, so the repository now contains two incompatible current narratives.

   **Required fix:** replace or explicitly label the crop rates in `RESEARCH_MAINLINE.md`, update the unified protocol's current boundary to the completed PPL verdict and V-only next gate, and ensure every “current/authoritative” table points to `remote_snapshot_v2` rather than the crop-only result.

## Minor Issues

1. **[P2] High-risk PPL invariants are weakly tested.** The current test covers parameter embedding and rejection based on `row_selection`, but the accepted fixture omits selected-results identity and stream/reconstruction hashes at [tests/test_evaluate_entropy_task_pq_ppl.py:83](../tests/test_evaluate_entropy_task_pq_ppl.py#L83). There is no automated mutation test for nonidentity rows, tensor/source/model mismatch, dataset/config override, patched-trit failure, or restoration after a successful or exceptional scenario. The implementation does perform model-source comparison, patched-trit comparison, and `finally` restoration at [scripts/evaluate_entropy_task_pq_ppl.py:411](../scripts/evaluate_entropy_task_pq_ppl.py#L411) and [scripts/evaluate_entropy_task_pq_ppl.py:463](../scripts/evaluate_entropy_task_pq_ppl.py#L463), but these critical paths need direct tests.

2. **[P3] The focused lossless report has one stale artifact-description sentence.** It correctly says the full run is real-weights-only at [LOSSLESS_ENTROPY_CODEC_REPORT.md:69](../results/mainline_full_projection_v1/remote_snapshot_v2/lossless/full_qkv/LOSSLESS_ENTROPY_CODEC_REPORT.md#L69), but later describes `source_control_audit.csv` as checks “for all null sources” at [LOSSLESS_ENTROPY_CODEC_REPORT.md:93](../results/mainline_full_projection_v1/remote_snapshot_v2/lossless/full_qkv/LOSSLESS_ENTROPY_CODEC_REPORT.md#L93). The CSV contains three real identity rows and no null rows. The NaN-table regression itself is closed.

3. **[P3] Full-projection replay instructions are absent.** [docs/REPRODUCIBILITY.md:455](../docs/REPRODUCIBILITY.md#L455) still documents only the 64-row lossless/null run, and [docs/REPRODUCIBILITY.md:481](../docs/REPRODUCIBILITY.md#L481) only the crop ETPQ run. It does not provide the full extraction, real-only six-codec, per-projection transfer, PPL, deployment, or system-boundary commands used for this release. The protocols retain most parameters, but the release should have one executable replay recipe.

4. **[P3] The local checksum sidecar has a nonportable target path.** [mainline_summary_artifacts_v2.sha256:1](../results/mainline_full_projection_v1/manifests/mainline_summary_artifacts_v2.sha256#L1) names `results/mainline_summary_artifacts_v2.tar.gz`, which does not exist relative to the repository root or sidecar directory. The digest value itself is correct; use the actual repo-relative path or the archive basename.

## Requirement-by-Requirement Audit

1. **PASS: `--max-rows 0` and full scope.** `select_rows` returns every identity row when `row-limit <= 0` at [scripts/extract_ternary_blocks.py:23](../scripts/extract_ternary_blocks.py#L23). Both full drivers map nonpositive `max_rows` to no slicing and require `full_tensor`, source-shape equality, and identity rows before writing `full_projection` at [scripts/run_lossless_entropy_comparison.py:100](../scripts/run_lossless_entropy_comparison.py#L100) and [scripts/run_entropy_task_pq.py:96](../scripts/run_entropy_task_pq.py#L96). Canonical protocols record `max_rows: null`, `row_scope: full_projection`, and `3200x3200` for Q/K/V.

2. **PASS: exact lossless Q/K/V.** All 18 CSV rows are `PASS`, exact, `3200x3200`, and 10,240,000 weights. For every row, `header + checksum + probability model + framing + payload + padding == total_bits == 8*total_bytes`, and bpw recomputes exactly. Independent remote replay verified 18/18 physical streams, manifest file SHA/size, internal full source digest, and decoder output. Enumerative Q/K/V rates are `1.2834296875 / 1.24800859375 / 1.26045390625`; K16 rates are `1.2995234375 / 1.26420234375 / 1.27649375`. Aggregate bytes are 4,853,622 and 4,915,481 respectively. The protocol identifies `deterministic-smoothed-cross-entropy-lloyd-v2`; an independent Q timing replay produced `0.040919 / 0.035572 / 0.032782 s`, consistent with the reported 0.037 s construction figure.

3. **PASS for current artifacts; FAIL for fail-closed enforcement.** Q/K/V each contain exactly `c0` and one density-scaled candidate. Scaled selection NMSE is worse (`0.118538 > 0.048377`, `0.028091 > 0.016898`, `0.051757 > 0.041992`) and selection benefits are negative. Only `c0` appears as `SELECTED_ON_SELECTION_SPLIT`; candidate CSVs contain no PPL or final-test columns. The enforcement defect is Major Issue 1.

4. **PASS for archived PPL execution evidence.** The evaluator requires full tensors, identity rows, compact tensor hash, full stream/source digest, exact loaded-model ternary source, exact patched trits, and restores every scenario in `finally`. The metadata joins the three full source hashes and records FP32, `base-2-bitnet`, dataset/sequence hashes, and config SHA. Recomputed PPL deltas/gates match all 10 CSV rows: V-only `+0.587%/+0.273%` PASS; Q, K, and joint FAIL. The fallback explanation is scoped honestly, although the rejected BF16/alternative-environment diagnostics are prose/status evidence rather than archived full logs.

5. **PASS: deployment benchmark boundary.** Every output labels single-threaded Python reference timing; no GPU, SIMD, tANS, fused-kernel, energy, area, or PPA claim is made. The optional 3,201-entry offset index recomputes to `0.010003125 bpw`, and the 64 KiB K16 LUT is explicitly a lower implementation reference, not measured memory area.

6. **PASS: hardwired boundary.** Direct hardwire is reported as zero runtime scalar-weight bytes with `complete_bpw=not_applicable`, not zero-rate compression. Full `3200x3200` logic, wiring, congestion, fanout, and power remain unresolved; the older mapped probe is explicitly not promoted to full-layer PPA.

7. **FAIL for release consistency; PASS for regression/link hygiene.** Major Issue 2 and the minor documentation items remain. Local Markdown targets checked 75/75, `git diff --check` exited zero, focused lossless tests passed 13/13, and the full suite passed 231 with one optional-dependency skip. `.gitignore` contains `*.etpq` and `*.blmec`; no such stream is tracked or included in the 46-file summary archive.

## Independent Evidence

```text
Get-FileHash ...mainline_summary_artifacts_v2.tar.gz -Algorithm SHA256
  eb73360030234657c2da9dde9e2dab7a4fd635e875f2a93dd8940918ef56888a

Independent tarfile member-to-snapshot SHA comparison
  ARCHIVE_MEMBERS=46
  SNAPSHOT_HASH_MISMATCHES=0

Independent local CSV/accounting/source/manifest replay
  LOSSLESS_ROWS=18, MANIFEST_ROWS=18, ERRORS=0
  aggregate enumerative=4,853,622 bytes, 1.2639640625 bpw
  aggregate K16=4,915,481 bytes, 1.2800731770833333 bpw

Server-210 physical replay with /home/wangmeiqi/zhuoziying/env/bitnet
  REMOTE_LOSSLESS_STREAMS_VERIFIED=18/18
  REMOTE_LOSSLESS_INTERNAL_SOURCE_JOIN=18/18
  Q/K/V TERNARY_FULL_HASH_COUNTS_PASS

Independent ETPQ/config/PPL recomputation
  ETPQ_PPL_ERRORS=0
  protocol_config_sha256=d37ac38f63c08846615fa7a50ed81343cb75f71178579b082911845f14f58bf1
  technical_integrity_gate=PASS, aggregate quality_gate=FAIL

python -m pytest -q tests/test_lossless_entropy_codecs.py tests/test_run_lossless_entropy_comparison.py
  13 passed

python -m pytest -q
  231 passed, 1 skipped

Independent Markdown local-link scan
  checked=75, broken=0

git diff --check
  exit 0 (only an informational CRLF conversion warning for .gitignore)
```

## Claim Audit

- **Supported:** full-projection exact storage rates, bit-exact physical streams, row-cluster-v2 reference behavior, selection-negative scaled corrections, V-only PPL PASS, Q/K/joint FAIL, Python-only deployment timing, and zero runtime scalar-weight bytes for hardwire.
- **Not supported and not claimed by the canonical report:** GPU/tANS throughput, fused decode, full-model quantization success, downstream quality, full-layer synthesis, post-layout PPA, or zero-bpw hardwiring.
- **Too strong until Major Issue 1 is fixed:** fail-closed “preregistered/frozen evaluation” wording. The present artifacts are consistent with the protocol, but the evaluator does not cryptographically or structurally enforce the complete frozen identity.

## Recommended Next Step

Do not publish this full-projection release yet. First make the PPL protocol immutable and fail-closed, add its adversarial provenance/restoration tests, and regenerate or re-audit the PPL metadata under that exact config without retuning candidates. Then correct the authoritative rate/gate narrative and add a full replay recipe. A narrow rereview can close those release items without rerunning lossless fitting or the full codec sweep; the canonical streams and numerical tables do not need regeneration unless their newly frozen identities differ.
