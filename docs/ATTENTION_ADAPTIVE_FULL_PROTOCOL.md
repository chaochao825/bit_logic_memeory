# Attention-Adaptive Full-Matrix Context Protocol

## Status

This protocol was frozen on 2026-08-05 before inspecting any decision outputs from the new full-matrix run. It is locally pre-specified, not publicly preregistered.

## Question

The experiment asks whether a row-conditioned probability model is useful when it is restricted to the projections for which prior evidence is positive. It deliberately separates three claims:

1. **Coding effect:** fewer bits for the same fixed PQ codebooks, indices, and reconstruction.
2. **Structure attribution:** a larger gain on trained weights than on matched-marginal iid and per-row-shuffled controls.
3. **Runtime effect:** a measured load/decode advantage, not an inference-compute claim inferred from bit rate.

## Frozen Dispatch

The full matrices from layers 0, 10, 20, and 25 are evaluated. Layers 0 and 10 are development strata; layers 20 and 25 are confirmation strata.

| Projection | Probability model |
|---|---|
| `q_proj`, `k_proj`, `v_proj` | 16-class row-histogram prior |
| `o_proj`, `gate_proj`, `up_proj`, `down_proj` | global prior |

The row label is computed only from a row's counts of `-1`, `0`, and `+1`. It does not inspect PQ assignments, activations, outputs, or held-out targets. Every label, conditional frequency table, codebook, header, and framing byte is included in the complete CTXPQ file size.

## Frozen Representation

Every endpoint uses MSE product VQ with a 16-trit vector, four 4-trit components, and at most 32 codewords per component. The global and dispatched streams use the identical canonical codebooks and index array, so contextual recoding cannot change distortion or reconstruction.

Weights are loaded from the existing BitNet checkpoint on server 210 and ternarized as:

```text
clip(round(W / mean(abs(W))), -1, 1)
```

Synthetic or crop fallback is forbidden for the decision run.

## Controls

For each attention projection, matched-marginal iid and per-row-shuffled matrices are generated. Their PQ indices are reassigned against the codebooks fitted on the real matrix. A fresh row model is fitted and fully charged for each control.

- Matched-marginal iid preserves the exact global ternary histogram.
- Per-row shuffle also preserves every row histogram, but destroys within-row ordering.

These controls test attribution under a fixed transform. They do not claim to be independently optimized rate-distortion baselines.

## Gate

Conditional ECVQ opens only if all round trips pass, no fallback is used, and the confirmation stratum meets every threshold in `configs/attention_adaptive_full_v1.json`. In particular, the real `q/k/v` gain must exceed the 95th percentile of both controls by at least `0.03 bpw`.

Failure closes conditional ECVQ. A coding gain may still be reported, but it must be described as a projection-specific contextual entropy result rather than evidence of trained-weight structure.

## Runtime Interpretation

The benchmark records complete bytes, global and conditional decode latency, decoded-weight throughput, and the I/O bandwidth at which byte savings exactly offset extra decode time. Since entropy recoding leaves PQ lookup count and matrix arithmetic unchanged, it is not by itself an inference-compute acceleration mechanism.
