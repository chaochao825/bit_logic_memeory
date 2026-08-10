# Source-Function Allocation Transfer Protocol

Status: frozen exploratory decision support, protocol version 3. This protocol
does not accept or replace the protected project mainline.

## Question

Can a source-function decomposition predict useful bit allocations on unseen
BitNet layers and an unseen BitNet model without consulting heldout quality?

The proposed scientific object is not another PQ variant. It is the separable
approximation

```text
D_sf(E) = sum_s sum_i g_i^2 * (E_i x_s)^2
        = tr(G E X^T X E^T),
```

where `E = W - W_hat`, `G = diag(g_i^2)` is a calibration-only LM-loss
Fisher diagonal over output rows, and `X` contains calibration-only projection
inputs. This retains input covariance but omits cross-output and cross-layer
interactions. That approximation can fail, and such failure is a valid
negative result.

## Data Split

- Source model: `bitnet_b1_58-3B`, layers `0, 10, 20, 25`.
- Unseen model: `bitnet_b1_58-large`, layers `0, 8, 16, 23`.
- Projections: Q, K, V, O, up, and down.
- Each endpoint uses the leading 128 rows of a source-hashed, seed-selected
  256-row artifact.
- Calibration, allocation selection, and final test use disjoint C4 sequences:
  `256 / 128 / 128` activation samples.
- Within-model transfer uses leave-one-layer-out reporting. Cross-model
  transfer freezes training-derived option-average curves on 3B. Allocation on
  the unseen large model may use its source weights, complete candidate rates,
  and calibration-only Source-Function costs, as declared by the selection
  rule; it may not use large-model selection or heldout quality. This is
  calibration-enabled transfer, not zero-shot 3B-only allocation.

## Common Candidate Set

All adaptive methods see the same candidates:

- executable entropy-coded ternary Product-VQ with vector dimension 16;
- four 4-trit product components;
- `K = 4, 8, 16, 32, 64`;
- entropy multipliers `0, 0.1, 0.3`;
- no sparse correction or exact VQ residual;
- the best same-source exact lossless stream as a fallback.

Complete entropy-PQ rate includes codebooks, transmitted occupancy models,
rANS indices, framing, headers, and integrity fields. The uniform-PQ baseline
uses its declared fixed-index accounting and is therefore marked as an
analytical, non-executable rate baseline unless separately materialized.

The first engineering run used 30 fitting iterations. Several product-codebook
fits reached that cap before every component met the frozen convergence
criterion, so those jobs correctly failed closed. Their logs and partial
artifacts are preserved under
`results/source_function_transfer_v1/failed_attempts/max_iterations_30/`.
Protocol version 2 raised only the numerical iteration ceiling to 80. All four
large-model jobs converged, but at least two 3B jobs still reached that ceiling.
Their partial layer directories and logs are preserved under
`results/source_function_transfer_v1/failed_attempts/max_iterations_80/`.
Protocol version 3 raises the ceiling to 200 only for failed jobs. A fit that
already reached the exact assignment-and-codebook fixed point is immutable and
is not recomputed. Across both retries, the data, candidate grid, seeds,
convergence rule, allocators, endpoints, and support thresholds are unchanged.

The first post-fit allocator preflight also failed closed before writing a
selection manifest or exposing heldout values. Its raw-Fisher identity check
replayed normalization but initially omitted the collector's declared `1e-8`
importance floor. The only material discrepancy was on zero-Fisher rows in the
3B `up_proj`; the stored and reconstructed vectors otherwise had correlation
`1.0`. The verifier now replays the collector floor before crop normalization.
The failed log and empty partial output are preserved under
`results/source_function_transfer_v1/failed_attempts/allocator_raw_fisher_floor/`.
This correction changes no data, candidate, allocation objective, rate target,
support threshold, or selected result because allocation had not begun.

## Frozen Allocators

1. **Uniform PQ** uses one `K`, zero entropy penalty, and no correction for all
   endpoints. It may select only a common option that fits the test budget.
2. **Global entropy/PQ** uses one common `(K, entropy penalty)` for all
   endpoints and complete executable stream rates.
3. **Row/source-only** greedily allocates the common candidate set using exact
   candidate source squared error, without task signals.
4. **Projection/sensitivity-only** uses calibration Fisher/input sensitivity
   and the source-model mean error for each option, without the test
   endpoint's candidate error pattern.
5. **Combined Source-Function** uses the candidate error pattern and the
   calibration-only diagonal source-function metric above.

A selection-split Fisher allocator is reported as a diagnostic oracle. It is
not one of the five methods and cannot be used to fit or repair them.

## Rate Targets And Endpoint

Aggregate targets are `0.50, 0.75, 1.00, 1.20, 1.40 bpw`, weighted by actual
endpoint weight counts. The primary endpoint is summed heldout
raw-Fisher-weighted output error over the test endpoints. Secondary endpoints
are oracle regret, selected exact-fallback fraction, complete bpw, weight
Hamming distortion, and source-function prediction rank correlation.

Oracle regret is measured against the frozen selection-split Fisher allocator,
not a heldout oracle; a negative value is therefore possible and does not imply
heldout-guided selection. Rank correlation is a post-selection diagnostic. At
each fixed fold and rate target, it compares the ordering of the frozen
allocator portfolios under calibration source cost, calibration
Source-Function cost, and selection-split cost with their heldout ordering.
The selection manifest is materialized and hashed before any heldout value is
loaded, and this diagnostic cannot alter a selected option or the support rule.

The decomposition is supported for further confirmatory work only if Combined
beats every non-oracle baseline by at least 5% on at least three cross-model
rate targets, wins at least three within-model targets, and every source,
stream, decode, and split identity check passes. A within-model-only win is a
boundary result. Otherwise the transfer claim is negative.

## Claim Boundary

This crop-level gate cannot establish full-model perplexity, downstream
quality, decoder throughput, mapped area, or chip area. A winning allocation
must be frozen and evaluated end to end before any near-lossless claim. Bits
per weight can bound ideal stored-state capacity but cannot be converted into
hardwired or ROM area without a source-matched physical implementation.
