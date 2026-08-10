# Entropy-Constrained Task-PQ V2 Report

## 1. Executive Summary

- PQ indices are encoded by executable static rANS streams. Complete rate includes codebooks, transmitted index histograms, component lengths/states, sparse corrections, padding, headers, and three SHA-256 integrity/provenance fields.
- Task-PQ fitting uses calibration-only block covariance and Fisher row weights with an ECVQ assignment penalty. It is a block-diagonal task surrogate, not a full Hessian optimizer.
- The four-trit component centroid is an exhaustive `3^4` ternary argmin. Every published candidate comes from a fit whose assignment and codebook converged in every component; capped fits are rejected.
- Sparse corrections are ranked by calibration task-energy reduction per estimated support/value bit. Prefix operating points are selected using measured complete stream bits and selection-split task error.
- Final-test metrics are evaluated only for candidates selected on the selection split. No full-model PPL, downstream quality, GPU throughput, or PPA claim is made.
- This targeted grid uses real Q/K/V weights only. Earlier null-source results motivate it, but this stage does not independently repeat real-versus-null attribution.

## 2. Best Measured Operating Points

| Projection | Selection rule | Target | Candidate | Complete bpw | Selection weighted NMSE | Final-test weighted NMSE |
|---|---|---:|---|---:|---:|---:|
| q_proj | rate_target | 0.5 | `taskpq_k8_lr0p3_c128` | 0.465859 | 2.708983e-01 | 2.655380e-01 |
| q_proj | rate_target | 0.6 | `taskpq_k32_lr1_c256` | 0.598320 | 1.736737e-01 | 1.656560e-01 |
| q_proj | rate_target | 0.75 | `taskpq_k16_lr0p3_c256` | 0.666211 | 1.436651e-01 | 1.321191e-01 |
| q_proj | rate_target | 1 | `taskpq_k32_lr0p3_c64` | 0.893594 | 7.812091e-02 | 8.052477e-02 |
| q_proj | rate_target | 1.2 | `taskpq_k32_lr0p03_c256` | 1.135547 | 5.357963e-02 | 4.930134e-02 |
| q_proj | rate_target | 1.4 | `taskpq_k32_lr0p03_c256` | 1.135547 | 5.357963e-02 | 4.930134e-02 |
| q_proj | nmse_target | 0.01 | none | n/a | n/a | n/a |
| q_proj | nmse_target | 0.001 | none | n/a | n/a | n/a |
| q_proj | nmse_target | 0.0001 | none | n/a | n/a | n/a |
| k_proj | rate_target | 0.5 | `taskpq_k32_lr1_c1024` | 0.496914 | 2.096736e-01 | 2.239589e-01 |
| k_proj | rate_target | 0.6 | `taskpq_k8_lr0p1_c64` | 0.596797 | 1.461622e-01 | 1.438347e-01 |
| k_proj | rate_target | 0.75 | `taskpq_k16_lr0p3_c2048` | 0.713047 | 9.751425e-02 | 1.061342e-01 |
| k_proj | rate_target | 1 | `taskpq_k32_lr0p3_c512` | 0.978281 | 2.609652e-02 | 2.752173e-02 |
| k_proj | rate_target | 1.2 | `taskpq_k32_lr0p03_c512` | 1.120234 | 1.528912e-02 | 1.453784e-02 |
| k_proj | rate_target | 1.4 | `taskpq_k32_lr0p03_c512` | 1.120234 | 1.528912e-02 | 1.453784e-02 |
| k_proj | nmse_target | 0.01 | none | n/a | n/a | n/a |
| k_proj | nmse_target | 0.001 | none | n/a | n/a | n/a |
| k_proj | nmse_target | 0.0001 | none | n/a | n/a | n/a |
| v_proj | rate_target | 0.5 | `taskpq_k32_lr0p1_c32` | 0.499688 | 7.373816e-02 | 7.056800e-02 |
| v_proj | rate_target | 0.6 | `taskpq_k32_lr0p1_c32` | 0.499688 | 7.373816e-02 | 7.056800e-02 |
| v_proj | rate_target | 0.75 | `taskpq_k32_lr0p03_c64` | 0.723477 | 4.812909e-02 | 4.190436e-02 |
| v_proj | rate_target | 1 | `taskpq_k32_lr0p03_c64` | 0.723477 | 4.812909e-02 | 4.190436e-02 |
| v_proj | rate_target | 1.2 | `taskpq_k32_lr0_c64` | 1.049570 | 3.580435e-02 | 2.833446e-02 |
| v_proj | rate_target | 1.4 | `taskpq_k32_lr0_c64` | 1.049570 | 3.580435e-02 | 2.833446e-02 |
| v_proj | nmse_target | 0.01 | none | n/a | n/a | n/a |
| v_proj | nmse_target | 0.001 | none | n/a | n/a | n/a |
| v_proj | nmse_target | 0.0001 | none | n/a | n/a | n/a |

## 3. Projection Pareto Summary

| Projection | Candidate count | Pareto points | Minimum complete bpw | Best selection NMSE | Best lossless bpw |
|---|---:|---:|---:|---:|---:|
| k_proj | 135 | 79 | 0.043945 | 1.528912e-02 | 1.167188 |
| q_proj | 135 | 52 | 0.049414 | 5.357963e-02 | 1.258086 |
| v_proj | 135 | 40 | 0.232070 | 3.580435e-02 | 1.183008 |

## 4. Exact Lossless Entropy Baselines

All rows below are executable, bit-exact `D=0` streams for the same weight crop as the task-PQ candidates. Probability models, framing, integrity fields, and byte padding are included. A lower storage rate does not by itself imply a faster decoder.

| Class | Codec | Engine | q_proj bpw | k_proj bpw | v_proj bpw |
|---|---|---|---:|---:|---:|
| generic_byte_codec | `base3_bz2` | BWT+Huffman | 1.396484 | 1.329375 | 1.386562 |
| generic_byte_codec | `base3_lzma` | range coder | 1.358906 | 1.269531 | 1.270312 |
| raw_ternary_pack | `base3_raw` | packing | 1.603594 | 1.603594 | 1.603594 |
| generic_byte_codec | `base3_zlib` | DEFLATE | 1.384922 | 1.311641 | 1.332969 |
| generic_byte_codec | `base3_zstd` | Zstd | 1.370117 | 1.296836 | 1.327422 |
| global_order0 | `global_arithmetic` | arithmetic | 1.520664 | 1.493750 | 1.398633 |
| global_order0 | `global_huffman` | Huffman | 1.521523 | 1.494023 | 1.419414 |
| global_order0 | `global_rans` | byte rANS | 1.520469 | 1.493516 | 1.398438 |
| exact_row_model | `per_row_arithmetic` | arithmetic | 1.271289 | 1.180781 | 1.196758 |
| row_type_class | `per_row_enumerative` | enumerative | 1.258086 | 1.167188 | 1.183008 |
| exact_row_model | `per_row_rans` | byte rANS | 1.278633 | 1.187930 | 1.204141 |
| shared_row_model | `row_cluster_rans_k16` | byte rANS | 1.275625 | 1.185273 | 1.201055 |
| shared_row_model | `row_cluster_rans_k2` | byte rANS | 1.360000 | 1.257852 | 1.279141 |
| shared_row_model | `row_cluster_rans_k4` | byte rANS | 1.288281 | 1.198242 | 1.214258 |
| shared_row_model | `row_cluster_rans_k8` | byte rANS | 1.276680 | 1.186211 | 1.201758 |
| zero_sign_context | `zero_sign_arithmetic_o0` | arithmetic | 1.278945 | 1.188047 | 1.204453 |
| zero_sign_context | `zero_sign_arithmetic_o1` | arithmetic | 1.281367 | 1.190703 | 1.206992 |
| zero_sign_context | `zero_sign_arithmetic_o2` | arithmetic | 1.285430 | 1.194375 | 1.210898 |

The lowest complete `D=0` rate is the exact-storage anchor used by the lossy comparison. Other rows remain relevant for decode parallelism, random access, and table complexity. Those deployment properties require separate measurements.

## 5. Theoretical Interpretation

For a fixed entropy multiplier, ECVQ alternates the necessary local-optimum conditions:

```text
assignment: i* = argmin_i D_task(x, c_i) + lambda[-log2 p(i)]
centroid:   c_i = exact argmin over all 3^4 assigned ternary vectors
model:      p(i) = smoothed empirical index occupancy
```

For the published four-trit subspaces, exhaustive centroids and joint assignment/codebook stopping satisfy the implemented alternating fixed-point conditions. This is still only a restart-dependent local ECVQ fixed point, not the global rate-distortion function. Product factorization omits cross-subspace covariance, finite codebooks restrict reconstruction geometry, and complete rANS rate adds model/state/framing overhead above index entropy.

For sparse correction, sorting benefit per bit is exact only when correction benefits and item costs are additive. Full activation covariance creates interactions between corrections in the same output row, while Rice support coding makes set cost nonseparable. The reported prefix frontier is therefore a measured feasible upper bound on cost, not a proof of globally minimal sparse correction.

## 6. Applicability Boundary

The method is most suitable when index occupancy is nonuniform, codebooks amortize over many blocks, task distortion is anisotropic, and a small correction set captures a large fraction of task error. It loses leverage when indices are nearly uniform, the layer is too small to amortize codebooks/models, task covariance is close to isotropic, or useful corrections are dense.

Exact reconstruction remains governed by the direct row-enumerative/rANS baseline. Entropy-coded approximate PQ is promising only when held-out task quality at a complete rate is preferable to that exact-storage point.

## 7. Files

- `candidate_results.csv`: all calibration/selection candidates and complete stream accounting.
- `pareto_results.csv`: nondominated selection-split rate-distortion points.
- `selected_results.csv`: preregistered rate/NMSE selections with final-test metrics.
- `lossless_baselines.csv`: all same-source exact entropy codecs with complete-rate overhead decomposition.
- `unified_rate_distortion.csv`: exact `D=0` endpoints and lossy task-PQ candidates in one schema.
- `protocol.json`: frozen parameters, split policy, and provenance.
- `streams/`: executable candidate streams used to obtain actual rates.
