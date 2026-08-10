# Source-Function Allocation Transfer V1

## Outcome

- Frozen decision outcome: **NEGATIVE_TRANSFER**.
- The primary metric is heldout raw-Fisher-weighted layer-output NMSE.
- This is a crop-level allocation result, not full-model PPL or chip PPA.

## Aggregate Results

| Scope | Target bpw | Method | Actual bpw | Heldout Fisher NMSE | Selection-oracle regret | Exact endpoints |
|---|---:|---|---:|---:|---:|---:|
| cross_model | 0.50 | combined_source_function | 0.498713 | 2.672359e-01 | 5.68% | 1 |
| cross_model | 0.50 | global_entropy_pq | 0.490733 | 4.517963e-01 | 78.66% | 0 |
| cross_model | 0.50 | projection_sensitivity_only | 0.498615 | 3.137030e-01 | 24.05% | 2 |
| cross_model | 0.50 | row_source_only | 0.499845 | 3.807280e-01 | 50.56% | 0 |
| cross_model | 0.50 | selection_oracle | 0.499646 | 2.528780e-01 | 0.00% | 1 |
| cross_model | 0.75 | combined_source_function | 0.749489 | 1.116457e-01 | -0.56% | 3 |
| cross_model | 0.75 | global_entropy_pq | 0.735089 | 2.721664e-01 | 142.41% | 0 |
| cross_model | 0.75 | projection_sensitivity_only | 0.747375 | 1.790305e-01 | 59.46% | 7 |
| cross_model | 0.75 | row_source_only | 0.749287 | 2.595576e-01 | 131.18% | 1 |
| cross_model | 0.75 | selection_oracle | 0.749959 | 1.122755e-01 | 0.00% | 3 |
| cross_model | 0.75 | uniform_pq | 0.506528 | 4.517963e-01 | 302.40% | 0 |
| cross_model | 1.00 | combined_source_function | 0.999144 | 5.876783e-02 | 0.59% | 10 |
| cross_model | 1.00 | global_entropy_pq | 0.984827 | 1.669226e-01 | 185.73% | 0 |
| cross_model | 1.00 | projection_sensitivity_only | 0.999428 | 1.221776e-01 | 109.13% | 13 |
| cross_model | 1.00 | row_source_only | 0.999545 | 1.505843e-01 | 157.76% | 3 |
| cross_model | 1.00 | selection_oracle | 0.999414 | 5.842049e-02 | 0.00% | 10 |
| cross_model | 1.00 | uniform_pq | 0.756942 | 2.721664e-01 | 365.87% | 0 |
| cross_model | 1.20 | combined_source_function | 1.199525 | 3.268061e-02 | 0.16% | 15 |
| cross_model | 1.20 | global_entropy_pq | 1.140772 | 1.007159e-01 | 208.68% | 0 |
| cross_model | 1.20 | projection_sensitivity_only | 1.198868 | 4.460656e-02 | 36.71% | 16 |
| cross_model | 1.20 | row_source_only | 1.199585 | 9.666274e-02 | 196.26% | 10 |
| cross_model | 1.20 | selection_oracle | 1.199759 | 3.262822e-02 | 0.00% | 14 |
| cross_model | 1.20 | uniform_pq | 1.007770 | 1.669226e-01 | 411.59% | 0 |
| cross_model | 1.40 | combined_source_function | 1.399567 | 1.311231e-02 | 8.90% | 17 |
| cross_model | 1.40 | global_entropy_pq | 1.240626 | 9.255360e-02 | 668.69% | 0 |
| cross_model | 1.40 | projection_sensitivity_only | 1.399932 | 1.979994e-02 | 64.44% | 21 |
| cross_model | 1.40 | row_source_only | 1.399932 | 3.766896e-02 | 212.85% | 18 |
| cross_model | 1.40 | selection_oracle | 1.399890 | 1.204050e-02 | 0.00% | 16 |
| cross_model | 1.40 | uniform_pq | 1.259394 | 9.255360e-02 | 668.69% | 0 |
| within_model_loo_aggregate | 0.50 | combined_source_function | 0.498866 | 2.154429e-01 | 12.36% | 0 |
| within_model_loo_aggregate | 0.50 | global_entropy_pq | 0.487344 | 3.267715e-01 | 70.42% | 0 |
| within_model_loo_aggregate | 0.50 | projection_sensitivity_only | 0.497778 | 2.696452e-01 | 40.63% | 2 |
| within_model_loo_aggregate | 0.50 | row_source_only | 0.496995 | 2.951129e-01 | 53.91% | 0 |
| within_model_loo_aggregate | 0.50 | selection_oracle | 0.499486 | 1.917414e-01 | 0.00% | 0 |
| within_model_loo_aggregate | 0.75 | combined_source_function | 0.738988 | 1.151710e-01 | 26.19% | 4 |
| within_model_loo_aggregate | 0.75 | global_entropy_pq | 0.724354 | 1.531629e-01 | 67.81% | 0 |
| within_model_loo_aggregate | 0.75 | projection_sensitivity_only | 0.739402 | 1.115793e-01 | 22.25% | 7 |
| within_model_loo_aggregate | 0.75 | row_source_only | 0.744556 | 2.505833e-01 | 174.55% | 5 |
| within_model_loo_aggregate | 0.75 | selection_oracle | 0.744248 | 9.126936e-02 | 0.00% | 3 |
| within_model_loo_aggregate | 0.75 | uniform_pq | 0.503120 | 3.267715e-01 | 258.03% | 0 |
| within_model_loo_aggregate | 1.00 | combined_source_function | 0.995478 | 6.198334e-02 | 99.67% | 11 |
| within_model_loo_aggregate | 1.00 | global_entropy_pq | 0.983828 | 7.897807e-02 | 154.41% | 0 |
| within_model_loo_aggregate | 1.00 | projection_sensitivity_only | 0.986071 | 3.849590e-02 | 24.01% | 12 |
| within_model_loo_aggregate | 1.00 | row_source_only | 0.998204 | 1.214832e-01 | 291.34% | 10 |
| within_model_loo_aggregate | 1.00 | selection_oracle | 0.993522 | 3.104303e-02 | 0.00% | 9 |
| within_model_loo_aggregate | 1.00 | uniform_pq | 0.753318 | 1.728794e-01 | 456.90% | 0 |
| within_model_loo_aggregate | 1.20 | combined_source_function | 1.194656 | 3.278053e-02 | 185.22% | 14 |
| within_model_loo_aggregate | 1.20 | global_entropy_pq | 1.157028 | 5.801585e-02 | 404.79% | 0 |
| within_model_loo_aggregate | 1.20 | projection_sensitivity_only | 1.182195 | 2.073081e-02 | 80.38% | 15 |
| within_model_loo_aggregate | 1.20 | row_source_only | 1.190551 | 4.618882e-02 | 301.88% | 15 |
| within_model_loo_aggregate | 1.20 | selection_oracle | 1.191709 | 1.149315e-02 | 0.00% | 14 |
| within_model_loo_aggregate | 1.20 | uniform_pq | 1.003713 | 9.936059e-02 | 764.52% | 0 |
| within_model_loo_aggregate | 1.40 | combined_source_function | 1.395657 | 2.854504e-03 | 0.10% | 19 |
| within_model_loo_aggregate | 1.40 | global_entropy_pq | 1.300338 | 2.469396e-02 | 765.94% | 0 |
| within_model_loo_aggregate | 1.40 | projection_sensitivity_only | 1.385421 | 6.673713e-03 | 134.03% | 20 |
| within_model_loo_aggregate | 1.40 | row_source_only | 1.389543 | 3.880921e-02 | 1260.91% | 20 |
| within_model_loo_aggregate | 1.40 | selection_oracle | 1.395581 | 2.851707e-03 | 0.00% | 19 |
| within_model_loo_aggregate | 1.40 | uniform_pq | 1.254490 | 4.979528e-02 | 1646.16% | 0 |

## Combined Versus Best Baseline

| Scope | Target bpw | Best baseline | Relative gain | Material win |
|---|---:|---|---:|---|
| cross_model | 0.75 | projection_sensitivity_only | 37.64% | True |
| cross_model | 1.00 | projection_sensitivity_only | 51.90% | True |
| cross_model | 1.20 | projection_sensitivity_only | 26.74% | True |
| cross_model | 1.40 | projection_sensitivity_only | 33.78% | True |
| within_model_loo_aggregate | 0.75 | projection_sensitivity_only | -3.22% | False |
| within_model_loo_aggregate | 1.00 | projection_sensitivity_only | -61.01% | False |
| within_model_loo_aggregate | 1.20 | projection_sensitivity_only | -58.12% | False |
| within_model_loo_aggregate | 1.40 | projection_sensitivity_only | 57.23% | True |

## Prediction Rank Transfer

Correlations rank the frozen allocator portfolios at a common fold and rate target; they are measured only after the selection manifest is hashed.

| Scope | Fold-targets | Source-only Spearman | Source-Function Spearman | Selection-split Spearman |
|---|---:|---:|---:|---:|
| all | 25 | 0.3332 | 0.8972 | 0.9812 |
| cross_model | 5 | 0.5323 | 0.9111 | 0.9886 |
| within_model_loo | 20 | 0.2834 | 0.8937 | 0.9793 |

## Claim Limits

The heldout metric tests allocator transfer under a block-diagonal Fisher/output surrogate. A winning row must still pass a frozen full-model PPL gate. Bits per weight do not establish hardwired, ROM, or total-chip area savings.
