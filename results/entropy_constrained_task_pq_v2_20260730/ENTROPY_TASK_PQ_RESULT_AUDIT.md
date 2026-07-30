# Entropy Task-PQ Result Audit

## Audit Status

**PASS**

- Executable ETPQ streams replayed: `405/405`.
- Exact lossless baselines checked: `54` across `3` projections.
- Saved exact lossless streams verified: `54`; decoded in this environment: `54`; optional decoder unavailable: `0`.
- Converged ECVQ fits: `45/45`; maximum component iterations: `27`.
- Candidate physical bytes, bpw accounting, source/reconstruction digests, Pareto rows, selection rules, and final-test isolation all passed.
- This is a layer-crop rate-distortion audit. It is not full-model PPL, downstream accuracy, GPU throughput, or hardware PPA evidence.
- This targeted ETPQ grid uses real Q/K/V weights only. It inherits the earlier null-source motivation but does not independently re-estimate real-versus-null information attribution.

## Measured Boundary

| Projection | Best exact codec | Exact D=0 bpw | Minimum tested bpw | Best selection weighted NMSE | <=1e-2 met? |
|---|---|---:|---:|---:|---|
| k_proj | `per_row_enumerative` | 1.167188 | 0.043945 | 1.528912e-02 | no |
| q_proj | `per_row_enumerative` | 1.258086 | 0.049414 | 5.357963e-02 | no |
| v_proj | `per_row_enumerative` | 1.183008 | 0.232070 | 3.580435e-02 | no |

No projection reaches the preregistered `1e-2` weighted-output-NMSE threshold in the tested lossy grid. Exact direct entropy coding therefore remains the only validated near-zero-error endpoint.

## Lossless And Index Entropy

| Projection | Best global order-0 | Best generic byte | Best row cluster | Best exact | Row gain vs global | rANS minus ideal index range |
|---|---:|---:|---:|---:|---:|---:|
| k_proj | 1.493516 | 1.269531 | 1.185273 | 1.167188 | 0.326328 | 0.002771 to 0.007278 |
| q_proj | 1.520469 | 1.358906 | 1.275625 | 1.258086 | 0.262383 | 0.002842 to 0.007314 |
| v_proj | 1.398438 | 1.270312 | 1.201055 | 1.183008 | 0.215430 | 0.002852 to 0.007278 |

The large exact-rate change comes from the probability model, especially row-wise ternary-distribution heterogeneity, rather than from choosing arithmetic coding over rANS. For PQ indices, the executable rANS/model/state overhead above ideal index entropy is small on these crops, so index-distribution shaping is reflected in physical rate.

## Selected Rate Targets

| Projection | Budget | Candidate | bpw | Selection NMSE | Final-test NMSE | Corrections |
|---|---:|---|---:|---:|---:|---:|
| q_proj | 0.5 | `taskpq_k8_lr0p3_c128` | 0.465859 | 2.708983e-01 | 2.655380e-01 | 128 |
| q_proj | 0.6 | `taskpq_k32_lr1_c256` | 0.598320 | 1.736737e-01 | 1.656560e-01 | 256 |
| q_proj | 0.75 | `taskpq_k16_lr0p3_c256` | 0.666211 | 1.436651e-01 | 1.321191e-01 | 256 |
| q_proj | 1 | `taskpq_k32_lr0p3_c64` | 0.893594 | 7.812091e-02 | 8.052477e-02 | 64 |
| q_proj | 1.2 | `taskpq_k32_lr0p03_c256` | 1.135547 | 5.357963e-02 | 4.930134e-02 | 256 |
| q_proj | 1.4 | `taskpq_k32_lr0p03_c256` | 1.135547 | 5.357963e-02 | 4.930134e-02 | 256 |
| k_proj | 0.5 | `taskpq_k32_lr1_c1024` | 0.496914 | 2.096736e-01 | 2.239589e-01 | 1024 |
| k_proj | 0.6 | `taskpq_k8_lr0p1_c64` | 0.596797 | 1.461622e-01 | 1.438347e-01 | 64 |
| k_proj | 0.75 | `taskpq_k16_lr0p3_c2048` | 0.713047 | 9.751425e-02 | 1.061342e-01 | 2048 |
| k_proj | 1 | `taskpq_k32_lr0p3_c512` | 0.978281 | 2.609652e-02 | 2.752173e-02 | 512 |
| k_proj | 1.2 | `taskpq_k32_lr0p03_c512` | 1.120234 | 1.528912e-02 | 1.453784e-02 | 512 |
| k_proj | 1.4 | `taskpq_k32_lr0p03_c512` | 1.120234 | 1.528912e-02 | 1.453784e-02 | 512 |
| v_proj | 0.5 | `taskpq_k32_lr0p1_c32` | 0.499688 | 7.373816e-02 | 7.056800e-02 | 32 |
| v_proj | 0.6 | `taskpq_k32_lr0p1_c32` | 0.499688 | 7.373816e-02 | 7.056800e-02 | 32 |
| v_proj | 0.75 | `taskpq_k32_lr0p03_c64` | 0.723477 | 4.812909e-02 | 4.190436e-02 | 64 |
| v_proj | 1 | `taskpq_k32_lr0p03_c64` | 0.723477 | 4.812909e-02 | 4.190436e-02 | 64 |
| v_proj | 1.2 | `taskpq_k32_lr0_c64` | 1.049570 | 3.580435e-02 | 2.833446e-02 | 64 |
| v_proj | 1.4 | `taskpq_k32_lr0_c64` | 1.049570 | 3.580435e-02 | 2.833446e-02 | 64 |

## Sparse Correction Attribution

The table compares each selected candidate with its own `K/lambda` base stream before correction.

| Projection | Budget | Corrections | Incremental bpw | Relative selection-NMSE reduction |
|---|---:|---:|---:|---:|
| q_proj | 0.5 | 128 | 0.008984 | 5.52% |
| q_proj | 0.6 | 256 | 0.016523 | 5.99% |
| q_proj | 0.75 | 256 | 0.016680 | 7.09% |
| q_proj | 1 | 64 | 0.004805 | 3.62% |
| q_proj | 1.2 | 256 | 0.016641 | 6.40% |
| q_proj | 1.4 | 256 | 0.016641 | 6.40% |
| k_proj | 0.5 | 1024 | 0.056641 | 15.39% |
| k_proj | 0.6 | 64 | 0.004844 | 6.71% |
| k_proj | 0.75 | 2048 | 0.102539 | 17.47% |
| k_proj | 1 | 512 | 0.030898 | 9.93% |
| k_proj | 1.2 | 512 | 0.030937 | 12.90% |
| k_proj | 1.4 | 512 | 0.030937 | 12.90% |
| v_proj | 0.5 | 32 | 0.002148 | 6.42% |
| v_proj | 0.6 | 32 | 0.002148 | 6.42% |
| v_proj | 0.75 | 64 | 0.003984 | 10.94% |
| v_proj | 1 | 64 | 0.003984 | 10.94% |
| v_proj | 1.2 | 64 | 0.003945 | 14.71% |
| v_proj | 1.4 | 64 | 0.003945 | 14.71% |

Corrections are useful but not universally monotone on held-out activations because calibration benefits interact through activation covariance. Dense exact residual is not justified by these results; correction budget remains a selected rate-distortion parameter.

## Decision

- **Executable entropy coding: PASS.** Actual rANS index streams and all tested candidate containers decode and account exactly.
- **ECVQ fixed-point evidence: PASS.** Four-trit centroids use exhaustive ternary argmin and every published component stabilizes both assignments and codebooks.
- **Lossless entropy comparison: Positive.** Row-aware exact models materially beat global order-0 and generic byte baselines on the same source.
- **Entropy-constrained task-PQ: Weak Positive / Mixed.** It creates useful sub-lossless-rate layer-output trade-offs, especially for V at low rate and K near 1.1 bpw, but no tested lossy point reaches 1% weighted output NMSE.
- **Full-model applicability: Unresolved.** PPL/downstream tests and decoder throughput are required before deployment claims.
- **Information-source attribution: Not repeated in this stage.** Matched-marginal and shuffle controls remain evidence from the preceding attribution/lossless experiments, not from these 405 real-source ETPQ streams.
