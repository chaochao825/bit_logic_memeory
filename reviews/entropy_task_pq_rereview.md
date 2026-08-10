# Entropy-Constrained Task-PQ V2 Independent Rereview

- Review date: 2026-07-30
- Repository: `E:\Codex_work\ssh_experiment\bit_logic_memeory_github`
- Branch: `exp/vq_information_attribution`
- Scope: current working tree, including uncommitted V2 artifacts. The review was read-only except for this report.

## Overall Verdict

**PASS**

The prior HIGH issue and all three prior minor issues are closed. The four-trit centroid is now an exact assigned-cluster argmin over all `3^4 = 81` candidates; convergence requires both assignments and codebooks to stabilize; all 45 archived V2 fits converged; all 405 ETPQ streams pass decoder-derived component accounting; all 54 lossless endpoints join to the corresponding source by full SHA-256; and nonzero correction padding is rejected even when the outer stream digest is recomputed.

| Area | Verdict | Evidence boundary |
|---|---|---|
| Prior major issue | PASS / CLOSED | Exact assigned-cluster centroid update and converged alternating fixed points; this is not a global rate-distortion optimum. |
| Prior accounting minor | PASS / CLOSED | Decoder-derived physical fields agree with all 405 CSV rows. |
| Prior full-SHA minor | PASS / CLOSED | All 54 lossless streams decode to the complete source SHA-256 used by their ETPQ projection. |
| Prior padding minor | PASS / CLOSED | Rehashed noncanonical correction padding fails closed. |
| Tests | PASS | Focused `20 passed`; full suite `225 passed, 1 unrelated skip`. |
| Claim/release boundary | PASS | Layer-crop rate-distortion only; no PPL, full-model quality, global-optimum, causal-attribution, GPU-throughput, or PPA claim. |

## Prior Major Issue Closure

1. **CLOSED: exact four-dimensional ternary centroid and joint fixed-point convergence.**

   The centroid candidate generator enumerates the Cartesian product `{-1,0,+1}^d` at [scripts/vq_core.py:437](../scripts/vq_core.py#L437). For the published `d=4` case, `_update_activation_full` forms the assigned-cluster weighted quadratic objective and evaluates every candidate before selecting `argmin` at [scripts/vq_core.py:449](../scripts/vq_core.py#L449) and [scripts/vq_core.py:474](../scripts/vq_core.py#L474). This is an exact global argmin **for the assigned-cluster centroid subproblem**, not for the complete alternating ECVQ problem.

   I independently recomputed the direct distortion

   ```text
   sum_b sample_weight_b * (w_b - c)^T Sigma_b (w_b - c)
   ```

   for all 81 candidates in 250 randomized trials covering 595 nonempty clusters. The implementation's centroid always attained the exhaustive minimum (`595/595`, zero mismatches). A second independent fixed-point probe over 80 converged randomized fits verified that the stored assignment cost was minimal (including ties) and that another centroid update left the codebook unchanged.

   The outer loop separately computes `unchanged_assignment` and `unchanged_codebook` and declares convergence only when both are true at [scripts/vq_core.py:694](../scripts/vq_core.py#L694). The runner rejects restarts for which any component is nonconverged at [scripts/run_entropy_task_pq.py:110](../scripts/run_entropy_task_pq.py#L110), then records per-component iterations, flags, aggregate convergence, maximum iterations, and solver identity at [scripts/run_entropy_task_pq.py:627](../scripts/run_entropy_task_pq.py#L627).

   The V2 table contains `405` rows grouped into `45` unique `(projection, requested_k, lambda_ratio)` fits, with nine correction prefixes per fit. All `45/45` unique fits report every component converged. The maximum component iteration count is `27`, first represented by the Q `K=16`, `lambda_ratio=1.0` fit at [candidate_results.csv:91](../results/entropy_constrained_task_pq_v2_20260730/candidate_results.csv#L91), below the protocol cap of `50` at [protocol.json](../results/entropy_constrained_task_pq_v2_20260730/protocol.json).

   As an independent artifact check, I reran all 45 winner fits on server 210 from the frozen weights and calibration signals using the archived seeds and parameters. Results were: `45/45` all-component converged, maximum `27` iterations, exact component-iteration strings and fit metrics, `45/45` byte-identical uncorrected base streams, and zero errors. Therefore all 405 published correction variants derive from converged fits.

## Prior Minor Issue Closure

1. **CLOSED: decoder-derived accounting is now checked field by field.**

   `_decode_index_components` derives weak-composition model bits/storage/padding, framing, rANS bytes, ideal entropy, and fixed-width references from the encoded bytes at [scripts/entropy_task_pq.py:224](../scripts/entropy_task_pq.py#L224). The top-level decoder independently balances header, active-K, codebook, index, and correction storage against `len(stream) * 8` at [scripts/entropy_task_pq.py:520](../scripts/entropy_task_pq.py#L520). The result auditor compares all integer accounting fields at [scripts/audit_entropy_task_pq_results.py:312](../scripts/audit_entropy_task_pq_results.py#L312), all floating rate fields at [scripts/audit_entropy_task_pq_results.py:334](../scripts/audit_entropy_task_pq_results.py#L334), and decoded metadata at [scripts/audit_entropy_task_pq_results.py:371](../scripts/audit_entropy_task_pq_results.py#L371).

   My independent decoder replay covered `405/405` streams and compared every corresponding CSV component: geometry, header, active-K, codebook, model logical/storage/padding bits, framing, rANS, fixed and ideal index measures, correction logical/storage/padding bits, Rice parameter, totals, rates, active Ks, format, and source/reconstruction/stream hashes. There were zero discrepancies, and all 405 stream paths were unique.

2. **CLOSED: exact-lossless source validation uses complete SHA-256.**

   The runner now requires and compares both the compact identifier and full matrix SHA-256 at [scripts/run_entropy_task_pq.py:163](../scripts/run_entropy_task_pq.py#L163) and [scripts/run_entropy_task_pq.py:201](../scripts/run_entropy_task_pq.py#L201). The result audit joins `lossless_baselines.csv` to each projection's ETPQ source using the full `source_sha256` at [scripts/audit_entropy_task_pq_results.py:397](../scripts/audit_entropy_task_pq_results.py#L397). The lossless decoder also verifies the decoded canonical matrix against the complete digest embedded in its stream at [scripts/lossless_entropy_codecs.py:1398](../scripts/lossless_entropy_codecs.py#L1398).

   An independent server-210 replay decoded all `54/54` saved streams: 18 codecs for each of Q, K, and V. For every stream, the full digest of decoded values matched (a) its V2 lossless row, (b) the original lossless-V3 manifest row, and (c) the corresponding ETPQ source digest; stream SHA-256 and physical byte length also matched. There were zero errors and exactly one full source hash per projection.

3. **CLOSED: correction padding is canonical and fail-closed after rehash.**

   The decoder now masks unused bits in the final correction byte and rejects any nonzero value at [scripts/entropy_task_pq.py:478](../scripts/entropy_task_pq.py#L478). The adversarial unit test mutates an unused bit, recomputes the header's stream digest, and still requires rejection at [tests/test_entropy_task_pq.py:108](../tests/test_entropy_task_pq.py#L108).

   I repeated this attack against every V2 stream having correction padding: `318` streams tested, zero canonical decode failures, and `0/318` rehashed nonzero-padding mutations accepted.

## New Major Issues

**None.**

## New Minor Issues

**None.**

## Independent Evidence

### Commands and bounded checks

```text
git status --short --branch
  branch: exp/vq_information_attribution
  dirty working tree reviewed without reverting or editing user files

python -B -m pytest -q -p no:cacheprovider \
  tests/test_vq_core.py tests/test_entropy_task_pq.py \
  tests/test_run_entropy_task_pq.py
  20 passed in 0.31s

python -B -m pytest -q -p no:cacheprovider -rs
  225 passed, 1 skipped in 5.46s
  skip: tests/test_signed_cse.py:30, optional networkx is not installed

Independent exhaustive centroid probe
  randomized trials=250, nonempty assigned clusters=595
  candidate count per four-trit cluster=81, argmin mismatches=0
  converged-fit fixed-point probes=80, errors=0

Independent V2 artifact/decoder replay
  candidates=405, streams decoded=405, unique stream paths=405
  unique fits=45, converged fits=45, rows per fit=9
  maximum component iterations=27, accounting/hash errors=0

Server-210 frozen-fit replay
  environment=/home/wangmeiqi/zhuoziying/env/bitnet
  fits replayed=45, all-component converged=45
  exact uncorrected base-stream byte matches=45, errors=0

Server-210 lossless replay
  streams decoded=54/54, codecs per projection=18
  full decoded/source/manifest SHA-256 mismatches=0

Independent correction-padding attack
  padded streams=318, rehashed malformed streams accepted=0
```

The checked V2 artifact totals are `405` candidates, `171` Pareto rows, `27` selection-table rows, `54` exact lossless rows, and `459` unified rows. The physical rANS-minus-ideal range recomputes to `0.002770675-0.007313707 bpw`. Selected correction attribution recomputes to `0.002148438-0.102539063 bpw` incremental rate and `3.616%-17.469%` relative selection-NMSE reduction, matching the rounded published values.

The canonical V2 audit artifact was regenerated on server 210 with `zstandard` available and now records `54/54` decoded lossless streams at [ENTROPY_TASK_PQ_RESULT_AUDIT.md:9](../results/entropy_constrained_task_pq_v2_20260730/ENTROPY_TASK_PQ_RESULT_AUDIT.md#L9). Before that canonical artifact was restored, an ad hoc local run without optional `zstandard` transparently reported `51` decoded streams plus three unavailable zstd streams. That environment-only limitation did not affect the independent server-210 full-SHA verification of all `54/54` streams.

## Claim Audit

- **Exact-centroid wording: PASS.** The protocol limits exactness to the assigned four-trit centroid step and explicitly calls the alternating result a restart-dependent local fixed point, not the global rate-distortion function at [docs/ENTROPY_CONSTRAINED_TASK_PQ.md:74](../docs/ENTROPY_CONSTRAINED_TASK_PQ.md#L74) and [docs/ENTROPY_CONSTRAINED_TASK_PQ.md:83](../docs/ENTROPY_CONSTRAINED_TASK_PQ.md#L83). The V2 report preserves the same limit at [ENTROPY_TASK_PQ_REPORT.md:81](../results/entropy_constrained_task_pq_v2_20260730/ENTROPY_TASK_PQ_REPORT.md#L81) and [ENTROPY_TASK_PQ_REPORT.md:89](../results/entropy_constrained_task_pq_v2_20260730/ENTROPY_TASK_PQ_REPORT.md#L89).
- **Sparse-correction wording: PASS.** The protocol explicitly says the measured prefix is feasible and not globally minimal at [docs/ENTROPY_CONSTRAINED_TASK_PQ.md:182](../docs/ENTROPY_CONSTRAINED_TASK_PQ.md#L182), and limits exact optima to the frozen tested set at [docs/ENTROPY_CONSTRAINED_TASK_PQ.md:198](../docs/ENTROPY_CONSTRAINED_TASK_PQ.md#L198).
- **Split discipline: PASS.** The candidate table contains no `final_test_*` columns, which the auditor rejects at [scripts/audit_entropy_task_pq_results.py:306](../scripts/audit_entropy_task_pq_results.py#L306). Selection is completed before final-test evaluation at [scripts/run_entropy_task_pq.py:713](../scripts/run_entropy_task_pq.py#L713). Eighteen eligible rate-selected rows carry post-selection final metrics; nine unmet NMSE-target placeholders remain unevaluated.
- **Result summaries: PASS.** `CURRENT_METHODS_AND_RESULTS.md` states 405/405 stream replay, 54 same-source `D=0` endpoints, 45 converged fits, and maximum 27 iterations at [CURRENT_METHODS_AND_RESULTS.md:394](../CURRENT_METHODS_AND_RESULTS.md#L394). Its rates, errors, and correction ranges at [CURRENT_METHODS_AND_RESULTS.md:404](../CURRENT_METHODS_AND_RESULTS.md#L404) and [CURRENT_METHODS_AND_RESULTS.md:425](../CURRENT_METHODS_AND_RESULTS.md#L425) match the CSV recomputation.
- **Evidence boundaries: PASS.** `CURRENT_METHODS_AND_RESULTS.md` labels the outcome `Weak Positive / Mixed`, notes that no tested lossy point reaches `1e-2`, and does not infer full-model quality at [CURRENT_METHODS_AND_RESULTS.md:415](../CURRENT_METHODS_AND_RESULTS.md#L415). `RANDOM_TERNARY_PQVQ_ANALYSIS.md` likewise limits the evidence to layer-output rate-distortion and disclaims new causal attribution at [RANDOM_TERNARY_PQVQ_ANALYSIS.md:260](../RANDOM_TERNARY_PQVQ_ANALYSIS.md#L260) and [RANDOM_TERNARY_PQVQ_ANALYSIS.md:268](../RANDOM_TERNARY_PQVQ_ANALYSIS.md#L268). The protocol separately states that complete-rate evidence is not PPA at [docs/ENTROPY_CONSTRAINED_TASK_PQ.md:249](../docs/ENTROPY_CONSTRAINED_TASK_PQ.md#L249).

## Residual Risks And Limitations

- Exhaustive centroid optimality is established for the published four-trit components. Larger supported dimensions use a coordinatewise-stationary fallback and must not inherit the 81-candidate exactness claim.
- The evidence covers frozen layer-0 Q/K/V `64x3200` crops. It does not establish full-model perplexity, downstream quality, decoder throughput, energy, area, timing, or post-layout PPA.
- The 45-fit rerun and 54-stream complete-SHA replay depend on the archived server-210 weights/signals and environment. Their hashes and outputs matched this workspace, but those external source artifacts should remain frozen for future reproducibility.
- Passing all current streams and adversarial tests is strong empirical evidence, not a formal proof of the decoder for every possible byte string.

## Recommended Next Step

Release/freeze the V2 artifacts together with their source, stream, and manifest hashes and this rereview. The next scientific gate should be a separately preregistered full-model PPL/downstream evaluation of a small set of selection-chosen operating points, followed by decoder runtime or hardware measurements as distinct experiments. Do not promote the present layer-crop NMSE or complete-rate result to a full-model or PPA claim.
