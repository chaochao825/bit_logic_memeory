# Row-Conditioned PQ/VQ Index Prior Independent Review

## Verdict

**PASS with bounded claims.**

One review subagent independently audited the implementation, full q/k/v
artifacts, accounting, source identity, controls, tests, and novelty wording.
No major issue was found before or after the review fixes.

The evidence supports this claim:

> A ternary row-histogram class is predictive of the fixed task-PQ index
> distribution for the tested BitNet layer-0 q/k/v projections, and replacing
> the global index prior with this conditional prior reduces the complete
> executable ETPQ stream by 0.1218046875 bpw without changing the represented
> codebooks, indices, corrections, or reconstructed weights.

It does not support foundational novelty for conditional VQ/PQ entropy coding,
model-wide generalization, a `p < 0.05` claim, or hardware PPA improvement.

## Major Issues

None.

The review found no target leakage, representation substitution, omitted major
rate term, aggregate arithmetic error, or non-executable primary bitstream.

## Passed Checks

1. **No target leakage:** row classes use only per-row counts of `-1`, `0`, and
   `+1`; no activation, output, PQ index, or target rate enters class fitting
   ([codec](../scripts/row_conditioned_index_prior.py#L118)).
2. **Frozen representation:** `RCETPQ01` copies the active-K, codebook, and
   correction sections and replaces only the index section
   ([encoder](../scripts/row_conditioned_index_prior.py#L681)).
3. **Exact reconstruction:** the q/k/v K=16 files decode to the original fixed
   codebooks, every index, and the same ternary reconstruction
   ([decoder](../scripts/row_conditioned_index_prior.py#L803)).
4. **K=1 control:** global replacement accounting equals the original ETPQ
   index storage and reports zero gain.
5. **Complete rate accounting:** class header, class IDs, padding, count models,
   framing, rANS state/payload, codebooks, corrections, and ETPQ metadata are
   charged. File size equals the reported integrated total.
6. **Held-out protocol:** 1,600 fit and 1,600 held-out rows are disjoint; class
   and occupancy models are frozen before held-out scoring.
7. **Null control:** 16 deterministic label permutations preserve exact class
   sizes and use the same coder/accounting. All 48 null rows retain standalone
   stream byte counts and SHA-256 values.
8. **Aggregate arithmetic:** 3,741,840 saved bits over 30,720,000 weights equals
   `0.1218046875 bpw`
   ([aggregate](../results/row_conditioned_index_prior_v1_full_validated/aggregate_primary.json)).
9. **Source identity:** original ETPQ SHA-256 values match the archived protocol
   and are carried into every result row; regenerated q/k/v source matrices
   match the expected ETPQ source digests.
10. **Artifact integrity:** all 40 final artifact sizes and SHA-256 values match
    `artifact_manifest.json`.

## Review Fixes

- Replaced `preregistered` with `locally pre-specified` and marked the protocol
  as not publicly preregistered
  ([protocol](../configs/row_conditioned_index_prior_v1.json#L3)).
- Added aggregate empirical upper-tail p and minimum resolvable p. With 16
  permutations both are `1/17 = 0.0588235`, so the report explicitly excludes
  a `p < 0.05` claim
  ([report](../docs/ROW_CONDITIONED_INDEX_PRIOR_VALIDATION.md#L88)).
- Added standalone index byte accounting and SHA-256 for every global, real,
  and null result, plus original and integrated ETPQ SHA-256 fields.
- Added rehashed malformed-geometry tests for standalone and integrated streams.
- Added tests rejecting an incorrect HTTP `Content-Range` and a changing remote
  object size.
- Re-ran all three full projections and rebuilt the final merged result and
  manifest with the reviewed code.

## Remaining Minor Limitations

1. `RCETPQ01` does not embed the original ETPQ/index digest in its own header.
   The current identity chain is complete only when the stream is distributed
   with its CSV/input/artifact manifests. A v2 format should embed that digest.
2. Sixteen permutations cannot resolve an empirical p-value below `1/17`.
   A formal study should use at least 999 permutations and report randomized
   confidence intervals.
3. The evidence covers one model, one layer, and q/k/v projections. It does not
   establish transfer to FFN, `o_proj`, other layers, or other BitNet models.
4. Stronger context baselines remain untested, including position buckets,
   component-autoregressive priors, local-group context, decision trees, and
   learned hyperpriors.

## Verification

```text
Focused row-prior/ETPQ/range tests: 17 PASS
Repository test discovery:          236 PASS, 1 environment skip
git diff --check:                   PASS
Final artifact manifest:            40/40 PASS
q/k/v K=16 RCETPQ exact decode:      PASS
Independent review after fixes:     PASS
```

## Novelty Assessment

```text
Foundational novelty:          Low
Method/application novelty:    Medium, plausible
Established publishable claim: Not yet
```

Conditional entropy coding of VQ/PQ indices is established prior art. The
plausible contribution is the BitNet-specific ternary row-histogram context,
its measured full-stream effect on fixed task-aware PQ indices, and the
executable/accounted evaluation with held-out and class-size-preserving null
controls.

## Recommended Next Step

First run the same fixed-index protocol over attention and FFN projections in
multiple layers, with at least 999 null permutations and stronger conditional
prior baselines. If the row-histogram signal survives, jointly optimize PQ
assignment under the conditional rate term; that conditional ECVQ formulation
has substantially higher algorithmic novelty than the fixed-index recoding
validated here.
