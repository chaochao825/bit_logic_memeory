# Entropy-Constrained Task-PQ Independent Review

- Review date: 2026-07-30
- Repository: `E:\Codex_work\ssh_experiment\bit_logic_memeory_github`
- Branch: `exp/vq_information_attribution`
- Scope: complete current working tree, including uncommitted and untracked release files. Implementation was reviewed read-only.

## Verdict

**FAIL**

| Area | Verdict | Reason |
|---|---|---|
| Executable codec and round-trip | PASS | All 405 ETPQ streams decoded; their canonical models, rANS payloads, three digests, and physical component accounting independently balanced. |
| Sparse correction | PASS | Benefit signs/formula, prefix recomputation, actual incremental stream bits, and Rice support/value charging are correct and appropriately described as heuristic rather than globally optimal. |
| Split discipline | PASS | Fitting/ranking use calibration only, selection uses selection metrics, and final-test metrics appear only after selection. |
| Exact lossless endpoints | PASS | 18 codecs per Q/K/V, 54 total, decode exactly from the same full source hashes and are correctly represented as `D=0`. |
| ECVQ scientific characterization | FAIL | The implementation does not perform the documented exact ternary centroid argmin, and 8 of 13 unique selected fits have at least one component that hit the iteration cap without convergence. |
| Release readiness | FAIL | Measured streams/rates remain usable, but the local-optimum/convergence claim and missing convergence evidence must be corrected before release. |

## Major Issues

1. **[HIGH] The documented ECVQ centroid/local-optimum claim is false for the implemented and selected fits.**

   The full-covariance centroid update is a fixed two-pass coordinate heuristic (`coordinate_passes=2`) rather than the documented argmin over all ternary vectors: [scripts/vq_core.py:433](../scripts/vq_core.py#L433), [scripts/vq_core.py:440](../scripts/vq_core.py#L440), and [scripts/vq_core.py:457](../scripts/vq_core.py#L457). The positive-lambda stopping predicate itself correctly requires both unchanged assignments and an unchanged codebook at [scripts/vq_core.py:656](../scripts/vq_core.py#L656), but capped fits may return with `converged=False` at [scripts/vq_core.py:668](../scripts/vq_core.py#L668).

   In contrast, the method document states an exact ternary centroid argmin and says the alternating updates implement the necessary conditions at [docs/ENTROPY_CONSTRAINED_TASK_PQ.md:60](../docs/ENTROPY_CONSTRAINED_TASK_PQ.md#L60) and [docs/ENTROPY_CONSTRAINED_TASK_PQ.md:66](../docs/ENTROPY_CONSTRAINED_TASK_PQ.md#L66). The generated report source says the same and then claims that the implementation reaches a discrete local optimum at [scripts/run_entropy_task_pq.py:837](../scripts/run_entropy_task_pq.py#L837) and [scripts/run_entropy_task_pq.py:845](../scripts/run_entropy_task_pq.py#L845); the published artifact repeats it at [results/entropy_constrained_task_pq_v1_20260730/ENTROPY_TASK_PQ_REPORT.md:80](../results/entropy_constrained_task_pq_v1_20260730/ENTROPY_TASK_PQ_REPORT.md#L80).

   Reproducible counterexample: a deterministic four-coordinate exhaustive check found the two-pass updater returned `[1,0,0,0]` with objective `9.9778312341`, while `[0,0,0,0]` has objective `0`; the returned vector was not even coordinatewise stationary after the second pass.

   More importantly, replaying the 13 unique selected candidates with their archived seeds reproduced all 13 recorded `fit_distortion` values exactly, but only 5/13 had all four components converged. The other 8/13 had at least one `converged=False` component. Examples include Q `taskpq_k32_lr1_c256` (0/4 converged), Q `taskpq_k16_lr0p3_c256` (1/4), K `taskpq_k16_lr0p3_c2048` (3/4), and V `taskpq_k32_lr0p03_c64` (2/4). Representative artifact rows are [candidate_results.csv:133](../results/entropy_constrained_task_pq_v1_20260730/candidate_results.csv#L133), [candidate_results.csv:217](../results/entropy_constrained_task_pq_v1_20260730/candidate_results.csv#L217), and [candidate_results.csv:374](../results/entropy_constrained_task_pq_v1_20260730/candidate_results.csv#L374). `candidate_results.csv` does not record component convergence or iteration counts.

   This does **not** invalidate the executable bytes, measured rates, reconstructions, or held-out metrics. It invalidates the claim that these fits satisfy the stated ECVQ centroid condition or have reached a discrete local optimum.

## Minor Issues

1. **[MEDIUM] The result auditor overstates its independent accounting coverage.**

   It decodes each stream and checks total bytes/bpw and the external stream SHA at [scripts/audit_entropy_task_pq_results.py:309](../scripts/audit_entropy_task_pq_results.py#L309), but it does not independently parse and compare the CSV's `header_bits`, active-K, codebook, weak-composition model, framing, rANS, correction, and padding columns before setting `all_accounting_verified=True` at [scripts/audit_entropy_task_pq_results.py:468](../scripts/audit_entropy_task_pq_results.py#L468). My independent field-by-field parser found zero discrepancies across all 405 streams, so this is an audit-coverage defect rather than a bad-result finding.

2. **[LOW] The release join to the lossless table enforces only a 64-bit SHA-256 prefix.**

   The runner requests and compares `source_sha256_16` at [scripts/run_entropy_task_pq.py:149](../scripts/run_entropy_task_pq.py#L149) and [scripts/run_entropy_task_pq.py:185](../scripts/run_entropy_task_pq.py#L185); the result auditor repeats the prefix comparison at [scripts/audit_entropy_task_pq_results.py:335](../scripts/audit_entropy_task_pq_results.py#L335). The upstream V3 table carries the full source SHA-256. Independent joining showed all 54 full hashes match, but release validation should use the available full digest.

3. **[LOW] Sparse correction padding is not fail-closed after a digest is recomputed.**

   `BitReader` limits reads to the logical bit length but does not reject nonzero unused physical bits at [scripts/synthesis_calibrated_hybrid.py:94](../scripts/synthesis_calibrated_hybrid.py#L94). The ETPQ decoder passes the byte-rounded correction payload through this path at [scripts/entropy_task_pq.py:459](../scripts/entropy_task_pq.py#L459). All 405 canonical streams had zero unused correction padding and ordinary mutations fail the stream digest, so current results are unaffected. A rehashed noncanonical padding mutation can nevertheless decode to the same reconstruction; add the same fail-closed padding rule already used by the lossless fixed-width codecs.

## Audit Checklist

1. **ECVQ assignment, weighting, prior, convergence: FAIL.** Assignment cost correctly normalizes sample weights relative to physical unweighted index rate at [scripts/vq_core.py:226](../scripts/vq_core.py#L226); centroid updates use the sample weights; the prior uses unweighted occupancy at [scripts/vq_core.py:503](../scripts/vq_core.py#L503); and an independent lambda-zero compatibility check was bit-identical. The exact-centroid/local-optimum and selected-fit convergence claims fail as described above.
2. **Canonical codebooks, histogram model, static rANS, SHA fields, physical rate: PASS.** All 405 streams re-encoded their rANS indices identically; weak-composition rank/unrank matched; canonical ordering failures and duplicate active codebooks were both zero; source, reconstruction, and stream digests matched.
3. **Sparse correction mathematics and claims: PASS.** The singleton benefit at [scripts/entropy_task_pq.py:545](../scripts/entropy_task_pq.py#L545) equals old weighted output SSE minus corrected SSE. Prefix metrics update the true interacting error at [scripts/entropy_task_pq.py:622](../scripts/entropy_task_pq.py#L622). Actual stream delta and `log2 C(N,m)+2m` reference are correctly separated at [scripts/run_entropy_task_pq.py:581](../scripts/run_entropy_task_pq.py#L581). The nonseparable/non-global caveat is explicit at [docs/ENTROPY_CONSTRAINED_TASK_PQ.md:172](../docs/ENTROPY_CONSTRAINED_TASK_PQ.md#L172).
4. **Calibration/selection/final-test isolation: PASS.** Code flow is calibration fit/rank at [scripts/run_entropy_task_pq.py:458](../scripts/run_entropy_task_pq.py#L458) and [scripts/run_entropy_task_pq.py:526](../scripts/run_entropy_task_pq.py#L526), selection-only choice at [scripts/run_entropy_task_pq.py:663](../scripts/run_entropy_task_pq.py#L663), then selected-only final evaluation at [scripts/run_entropy_task_pq.py:670](../scripts/run_entropy_task_pq.py#L670). Candidate CSV has no `final_test_*` fields. Remote replay of 13 unique selected points recomputed 352 calibration/selection/final fields with zero differences.
5. **Lossless codec comparison: PASS.** Each projection has the same 64x3200 source and 18 exact codecs. Remote decoding independently passed 54/54 with one full source SHA per projection. Unified rows correctly place those streams at exact `D=0`; task-PQ rows remain explicitly lossy.
6. **Result audit replay: FAIL (coverage only).** Stream replay, Pareto, selection, total bytes, and bpw are recomputed. Component accounting and full-digest lossless joins are not, despite the summary flags. Independent review supplied both checks and found no artifact discrepancy.
7. **Result artifacts and reported numbers: PASS.** Counts are 405 candidate streams, 171 Pareto rows, 27 selection rows, 18 selected rows representing 13 unique candidates, 54 lossless rows, and 459 unified rows. The reported Q/K/V operating points, rANS-over-ideal range, sparse deltas, and failure to reach `1e-2` match the CSVs.
8. **Claim boundaries: FAIL only for ECVQ local optimality.** PPL, downstream quality, GPU throughput, and PPA are explicitly excluded at [scripts/run_entropy_task_pq.py:745](../scripts/run_entropy_task_pq.py#L745). The current report also correctly states that this stage did not repeat null attribution at [ENTROPY_TASK_PQ_REPORT.md:9](../results/entropy_constrained_task_pq_v1_20260730/ENTROPY_TASK_PQ_REPORT.md#L9); `CURRENT_METHODS_AND_RESULTS.md` and `RANDOM_TERNARY_PQVQ_ANALYSIS.md` preserve that boundary. No causal trained-structure, exact-compression, full-model, or hardware claim was found.
9. **Tests: PASS with the minor gaps above.** Focused tests passed 18/18. Full suite passed 223 tests with one unrelated `networkx`-missing skip.

## Verification Commands And Results

```text
git status --short --branch
  exp/vq_information_attribution; reviewed dirty working tree without reverting user files

python -B -m pytest -q -p no:cacheprovider \
  tests/test_vq_core.py tests/test_entropy_task_pq.py tests/test_run_entropy_task_pq.py
  18 passed in 0.30s

python -B -m pytest -q -p no:cacheprovider -rs
  223 passed, 1 skipped in 6.17s
  skip: tests/test_signed_cse.py, optional networkx absent

Independent in-memory ETPQ parser/replay
  candidates=405, decoded=405, accounting errors=0
  Pareto=171, selection=27, unified=459
  canonical-order failures=0, duplicate active codebooks=0
  source hash sets per projection=1

Server-210 exact-lossless replay using /home/wangmeiqi/zhuoziying/env/bitnet
  rows=54, decoded=54, errors=0
  codecs per projection=18, full source hashes per projection=1

Server-210 selected metric replay against original weights/task signals
  unique selected candidates=13, metric field checks=352, errors=0

Server-210 selected fit replay using archived seeds
  exact fit_distortion matches=13/13
  all four components converged=5/13
  at least one component nonconverged=8/13

Independent lambda=0 compatibility probe
  assignments/errors/codebooks/indices/history all identical
```

The existing `audit_summary.json` reports `405/405`, `54/54`, Pareto and selection PASS. I did not invoke the writer-style audit entry point in place because it regenerates non-review result files, which would violate this review's read-only constraint; the independent replay above covers its checks without modifying implementation/results.

## Claim Audit

| Claim | Verdict |
|---|---|
| 405 executable ETPQ streams decode and physically account | Supported |
| 54 exact lossless rows are same-source `D=0` endpoints | Supported, including full SHA independently |
| Calibration fits/ranks, selection chooses, final test evaluates only selected points | Supported |
| Sparse correction is a measured feasible prefix, not globally optimal | Supported |
| No tested lossy point reaches weighted output NMSE `1e-2` | Supported |
| No repeated null attribution in this stage | Correctly disclosed |
| No PPL, downstream, GPU-throughput, causal-attribution, or PPA conclusion | Correctly bounded |
| Implemented ECVQ centroids are exact ternary argmins / selected fits reached a discrete local optimum | **Not supported** |

## Recommended Next Step

Before release, make the centroid contract and evidence consistent. For the current four-trit PQ subspace, exhaustively evaluating all `3^4=81` ternary centroids is practical and would implement the documented assigned-cluster argmin. Alternatively, retain coordinate descent but iterate to a declared coordinatewise stopping condition and label it explicitly as a heuristic. In either case, record per-component `iterations` and `converged` in candidate artifacts, make the result audit reject or visibly classify capped fits, rerun the frozen grid, and regenerate the claims. Also strengthen the audit to recompute every stream component and join lossless sources by full SHA-256.
