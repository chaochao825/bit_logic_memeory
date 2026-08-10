# Ternary VQ/PQ Information-Source Attribution Report

## Executive Summary

**Overall attribution: Mixed, with strong generic rate-distortion evidence and no robust trained-coordinate effect.**

- Functional/data integrity: **PASS**. All source invariants and executable approximate/exact stream round-trips passed.
- Generic lossy PQ gain: **Positive**. PQ improves over a nearly rate-matched scalar representation on both real and matched-iid sources.
- Additional trained-weight short-vector structure: **Not established**. Real-null effects change sign across projections and stricter controls.
- Real-specific task-aware gain: **Exploratory at low rate, not established**. K/V are directionally positive against all three 4-seed null controls at the lowest feasible operating point, while Q and the higher-rate point are inconsistent.
- Exact VQ/PQ residual compression: **Negative**. `0/1365` exact streams beat direct lossless.
- Expansion decision: **Targeted replication is justified; a broad sweep is not**. Replicate only the low-rate K/V task-aware contrast with at least the preregistered seed count; 4 seeds cannot support a significance claim.

## Rate-Matched Scalar vs PQ

The useful comparison is the `1.25`-bpw budget, where scalar and PQ actual streams differ by at most 0.0025 bpw across real and matched-iid sources. Lower-rate grid points underfill the budget differently and are not used for cross-method claims.

| Projection | Scalar / PQ bpw | Real scalar MSE | Real PQ MSE | Real reduction | iid scalar MSE | iid PQ MSE | iid reduction | Real PQ vs iid PQ |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| q_proj | 1.003 / 1.006 | 0.2587 | 0.1880 | 27.3% | 0.2587 | 0.2261 | 12.6% | +16.9% |
| k_proj | 1.003 / 1.006 | 0.2448 | 0.1838 | 24.9% | 0.2448 | 0.2102 | 14.1% | +12.5% |
| v_proj | 1.003 / 1.006 | 0.2072 | 0.1821 | 12.1% | 0.2072 | 0.1781 | 14.0% | -2.2% |

The iid reduction is the decisive control: PQ does not need repeated trained vectors to outperform a scalar code. It obtains a shaping gain by jointly mapping four-trit subspaces and composing four subcodebooks. The extra real-over-iid gain is positive for q/k but negative for v, so it is not a universal property of these BitNet projections.

## What Each Null Says

| Projection | matched-iid | per-row shuffle | zero-mask/sign shuffle |
|---|---:|---:|---:|
| q_proj | +16.9% | +2.9% | +2.6% |
| k_proj | +12.5% | +0.6% | -0.0% |
| v_proj | -2.2% | -8.4% | -8.4% |

Positive means lower PQ weight MSE on the real source. The large q/k matched-iid gap mostly disappears when row histograms or the exact zero mask are preserved; v reverses direction. This pattern points to projection-specific marginal/row heterogeneity, not stable local vector grammar.

The horizontal mutual information of real and per-row-shuffled sources is also nearly identical. That statistic is dominated by mixing different row marginals, so it must not be interpreted as direct evidence of adjacency. The real-versus-per-row permutation distribution is the relevant locality control.

## Task-Aware PQ

Task-aware PQ uses calibration-only Fisher row weights and block-diagonal activation covariance. Requested budgets that selected the same candidates are collapsed below; both distinct operating points must be shown to avoid rate-selective reporting.

### Target 0.75 bpw (actual PQ/task-PQ rate 0.5044 bpw)

| Projection | Real task-aware gain | DID vs iid | DID vs row shuffle | DID vs zero-mask/sign |
|---|---:|---:|---:|---:|
| q_proj | +0.0434 | +0.0182 | -0.0259 | +0.0145 |
| k_proj | +0.1923 | +0.1731 | +0.2012 | +0.2066 |
| v_proj | +0.2649 | +0.2465 | +0.1093 | +0.2085 |

Maximum absolute screening z-score: `16.55`. Positive DID against all controls: `k_proj, v_proj`.

### Target 1.25 bpw (actual PQ/task-PQ rate 1.0059 bpw)

| Projection | Real task-aware gain | DID vs iid | DID vs row shuffle | DID vs zero-mask/sign |
|---|---:|---:|---:|---:|
| q_proj | +0.0123 | -0.0581 | -0.0158 | +0.0097 |
| k_proj | +0.0247 | +0.0167 | +0.0041 | +0.0352 |
| v_proj | +0.0739 | +0.0160 | -0.0243 | -0.0219 |

Maximum absolute screening z-score: `1.53`. Positive DID against all controls: `k_proj`.

At the low-rate point, k_proj, v_proj remain positive against every control and the largest exploratory z-score is 16.55. At the high-rate point, the corresponding set is k_proj and the maximum is 1.53. With 4 null seeds the minimum empirical p-value remains 0.2, so the low-rate pattern is a targeted replication signal, not evidence of significance or a completed functional attribution.

## Lossless and Exact Residual

| Projection | Real direct | matched-iid direct | per-row shuffle direct | Marginal entropy |
|---|---:|---:|---:|---:|
| q_proj | 1.384 | 1.532 | 1.384 | 1.517 |
| k_proj | 1.311 | 1.505 | 1.313 | 1.490 |
| v_proj | 1.332 | 1.422 | 1.333 | 1.395 |

Per-row shuffle retains almost all direct lossless compressibility, while global matched-iid permutation removes it. The lossless signal is therefore largely row-level distribution heterogeneity. Adding an exact VQ/PQ residual never beats direct lossless in this pilot; the best exact candidates are identity-like scalar streams with only container overhead above direct.

## Theory and Front-Line Methods

A random source can be lossy-compressed without hidden repetitions. For a uniform ternary memoryless source under Hamming distortion, `R(D) = log2(3) - H2(D) - D`; allowing nonzero distortion merges many source sequences into one reconstruction region. This is Shannon rate-distortion, not discovery of repeated weights ([Shannon, 1959](https://ieeexplore.ieee.org/document/5311476)).

PQ factorizes an implicit large codebook into a Cartesian product of small subcodebooks ([Jegou et al., 2011](https://doi.org/10.1109/TPAMI.2010.57)). Modern LLM methods then add a task metric or better high-dimensional geometry: GPTVQ uses layer-output Hessian information, AQLM uses additive multi-codebooks and calibration objectives, QuIP# deliberately makes weights incoherent before lattice VQ, and QTIP replaces an exponential explicit codebook with a trellis ([GPTVQ](https://arxiv.org/abs/2402.15319), [AQLM](https://arxiv.org/abs/2401.06118), [QuIP#](https://arxiv.org/abs/2402.04396), [QTIP](https://arxiv.org/abs/2406.11235)).

The next high-value methods are therefore entropy-constrained multi-codebook quantization, task-aware/lattice or trellis quantization, and sparse correction only for calibrated sensitive errors. The present evidence justifies a narrow low-rate K/V task-aware replication, not a larger blind PQ sweep.

## Differential Logic and Hardwiring

The previous differential logic idea is not theoretically impossible, but its roles must be separated:

- Direct hardwiring remains exact and valid: fixed trits become add/subtract/skip topology. It changes the implementation of a fixed model; it does not imply storage compression or PPA improvement.
- Exact COPY/NEG/CSE needs algebraic coincidences. For two independent length-`L` segments with iid coordinates from the same ternary marginal, copy probability is `(p_-^2 + p_0^2 + p_+^2)^L`, and negate probability is `(p_0^2 + 2 p_- p_+)^L`. With position-dependent marginals these become products of per-coordinate collision terms. The iid probabilities decay exponentially with `L` unless the source is highly degenerate.
- The inconsistent strict-null PQ effects and prior exact-reuse audits make a global exact differential codec low-potential. Short tiles, row-specific special cases, and adaptive hybrid selection remain possible.
- VQ/PQ and hardwired compilation are orthogonal: a selected codebook representation can itself be compiled into fixed lookup/partial-sum logic, but its lossy model-quality and hardware trade-offs require separate validation.

## Audit and Limitations

- Source invariant failures: `0`.
- Candidate-table final-test columns: `0`.
- Exact streams beating direct: `0/1365`.
- Input provenance validation: `PASS` with `3` bound projection records.
- Scope: layer 0 q/k/v, deterministic 64-row crops, 4 null seeds, 1 restart, 4 fitting iterations.
- 4 seeds imply a minimum empirical one-sided p-value of 0.2; z-scores are screening effect sizes, not significance tests.
- Product codebooks use ternary centroids and width-4 subspaces; conclusions do not automatically transfer to continuous centroids, additive codebooks, lattices, or trellises.
- Task covariance is block diagonal and evaluation is layer-output reconstruction, not full-model perplexity/downstream accuracy.
- The d=8/d=16 plug-in block entropies are sample-limited and may saturate at `log2(number of blocks)/d`; they are diagnostics, not entropy estimates.

## Artifacts

- `protocol.json`: executed controls, rates, splits, resource limits, and gate eligibility.
- `source_audit.csv`: source invariants and dependence diagnostics.
- `candidate_results.csv`: calibration/selection-only candidate metrics.
- `matched_rate_results.csv`: two selection tracks and post-selection final test.
- `exact_residual_results.csv`: complete exact streams versus direct lossless.
- `rate_distortion_bounds.csv`: empirical-marginal BA curve and uniform ternary closed form.
- `figures/`: source-bound plots in SVG, PDF, and PNG.
- Independent review: `../../reviews/vq_information_attribution_review.md`.
