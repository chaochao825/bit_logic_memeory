# Attention-Adaptive Full-Matrix Result

## Decision

- Full gate: **FAIL**
- Conditional ECVQ: **closed_full_gate_failed**
- Confirmation all-projection gain: `0.028073 bpw`
- Confirmation q/k/v gain: `0.113228 bpw`
- No inference-compute acceleration is claimed by entropy recoding.

## Endpoint Results

| Scope | Endpoint | Dispatch | Shape | Accuracy | Global bpw | Adaptive bpw | Gain bpw |
|---|---|---|---:|---:|---:|---:|---:|
| development | layer0_down_proj | global | 3200x8640 | 0.846898 | 1.180869 | 1.180869 | 0.000000 |
| development | layer0_gate_proj | global | 8640x3200 | 0.849713 | 1.173280 | 1.173280 | 0.000000 |
| development | layer0_k_proj | row_histogram | 3200x3200 | 0.881365 | 1.094503 | 0.949630 | 0.144873 |
| development | layer0_o_proj | global | 3200x3200 | 0.846022 | 1.137150 | 1.137150 | 0.000000 |
| development | layer0_q_proj | row_histogram | 3200x3200 | 0.872125 | 1.071238 | 0.943359 | 0.127880 |
| development | layer0_up_proj | global | 8640x3200 | 0.845984 | 1.179234 | 1.179234 | 0.000000 |
| development | layer0_v_proj | row_histogram | 3200x3200 | 0.884151 | 1.062289 | 0.957160 | 0.105129 |
| development | layer10_down_proj | global | 3200x8640 | 0.842658 | 1.157582 | 1.157582 | 0.000000 |
| development | layer10_gate_proj | global | 8640x3200 | 0.842195 | 1.170545 | 1.170545 | 0.000000 |
| development | layer10_k_proj | row_histogram | 3200x3200 | 0.855193 | 1.158059 | 1.092509 | 0.065551 |
| development | layer10_o_proj | global | 3200x3200 | 0.848122 | 1.167358 | 1.167358 | 0.000000 |
| development | layer10_q_proj | row_histogram | 3200x3200 | 0.849301 | 1.153991 | 1.102957 | 0.051034 |
| development | layer10_up_proj | global | 8640x3200 | 0.843257 | 1.175350 | 1.175350 | 0.000000 |
| development | layer10_v_proj | row_histogram | 3200x3200 | 0.843823 | 1.163970 | 1.142566 | 0.021404 |
| confirmation | layer20_down_proj | global | 3200x8640 | 0.841755 | 1.170595 | 1.170595 | 0.000000 |
| confirmation | layer20_gate_proj | global | 8640x3200 | 0.847411 | 1.167976 | 1.167976 | 0.000000 |
| confirmation | layer20_k_proj | row_histogram | 3200x3200 | 0.872571 | 1.112062 | 1.001268 | 0.110795 |
| confirmation | layer20_o_proj | global | 3200x3200 | 0.853179 | 1.144191 | 1.144191 | 0.000000 |
| confirmation | layer20_q_proj | row_histogram | 3200x3200 | 0.865622 | 1.118386 | 1.024878 | 0.093508 |
| confirmation | layer20_up_proj | global | 8640x3200 | 0.845721 | 1.180633 | 1.180633 | 0.000000 |
| confirmation | layer20_v_proj | row_histogram | 3200x3200 | 0.859573 | 1.161067 | 1.091020 | 0.070048 |
| confirmation | layer25_down_proj | global | 3200x8640 | 0.843118 | 1.175326 | 1.175326 | 0.000000 |
| confirmation | layer25_gate_proj | global | 8640x3200 | 0.846447 | 1.169645 | 1.169645 | 0.000000 |
| confirmation | layer25_k_proj | row_histogram | 3200x3200 | 0.881735 | 1.075203 | 0.912434 | 0.162769 |
| confirmation | layer25_o_proj | global | 3200x3200 | 0.871344 | 1.143065 | 1.143065 | 0.000000 |
| confirmation | layer25_q_proj | row_histogram | 3200x3200 | 0.884373 | 1.066576 | 0.906901 | 0.159675 |
| confirmation | layer25_up_proj | global | 8640x3200 | 0.843510 | 1.170023 | 1.170023 | 0.000000 |
| confirmation | layer25_v_proj | row_histogram | 3200x3200 | 0.862815 | 1.124855 | 1.042283 | 0.082572 |

## Control Attribution

| Scope | Control | Replicate | Endpoints | Aggregate gain bpw |
|---|---|---:|---:|---:|
| development | matched_marginal_iid | 0 | 6 | -0.003795 |
| development | matched_marginal_iid | 1 | 6 | -0.003804 |
| development | matched_marginal_iid | 2 | 6 | -0.003791 |
| development | matched_marginal_iid | 3 | 6 | -0.003799 |
| development | per_row_shuffle | 0 | 6 | 0.086176 |
| development | per_row_shuffle | 1 | 6 | 0.086149 |
| development | per_row_shuffle | 2 | 6 | 0.086167 |
| development | per_row_shuffle | 3 | 6 | 0.086168 |
| confirmation | matched_marginal_iid | 0 | 6 | -0.003785 |
| confirmation | matched_marginal_iid | 1 | 6 | -0.003791 |
| confirmation | matched_marginal_iid | 2 | 6 | -0.003782 |
| confirmation | matched_marginal_iid | 3 | 6 | -0.003792 |
| confirmation | matched_marginal_iid | 4 | 6 | -0.003767 |
| confirmation | matched_marginal_iid | 5 | 6 | -0.003788 |
| confirmation | matched_marginal_iid | 6 | 6 | -0.003790 |
| confirmation | matched_marginal_iid | 7 | 6 | -0.003792 |
| confirmation | per_row_shuffle | 0 | 6 | 0.108943 |
| confirmation | per_row_shuffle | 1 | 6 | 0.108961 |
| confirmation | per_row_shuffle | 2 | 6 | 0.108922 |
| confirmation | per_row_shuffle | 3 | 6 | 0.108921 |
| confirmation | per_row_shuffle | 4 | 6 | 0.108911 |
| confirmation | per_row_shuffle | 5 | 6 | 0.108977 |
| confirmation | per_row_shuffle | 6 | 6 | 0.108901 |
| confirmation | per_row_shuffle | 7 | 6 | 0.108937 |

The controls use the real-trained frozen codebooks and fresh assignments. They attribute the contextual-rate gain under that transform; they are not separately optimized rate-distortion baselines.

## Gate Checks

- `all_frozen_endpoints_complete`: **PASS**
- `all_real_and_control_streams_roundtrip`: **PASS**
- `no_source_fallback`: **PASS**
- `confirmation_all_projection_gain`: **PASS**
- `confirmation_qkv_gain`: **PASS**
- `positive_qkv_endpoint_fraction`: **PASS**
- `positive_each_qkv_projection_median`: **PASS**
- `positive_each_confirmation_layer_qkv_aggregate`: **PASS**
- `real_above_matched_marginal_iid_q95`: **PASS**
- `real_above_per_row_shuffle_q95`: **FAIL**

## Runtime Boundary

- Global bytes: `71610643`
- Adaptive bytes: `70080742`
- Saved bytes: `1529901`
- Sum of global median decode times: `106.319907 s`
- Sum of adaptive median decode times: `110.970258 s`
- I/O break-even bandwidth: `0.00032898617986344366 GB/s`

The decoder benchmark materializes a reconstructed ternary matrix in Python. It measures artifact loading/decoding, not the latency of a fused PQ matrix-multiplication kernel. The PQ lookup count and downstream arithmetic are unchanged by the probability model.

## Interpretation

A row-conditioned prior and conditional ECVQ are established source-coding ideas. Any contribution is limited to the BitNet-specific row-composition latent, projection-adaptive dispatch, complete executable-rate accounting, and attribution controls; the conditional-rate assignment objective is not claimed as new.

## Post-Gate Sequential Decode Check

The in-run timing above is retained as protocol provenance, but it was collected during a 16-worker run. A later single-process sensitivity benchmark alternated global/adaptive order for five timed repetitions on each of the 12 `q/k/v` endpoints. Summed medians were `26.789293 s` global and `31.195902 s` adaptive, with all 12 adaptive streams slower. The resulting I/O break-even is `0.347183 MB/s`; no practical loading or inference acceleration is supported.
