# Hardware-Aware Adaptive Pruning Report

## Scope

This experiment makes an all-routes-per-head adaptive decision. Rejected
heads use exact direct hardwired fallback. Cost values are screening proxies;
the observed configurations come from one SCC28 16x128 q_proj synthesis
case and are not transferable PPA predictors.

## Configurations

- `terms_only`: `{"direct_term_cost": 1.0, "fanout_quadratic_cost": 0.0, "head_term_cost": 1.0, "index_bit_cost": 0.0, "min_savings": 0.0, "preadder_cost": 0.0, "residual_term_cost": 1.0, "routing_distance_cost": 0.0, "selector_cost": 0.0, "task_error_cost": 0.0}`
- `observed_route_bundle`: `{"direct_term_cost": 10.189745347386172, "fanout_quadratic_cost": 0.0, "head_term_cost": 10.189745347386172, "index_bit_cost": 0.0, "min_savings": 0.0, "preadder_cost": 0.0, "residual_term_cost": 17.196261043478284, "routing_distance_cost": 0.0, "selector_cost": 95.83528198232715, "task_error_cost": 0.0}`
- `observed_fanout_attribution`: `{"direct_term_cost": 10.189745347386172, "fanout_quadratic_cost": 7.510602036232535, "head_term_cost": 10.189745347386172, "index_bit_cost": 0.0, "min_savings": 0.0, "preadder_cost": 0.0, "residual_term_cost": 17.196261043478284, "routing_distance_cost": 0.0, "selector_cost": 0.0, "task_error_cost": 0.0}`

## Results

| Case | Cost model | Representation | Heads kept | Routes kept | Predicted delta | Decision |
|---|---|---|---:|---:|---:|---|
| q_proj_crop | terms_only | approximate | 21/25 | 8104/8108 | -1.758% | USE_HYBRID |
| q_proj_crop | terms_only | exact_residual | 10/25 | 1228/8108 | -0.051% | USE_HYBRID |
| q_proj_crop | observed_route_bundle | approximate | 0/25 | 0/8108 | 0.000% | FALLBACK_ALL_DIRECT |
| q_proj_crop | observed_route_bundle | exact_residual | 0/25 | 0/8108 | 0.000% | FALLBACK_ALL_DIRECT |
| q_proj_crop | observed_fanout_attribution | approximate | 13/25 | 21/8108 | -0.013% | USE_HYBRID |
| q_proj_crop | observed_fanout_attribution | exact_residual | 4/25 | 8/8108 | -0.005% | USE_HYBRID |
| k_proj_crop | terms_only | approximate | 25/27 | 9424/9426 | -1.688% | USE_HYBRID |
| k_proj_crop | terms_only | exact_residual | 13/27 | 273/9426 | -0.051% | USE_HYBRID |
| k_proj_crop | observed_route_bundle | approximate | 0/27 | 0/9426 | 0.000% | FALLBACK_ALL_DIRECT |
| k_proj_crop | observed_route_bundle | exact_residual | 0/27 | 0/9426 | 0.000% | FALLBACK_ALL_DIRECT |
| k_proj_crop | observed_fanout_attribution | approximate | 21/27 | 38/9426 | -0.031% | USE_HYBRID |
| k_proj_crop | observed_fanout_attribution | exact_residual | 8/27 | 20/9426 | -0.013% | USE_HYBRID |
| v_proj_crop | terms_only | approximate | 21/27 | 7287/7293 | -2.558% | USE_HYBRID |
| v_proj_crop | terms_only | exact_residual | 9/27 | 783/7293 | -0.077% | USE_HYBRID |
| v_proj_crop | observed_route_bundle | approximate | 0/27 | 0/7293 | 0.000% | FALLBACK_ALL_DIRECT |
| v_proj_crop | observed_route_bundle | exact_residual | 0/27 | 0/7293 | 0.000% | FALLBACK_ALL_DIRECT |
| v_proj_crop | observed_fanout_attribution | approximate | 16/27 | 30/7293 | -0.016% | USE_HYBRID |
| v_proj_crop | observed_fanout_attribution | exact_residual | 4/27 | 8/7293 | -0.004% | USE_HYBRID |
| o_proj_crop | terms_only | approximate | 31/32 | 358/359 | -0.178% | USE_HYBRID |
| o_proj_crop | terms_only | exact_residual | 20/32 | 89/359 | -0.056% | USE_HYBRID |
| o_proj_crop | observed_route_bundle | approximate | 2/32 | 6/359 | -0.001% | USE_HYBRID |
| o_proj_crop | observed_route_bundle | exact_residual | 0/32 | 0/359 | 0.000% | FALLBACK_ALL_DIRECT |
| o_proj_crop | observed_fanout_attribution | approximate | 25/32 | 48/359 | -0.036% | USE_HYBRID |
| o_proj_crop | observed_fanout_attribution | exact_residual | 14/32 | 33/359 | -0.017% | USE_HYBRID |
| up_proj_crop | terms_only | approximate | 29/32 | 549/552 | -0.119% | USE_HYBRID |
| up_proj_crop | terms_only | exact_residual | 17/32 | 59/552 | -0.024% | USE_HYBRID |
| up_proj_crop | observed_route_bundle | approximate | 0/32 | 0/552 | 0.000% | FALLBACK_ALL_DIRECT |
| up_proj_crop | observed_route_bundle | exact_residual | 0/32 | 0/552 | 0.000% | FALLBACK_ALL_DIRECT |
| up_proj_crop | observed_fanout_attribution | approximate | 23/32 | 41/552 | -0.019% | USE_HYBRID |
| up_proj_crop | observed_fanout_attribution | exact_residual | 7/32 | 15/552 | -0.003% | USE_HYBRID |
| down_proj_crop | terms_only | approximate | 28/32 | 70/74 | -0.027% | USE_HYBRID |
| down_proj_crop | terms_only | exact_residual | 27/32 | 69/74 | -0.021% | USE_HYBRID |
| down_proj_crop | observed_route_bundle | approximate | 1/32 | 4/74 | -0.000% | USE_HYBRID |
| down_proj_crop | observed_route_bundle | exact_residual | 0/32 | 0/74 | -0.000% | FALLBACK_ALL_DIRECT |
| down_proj_crop | observed_fanout_attribution | approximate | 28/32 | 70/74 | -0.018% | USE_HYBRID |
| down_proj_crop | observed_fanout_attribution | exact_residual | 22/32 | 55/74 | -0.009% | USE_HYBRID |
| q_proj_full | terms_only | approximate | 16/16 | 104101/104101 | -1.706% | USE_HYBRID |
| q_proj_full | terms_only | exact_residual | 12/16 | 4078/104101 | -0.043% | USE_HYBRID |
| q_proj_full | observed_route_bundle | approximate | 4/16 | 37/104101 | -0.001% | USE_HYBRID |
| q_proj_full | observed_route_bundle | exact_residual | 0/16 | 0/104101 | -0.000% | FALLBACK_ALL_DIRECT |
| q_proj_full | observed_fanout_attribution | approximate | 4/16 | 37/104101 | -0.003% | USE_HYBRID |
| q_proj_full | observed_fanout_attribution | exact_residual | 3/16 | 25/104101 | -0.001% | USE_HYBRID |

## Interpretation

`terms_only` is an optimistic structural upper bound. The two observed
models deliberately bracket the confounded mapped overhead by assigning it
either to each route or to quadratic head fanout. Agreement between them is
stronger screening evidence than either attribution alone. A multi-shape,
multi-projection synthesis sweep is required before coefficient fitting.
