# Mainline Full-Projection Narrow Rereview

- Review date: 2026-07-31
- Repository: `E:\Codex_work\ssh_experiment\bit_logic_memeory_github`
- Branch: `exp/vq_information_attribution`
- Canonical evidence: `results/mainline_full_projection_v1/remote_snapshot_v3`
- Scope: same sole reviewer, narrow closure review of the findings in `reviews/mainline_full_projection_review.md`. Implementation and result artifacts were read-only; only this report was added.

## Overall Verdict

**PASS for release readiness within the declared full-projection screening boundary.**

Both prior major issues and all four prior minor issues are closed. Protocol v2 is fail-closed to the selected codec artifacts and evaluation identity, the server-210 rerun preserved all ten scientific result rows exactly, and the authoritative documentation now gives one consistent full-projection narrative.

This PASS is an integrity and release-consistency verdict. The scientific quality result remains **Mixed**: V-only passes the frozen PPL gate, while Q-only, K-only, and joint QKV fail. It does not promote the experiment to broad model-quality, deployable decoder-throughput, full-layer synthesis, or PPA evidence.

## Prior Major Issue Closure

1. **CLOSED: PPL protocol and evaluator are now fail-closed.**

   - Protocol v2 freezes all three selected candidates, including unique candidate identity, K/lambda/correction count, shape/count, selection identity, candidate/selected-table SHA-256, source/reconstruction/stream SHA-256, and exact bits/bytes/bpw at [entropy_task_pq_full_projection_preregistered.json:2](../configs/entropy_task_pq_full_projection_preregistered.json#L2) and [entropy_task_pq_full_projection_preregistered.json:25](../configs/entropy_task_pq_full_projection_preregistered.json#L25).
   - The same config freezes FP32 plus a 15-file path/size/SHA-256 checkpoint manifest at [entropy_task_pq_full_projection_preregistered.json:110](../configs/entropy_task_pq_full_projection_preregistered.json#L110), two Arrow-file and token-sequence digests, `8 x 2048`, and the four scenario definitions at [entropy_task_pq_full_projection_preregistered.json:133](../configs/entropy_task_pq_full_projection_preregistered.json#L133).
   - The loader verifies both table digests, requires exactly one selection-chosen row, joins it to exactly one candidate row, and compares every frozen scalar/hash field at [evaluate_entropy_task_pq_ppl.py:164](../scripts/evaluate_entropy_task_pq_ppl.py#L164), [evaluate_entropy_task_pq_ppl.py:193](../scripts/evaluate_entropy_task_pq_ppl.py#L193), and [evaluate_entropy_task_pq_ppl.py:230](../scripts/evaluate_entropy_task_pq_ppl.py#L230). It then decodes the physical stream and rechecks source/reconstruction hashes and bits/bytes/bpw at [evaluate_entropy_task_pq_ppl.py:259](../scripts/evaluate_entropy_task_pq_ppl.py#L259).
   - Config schema, checkpoint files, dataset identities, token sequences, CLI assertions, and candidate closures are checked before model inference at [evaluate_entropy_task_pq_ppl.py:349](../scripts/evaluate_entropy_task_pq_ppl.py#L349), [evaluate_entropy_task_pq_ppl.py:657](../scripts/evaluate_entropy_task_pq_ppl.py#L657), and [evaluate_entropy_task_pq_ppl.py:683](../scripts/evaluate_entropy_task_pq_ppl.py#L683). Model-source ternary identity is checked before baseline inference, and each patched reconstruction is checked before scenario inference at [evaluate_entropy_task_pq_ppl.py:753](../scripts/evaluate_entropy_task_pq_ppl.py#L753) and [evaluate_entropy_task_pq_ppl.py:804](../scripts/evaluate_entropy_task_pq_ppl.py#L804).
   - Independent artifact joining found one selected row and one matching candidate row per projection, all frozen fields and table hashes consistent, the canonical config SHA-256 equal to `f611a79736b7e564c6f346f4cd427cde30772a64bf798bc42d413bf8dd698d89`, and zero join/accounting errors.

2. **CLOSED: authoritative full-projection rates and gate status are consistent.**

   - The research mainline gives full K16 Q/K/V rates `1.299523 / 1.264202 / 1.276494 bpw` and explicitly confines `1.275625 / 1.185273 / 1.201055` to the earlier 64-row crop at [RESEARCH_MAINLINE.md:45](../docs/RESEARCH_MAINLINE.md#L45) and [RESEARCH_MAINLINE.md:59](../docs/RESEARCH_MAINLINE.md#L59).
   - Its current task-PQ boundary reports the completed V-only PASS and Q/K/joint FAIL, including the fail-closed rerun, at [RESEARCH_MAINLINE.md:115](../docs/RESEARCH_MAINLINE.md#L115). The unified protocol gives the same completed verdict and V-only next gate at [UNIFIED_ENTROPY_RATE_DISTORTION_PROTOCOL.md:157](../docs/UNIFIED_ENTROPY_RATE_DISTORTION_PROTOCOL.md#L157).
   - `README.md`, `CURRENT_METHODS_AND_RESULTS.md`, and `RANDOM_TERNARY_PQVQ_ANALYSIS.md` agree on the full rates and projection-specific PPL decision at [README.md:61](../README.md#L61), [CURRENT_METHODS_AND_RESULTS.md:477](../CURRENT_METHODS_AND_RESULTS.md#L477), and [RANDOM_TERNARY_PQVQ_ANALYSIS.md:240](../RANDOM_TERNARY_PQVQ_ANALYSIS.md#L240).

## Prior Minor Issue Closure

1. **CLOSED: high-risk PPL invariants now have adversarial tests.** The candidate test mutates every frozen candidate field, including both table digests, source/reconstruction/stream hashes, and all physical-rate fields at [test_evaluate_entropy_task_pq_ppl.py:198](../tests/test_evaluate_entropy_task_pq_ppl.py#L198). The fail-closed suite covers checkpoint name/size/SHA, config completeness, differing CLI assertions, dataset file/sequence hashes, model source/scale, patched trits, and successful/exceptional restoration at [test_evaluate_entropy_task_pq_ppl_fail_closed.py:105](../tests/test_evaluate_entropy_task_pq_ppl_fail_closed.py#L105), [test_evaluate_entropy_task_pq_ppl_fail_closed.py:155](../tests/test_evaluate_entropy_task_pq_ppl_fail_closed.py#L155), [test_evaluate_entropy_task_pq_ppl_fail_closed.py:177](../tests/test_evaluate_entropy_task_pq_ppl_fail_closed.py#L177), and [test_evaluate_entropy_task_pq_ppl_fail_closed.py:200](../tests/test_evaluate_entropy_task_pq_ppl_fail_closed.py#L200).

2. **CLOSED: focused lossless source-control wording is accurate.** The report conditions shuffle invariance on controls actually being present, labels this run real-weights-only, and describes `source_control_audit.csv` as covering real weights and any included controls at [LOSSLESS_ENTROPY_CODEC_REPORT.md:67](../results/mainline_full_projection_v1/remote_snapshot_v3/lossless/full_qkv/LOSSLESS_ENTROPY_CODEC_REPORT.md#L67), [LOSSLESS_ENTROPY_CODEC_REPORT.md:71](../results/mainline_full_projection_v1/remote_snapshot_v3/lossless/full_qkv/LOSSLESS_ENTROPY_CODEC_REPORT.md#L71), and [LOSSLESS_ENTROPY_CODEC_REPORT.md:97](../results/mainline_full_projection_v1/remote_snapshot_v3/lossless/full_qkv/LOSSLESS_ENTROPY_CODEC_REPORT.md#L97).

3. **CLOSED: a full replay recipe is present.** Extraction, real-only six-codec lossless execution, per-projection full ETPQ transfer, fail-closed PPL, deployment benchmark, and system-boundary commands are documented at [REPRODUCIBILITY.md:505](../docs/REPRODUCIBILITY.md#L505). The recipe also states that differing frozen assertions fail before inference at [REPRODUCIBILITY.md:562](../docs/REPRODUCIBILITY.md#L562).

4. **CLOSED: checksum sidecar is portable.** `mainline_summary_artifacts_v3.sha256` contains the archive basename rather than a stale repository-relative path. Its digest matches the physical archive and the value published at [MAINLINE_FULL_PROJECTION_REPORT.md:171](../results/mainline_full_projection_v1/MAINLINE_FULL_PROJECTION_REPORT.md#L171).

## Server-210 Rerun And Archive Evidence

- `remote_snapshot_v3/logs/etpq_full_projection_ppl.status` records `PPL_STATUS=0`, `PPL_PROTOCOL_VERSION=2`, `PPL_DTYPE=float32`, and the `base-2-bitnet` environment.
- Independent keyed comparison of v2 and v3 PPL CSVs found `10` rows in each, identical scenario/dataset/candidate/gate fields, and `MAX_NUMERIC_DELTA=0` across bits, bpw, PPL, PPL deltas, thresholds, sequence dimensions, and token counts. Runtime seconds were intentionally excluded from the scientific-identity comparison.
- V3 metadata records config SHA-256 `f611a79736b7e564c6f346f4cd427cde30772a64bf798bc42d413bf8dd698d89`, FP32, and 15 checkpoint files. Its candidate, checkpoint, dataset, sequence, and scenario identities match protocol v2.
- Archive SHA-256 independently recomputes to `4b0a4f59a99245aac1ebfaf9c3b963ff5cd0f30ba5d0e8fdff93f3fdbe963a2a`. All `48/48` archive members match the corresponding `remote_snapshot_v3` files byte-for-byte.

## Commands And Results

```text
python -m pytest -q \
  tests/test_evaluate_entropy_task_pq_ppl.py \
  tests/test_evaluate_entropy_task_pq_ppl_fail_closed.py
  8 passed in 0.39s

python -m pytest -q
  237 passed, 1 skipped in 6.71s

Independent v2/v3 keyed CSV comparison
  SEMANTIC_MATCH=True
  MAX_NUMERIC_DELTA=0
  V2_ROWS=10, V3_ROWS=10

Get-FileHash mainline_summary_artifacts_v3.tar.gz -Algorithm SHA256
  4b0a4f59a99245aac1ebfaf9c3b963ff5cd0f30ba5d0e8fdff93f3fdbe963a2a

Independent selected/candidate/config/metadata join
  Q/K/V unique selected rows=PASS
  frozen field/hash/accounting errors=0

Targeted Markdown local-link scan
  checked=77, broken=0

git diff --check
  exit 0; informational LF-to-CRLF warning for .gitignore only
```

The bounded rereview did not repeat the 178-second GPU PPL inference. It audited the archived server-210 status/log/metadata and independently compared its complete scientific output with the prior run, as requested.

## Remaining Issues

**None within the narrow release-closure scope.**

Residual research limitations remain explicit: the aggregate PPL quality gate is FAIL because only V passes; the lossless full-projection run is real-weights-only; Python decode timing is not deployable GPU/tANS throughput; and zero runtime scalar-weight bytes for hardwire is neither zero bpw nor PPA.

## Release Recommendation

Release the v3 snapshot and archive with protocol config SHA-256 `f611a797...8d89` and archive SHA-256 `4b0a4f59...3a2a` as the canonical full-projection evidence. Advance only the V projection to a preregistered multi-layer evaluation on untouched quality data. Keep Q/K/joint task-PQ, compiled entropy-decoder deployment, and full-scale hardwire synthesis as separate unresolved gates.
