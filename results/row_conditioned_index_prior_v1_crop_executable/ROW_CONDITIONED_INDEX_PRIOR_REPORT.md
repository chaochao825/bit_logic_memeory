# Row-Conditioned PQ/VQ Index Prior Experiment

## Decision

- Scope: `crop`
- Verdict: **EXPLORATORY_ONLY**
- Primary row classes: 16
- Complete physical gain: 0.073073 bpw
- Held-out index gain: 0.130617 bpw
- Permuted-label null q95: -0.025589 bpw
- Combined preregistered gate: PASS

## Fixed-Representation Contract

The ETPQ codebooks, indices, sparse corrections, reconstruction, distortion, and PPL are unchanged. Only the lossless probability model for the fixed indices is replaced.

Every row-class ID, conditional count model, byte padding, stream length, and rANS state is charged. The K=1 replacement is required to equal the original ETPQ index storage bit-for-bit in accounting.

## Results

| Projection | K | Physical gain (bpw) | Held-out gain (bpw) | Ideal I(Z;C) (bits/block) | Null q95 (bpw) |
|---|---:|---:|---:|---:|---:|
| k_proj | 2 | 0.108359 | 0.126903 | 1.841114 | nan |
| k_proj | 4 | 0.132383 | 0.170950 | 2.397497 | nan |
| k_proj | 8 | 0.122773 | 0.177152 | 2.561886 | nan |
| k_proj | 16 | 0.095391 | 0.171224 | 2.635938 | -0.020508 |
| k_proj | 32 | 0.046094 | 0.162168 | 2.748865 | nan |
| q_proj | 2 | 0.095000 | 0.101747 | 1.626111 | nan |
| q_proj | 4 | 0.113008 | 0.119852 | 2.084089 | nan |
| q_proj | 8 | 0.105938 | 0.127274 | 2.285161 | nan |
| q_proj | 16 | 0.083047 | 0.114596 | 2.440362 | -0.012129 |
| q_proj | 32 | 0.028242 | 0.094537 | 2.499787 | nan |
| v_proj | 2 | 0.059180 | 0.071369 | 1.055623 | nan |
| v_proj | 4 | 0.080742 | 0.103940 | 1.573946 | nan |
| v_proj | 8 | 0.070078 | 0.108832 | 1.717707 | nan |
| v_proj | 16 | 0.040781 | 0.106032 | 1.783161 | -0.028926 |
| v_proj | 32 | -0.008750 | 0.097210 | 1.897320 | nan |

## Interpretation

A positive ideal mutual information alone is not evidence of a deployable gain. Support requires a complete physical gain of at least 0.01 bpw, positive held-out cross-entropy gain, and a real-label gain above the class-size-preserving null q95 on full projections.

Crop results are exploratory even when all numerical gates pass. A supported full-layer result is evidence for this predictor, not a claim of model-wide novelty, PPL improvement, or hardware PPA improvement.

## Artifacts

- `row_conditioned_index_results.csv`: every real/global/null physical encoding and held-out score.
- `row_conditioned_index_summary.csv`: per-projection K sweep and null comparison.
- `aggregate_primary.json`: preregistered aggregate decision.
- `streams/`: executable global and real row-conditioned index streams.
- `artifact_manifest.json`: SHA-256 digests.
