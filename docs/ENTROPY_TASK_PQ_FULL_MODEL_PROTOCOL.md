# Entropy-Task-PQ Full-Projection Quality Gate

## 1. Purpose

The preceding entropy-task-PQ V2 result used `64x3200` row crops. It established
an executable layer-output rate-distortion frontier, but could not support a
whole-projection or model-quality claim. This protocol tests whether those
selection-split choices transfer to complete layer-0 Q/K/V projections.

This is intentionally a narrow gate. It is not another codebook search.

## 2. Frozen Candidates

The candidate settings are frozen in
[`configs/entropy_task_pq_full_projection_preregistered.json`](../configs/entropy_task_pq_full_projection_preregistered.json).
Candidate generation transfers the crop settings selected at the `1.2 bpw`
operating target:

| Projection | Crop candidate | Generated full correction prefix | Transfer rule |
|---|---|---|---|
| Q | `K=32`, lambda ratio `0.03`, 256 corrections | 12,800 corrections | preserve correction density |
| K | `K=32`, lambda ratio `0.03`, 512 corrections | 25,600 corrections | preserve correction density |
| V | `K=32`, lambda ratio `0`, 64 corrections | 3,200 corrections | preserve correction density |

The full tensor has 50 times as many weights as the crop, so each nonzero
correction count is multiplied by 50. Each projection also generates a
zero-correction candidate. Full-projection selection metrics then choose between
these two candidates before any PPL is evaluated.

All three density-scaled sparse prefixes failed that selection test:

| Projection | Zero-correction selection NMSE | Scaled-prefix selection NMSE | Frozen PPL candidate |
|---|---:|---:|---|
| Q | 0.048377 | 0.118538 | `taskpq_k32_lr0p03_c0` |
| K | 0.016898 | 0.028091 | `taskpq_k32_lr0p03_c0` |
| V | 0.041992 | 0.051757 | `taskpq_k32_lr0_c0` |

This is a Negative result for transferring the sparse-prefix density. It is
consistent with the documented non-additive correction interactions. The
zero-correction streams were frozen for PPL without consulting PPL values.

## 3. Leakage Boundary

- Calibration activations and row importance fit the quantizer.
- The crop selection split chose K/lambda and the full-projection selection
  split chose the zero-correction operating point.
- The existing final-test activation split is diagnostic only after selection.
- Wikitext-2 test and C4 validation sequences are used only for this frozen PPL
  gate.
- No candidate is selected or retuned from these PPL values.

Failure requires reporting a Negative transfer result. A later retuning study
must define a new calibration/selection protocol and untouched evaluation data.

## 4. Integrity Gate

Before inference, the evaluator requires all of the following:

1. each weight artifact is marked `full_tensor` and contains identity row indices;
2. the complete source shape and full tensor hash match the artifact;
3. the ETPQ source SHA-256 matches the weight artifact;
4. `protocol.json` declares the full-projection/layer identity, while
   `candidate_results.csv` and `selected_results.csv` match their frozen
   SHA-256 digests;
5. exactly one row is marked `SELECTED_ON_SELECTION_SPLIT`, and that row agrees
   with the candidate table and frozen candidate ID, K, lambda, correction
   count, shape, bit count, byte count, and bpw;
6. source, reconstruction, and executable stream SHA-256 values match the
   frozen config, selected row, decoded stream metadata, and physical file;
7. every required checkpoint/config/tokenizer file matches its frozen size and
   SHA-256 manifest, and the requested runtime dtype is exactly FP32;
8. each Arrow file and the resulting fixed token sequences match their frozen
   SHA-256 values; sequence count, length, dataset names, and scenario list are
   taken from the versioned config, and differing CLI assertions are rejected;
9. ternarizing the loaded model parameter reproduces the same full source;
10. after substitution, ternarizing the patched parameter reproduces the ETPQ
    reconstruction exactly; scenario weights are restored in `finally` on both
    successful and exceptional exits.

The checkpoint tensors used by this experiment are FP32. Model evaluation also
loads FP32 weights so that values close to the ternary threshold do not change
class merely because of a pre-evaluation BF16/FP16 cast. Lower-precision runtime
evaluation would require weights and codec candidates regenerated from that
runtime's ternary source.

This prevents a 64-row crop, a stale/alternative selected row or stream, a
mismatched checkpoint, or different evaluation data from silently retaining
the `preregistered` label.

## 5. Quality Gate

The fixed evaluation uses eight contiguous 2,048-token sequences from each
declared Arrow dataset. The scenarios are:

| Scenario | Replaced projections | Maximum relative PPL increase |
|---|---|---:|
| `q_only` | layer-0 Q | 1% |
| `k_only` | layer-0 K | 1% |
| `v_only` | layer-0 V | 1% |
| `qkv_joint` | layer-0 Q, K, and V | 3% |

Every scenario must pass on both datasets to authorize broader layer coverage.
This small deterministic evaluation is a screening gate, not a statistically
complete downstream benchmark.

## 6. Completed Screening Outcome

The fail-closed rerun preserves the original numerical verdict: V-only passes
both 1% gates, while Q-only, K-only, and joint QKV fail. This result freezes the
current evaluation sequences as test evidence; only V advances, and its next
evaluation must use a new untouched quality set.

## 7. Claim Boundary

A PASS means only that the frozen layer-0 full-projection substitutions retained
PPL within the declared screening thresholds. It does not establish whole-model
quantization quality, downstream accuracy, decode throughput, or hardware PPA.

A FAIL means the crop-selected operating point did not transfer under this
protocol. It does not prove that all task-aware PQ configurations are impossible.
