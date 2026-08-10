# Cross-Projection Low-Rank Residual Ablation

- Cases: 6
- Held-out NMSE gate: 0.001
- Sparse residual rates are measured complete streams.
- Low-rank rates count quantized factors and two FP32 scales only; they are not complete-stream measurements.
- No PPA claim is made by this ablation.

## Outcome

- down_proj: sparse_residual; best rank-64 NMSE 4.53836e-10.
- k_proj: sparse_residual; best rank-128 NMSE 3.5305e-05.
- o_proj: sparse_residual; best rank-192 NMSE 1.26858e-07.
- q_proj: sparse_residual; best rank-128 NMSE 0.000473591.
- up_proj: sparse_residual; best rank-64 NMSE 1.42347e-07.
- v_proj: sparse_residual; best rank-192 NMSE 5.9796e-05.
