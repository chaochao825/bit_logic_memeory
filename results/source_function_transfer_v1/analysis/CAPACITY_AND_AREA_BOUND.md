# Source-Function Capacity And Area Claim Boundary

## Exact Capacity

| Model | Basis | Exact bpw | Payload change vs 1.58 | Illustrative die upper bound |
|---|---|---:|---:|---:|
| bitnet_3b | measured_crop | 1.491884 | 5.58% | 3.23% |
| bitnet_3b | shape_reweighted_sampled_rate | 1.506598 | 4.65% | 2.69% |
| bitnet_large | measured_crop | 1.569845 | 0.64% | 0.37% |
| bitnet_large | shape_reweighted_sampled_rate | 1.574341 | 0.36% | 0.21% |

The die column is not PPA. It applies `0.58 * (1 - R/1.58)`, using TOM's reported 58% ROM-area fraction as an external illustration, and assumes free decoding plus area linear in stream bits. Neither assumption has been established for this repository.

`shape_reweighted_sampled_rate` weights each sampled row rate by the full tensor shape. It is an exploratory extrapolation, not a full-row encoded stream.

## Local Hardware Evidence

| Evidence | Cases | Min area reduction | Max area reduction | Meaning |
|---|---:|---:|---:|---|
| signed_cse_crop_dc | 18 | -5.56% | -3.60% | mean mapped area worsens at both tested tile sizes |
| v4_exact_route_crop_dc | 5 | -17.94% | 17.30% | localized mixed result under selected crop boundaries |

## Decision

Current exact source coding supports capacity reduction on selected 3B attention rows, but not a transferable whole-chip area saving. Existing mapped exact-topology evidence is Mixed. A chip claim needs a source-matched ROM/decoder/direct implementation under one access, clock, process, routing, and compute boundary.
