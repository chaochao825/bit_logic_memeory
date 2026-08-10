# Row-Conditioned PQ/VQ Index Prior Experiment

## Decision

- Scope: `full`
- Verdict: **SUPPORTED**
- Primary row classes: 16
- Complete physical gain: 0.121805 bpw
- Held-out index gain: 0.126414 bpw
- Permuted-label null q95: -0.002771 bpw
- Combined locally pre-specified gate: PASS
- Aggregate permutation upper-tail p: 0.058824

## Fixed-Representation Contract

The ETPQ codebooks, indices, sparse corrections, reconstruction, distortion, and PPL are unchanged. Only the lossless probability model for the fixed indices is replaced.

Every row-class ID, conditional count model, byte padding, stream length, and rANS state is charged. The K=1 replacement is required to equal the original ETPQ index storage bit-for-bit in accounting.

## Results

| Projection | K | Physical gain (bpw) | Held-out gain (bpw) | Ideal I(Z;C) (bits/block) | Null q95 (bpw) |
|---|---:|---:|---:|---:|---:|
| k_proj | 2 | 0.103344 | 0.106337 | 1.661641 | nan |
| k_proj | 4 | 0.132351 | 0.136731 | 2.137397 | nan |
| k_proj | 8 | 0.138784 | 0.144700 | 2.256225 | nan |
| k_proj | 16 | 0.139347 | 0.146181 | 2.289162 | -0.002562 |
| k_proj | 32 | 0.137560 | 0.146503 | 2.301061 | nan |
| q_proj | 2 | 0.108985 | 0.111005 | 1.752008 | nan |
| q_proj | 4 | 0.132086 | 0.135073 | 2.133214 | nan |
| q_proj | 8 | 0.138081 | 0.142200 | 2.244509 | nan |
| q_proj | 16 | 0.138545 | 0.143842 | 2.276004 | -0.002590 |
| q_proj | 32 | 0.136796 | 0.143749 | 2.287756 | nan |
| v_proj | 2 | 0.066059 | 0.064434 | 1.065061 | nan |
| v_proj | 4 | 0.083227 | 0.082607 | 1.350843 | nan |
| v_proj | 8 | 0.087347 | 0.087657 | 1.432348 | nan |
| v_proj | 16 | 0.087522 | 0.089218 | 1.459336 | -0.002944 |
| v_proj | 32 | 0.085520 | 0.089312 | 1.467846 | nan |

## Interpretation

A positive ideal mutual information alone is not evidence of a deployable gain. Support requires a complete physical gain of at least 0.01 bpw, positive held-out cross-entropy gain, and a real-label gain above the class-size-preserving null q95 on full projections.

The protocol was locally pre-specified before these outputs, but was not frozen in a public registry or immutable commit. With 16 permutations, the smallest resolvable randomized p-value is 1/17 = 0.0588, so this gate is not a claim of p < 0.05 significance.

Crop results are exploratory even when all numerical gates pass. A supported full-layer result is evidence for this predictor, not a claim of model-wide novelty, PPL improvement, or hardware PPA improvement.

## Artifacts

- `row_conditioned_index_results.csv`: every real/global/null physical encoding and held-out score.
- `row_conditioned_index_summary.csv`: per-projection K sweep and null comparison.
- `aggregate_primary.json`: locally pre-specified aggregate decision.
- Null rows record the actual encoded byte length and SHA-256 even though the large per-seed null streams are not retained.
- `streams/*.rcpidx`: executable global and row-conditioned index streams.
- `streams/*.rcetpq`: complete executable ETPQ files with the original codebooks/corrections and replaced conditional indices; file size equals replacement accounting exactly.
- `artifact_manifest.json`: SHA-256 digests.
