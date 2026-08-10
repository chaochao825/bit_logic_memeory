# Ternary VQ/PQ Information Attribution Pilot

## Status

- Completed source/method attribution rows: 324
- Exploratory real-better-than-null `z <= -2` flags: 163 (not formal gates)
- Exact-residual candidates beating canonical direct lossless after zlib: 0 / 1365
- Null seeds per null family: 4
- Primary rate: complete canonical stream bits per weight.
- Selection tracks: weight MSE and selection-split weighted output NMSE.
- Final-test metrics are computed only after candidate selection.

## Interpretation Contract

- `real` versus `matched_marginal_iid` mixes row marginals, zero geometry, local dependence, and task alignment.
- `real` versus `per_row_shuffle` preserves every row histogram but destroys column order and task-coordinate alignment.
- `real` versus `zero_mask_sign_shuffle` preserves the exact zero mask and row sign counts, isolating sign organization plus task alignment.
- These contrasts are overlapping controls; their effects must not be added as percentages.
- Task-aware PQ uses calibration-only row Fisher weights and a block-diagonal activation covariance. It is not a full Hessian method.
- Synthetic-source task metrics keep the real activation/Fisher metric fixed; they are attribution probes, not valid synthetic models.

## Expansion Decision

This is an exploratory screening run. Fewer than eight null seeds do not evaluate the preregistered expansion gate; z-scores are effect-size diagnostics only.

## Claim Limits

This pilot does not establish full-model perplexity, downstream accuracy, hardware speed, or an additive decomposition of information sources.

## Artifacts

- `source_audit.csv`: preserved-statistic checks for every null realization.
- `candidate_results.csv`: calibration and selection metrics for all candidates; no final-test columns.
- `matched_rate_results.csv`: independently selected weight/task operating points and one final-test evaluation per winner.
- `attribution_summary.csv`: real-versus-null effects and empirical lower-tail tests.
- `task_aware_difference_in_differences.csv`: functional-alignment contrast.
- `exact_residual_results.csv`: executable exact-stream rate versus direct lossless.
- `rate_distortion_bounds.csv`: memoryless marginal bound and uniform ternary closed form.
