# Cross-Projection Low-Rank Residual Ablation

- Cases: 6
- Selection NMSE gate: 0.001
- Sparse residual rates are measured complete streams.
- Low-rank rates count quantized factors and two FP32 scales only; they are not complete-stream measurements.
- No PPA claim is made by this ablation.

## Outcome

- down_proj: sparse_residual; best rank-64 selection NMSE 8.68766e-10; final held-out evaluation is reserved for the preferred codec.
- k_proj: sparse_residual; best rank-128 selection NMSE 3.20283e-05; final held-out evaluation is reserved for the preferred codec.
- o_proj: sparse_residual; best rank-192 selection NMSE 8.5268e-08; final held-out evaluation is reserved for the preferred codec.
- q_proj: sparse_residual; best rank-128 selection NMSE 0.00028324; final held-out evaluation is reserved for the preferred codec.
- up_proj: sparse_residual; best rank-64 selection NMSE 1.50736e-07; final held-out evaluation is reserved for the preferred codec.
- v_proj: sparse_residual; best rank-192 selection NMSE 9.74698e-05; final held-out evaluation is reserved for the preferred codec.
