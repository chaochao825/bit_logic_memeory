# Multi-Layer Context Prior Crop Report

## Decision

- Crop gate: **STOP_BEFORE_FULL_MATRIX_GATE**
- Selected context: `learned_hyperprior`
- Confirmation physical gain: 0.018717 bpw
- Confirmation held-out net gain: 0.044572 bpw
- maxT permutation p: 0.001000
- Scope limit: deterministic 256-row crops; no full-matrix or joint-ECVQ claim.

## Aggregate Results

| Scope | Method | Physical gain (bpw) | Held-out net gain (bpw) | Positive endpoints |
|---|---|---:|---:|---:|
| development | global | 0.000000 | 0.000000 | 0/12 |
| development | row_histogram | 0.009017 | 0.032467 | 5/12 |
| development | component_ar1 | -0.029702 | 0.008478 | 1/12 |
| development | local_group_ar1 | -0.041751 | 0.010875 | 1/12 |
| development | decision_tree | 0.014234 | 0.031874 | 5/12 |
| development | learned_hyperprior | 0.009041 | 0.033286 | 5/12 |
| confirmation | global | 0.000000 | 0.000000 | 0/12 |
| confirmation | row_histogram | 0.018792 | 0.043618 | 6/12 |
| confirmation | component_ar1 | -0.020746 | 0.018548 | 2/12 |
| confirmation | local_group_ar1 | -0.030543 | 0.023511 | 2/12 |
| confirmation | decision_tree | 0.022637 | 0.042054 | 6/12 |
| confirmation | learned_hyperprior | 0.018717 | 0.044572 | 6/12 |

## Interpretation

Every method used the same fixed canonical PQ representation. Physical gains are differences in actual decoder-tested CTXPQ file lengths, including side latents and all frequency tables.

The 999-permutation maxT test includes selection among row histogram, decision tree, and learned hyperprior. Component-AR and local-group AR are reported as causal baselines but are not part of that side-context selection family.

Passing this crop gate only freezes one candidate for the full-matrix stage. Conditional ECVQ remains closed until the separate full gate passes.
