# Attention-Adaptive Row-Conditioned Prior Summary

## Command

```bash
/home/wangmeiqi/zhuoziying/env/bitnet/bin/python \
  scripts/run_attention_adaptive_full.py \
  --protocol configs/attention_adaptive_full_v1.json \
  --output-dir results/attention_adaptive_full_v1 \
  --workers 16 --resume
```

The requested `/home/bit_logic_memory` path could not be created by the non-root account. The run used `/home/wangmeiqi/bit_logic_memory` on server 210 and the existing BitNet conda environment. No model, crop, or synthetic fallback was used.

## Result

- All 28 full-matrix endpoints and 144 control cases passed executable CTXPQ round-trip and frozen-codebook provenance checks.
- Every full `q_proj`, `k_proj`, and `v_proj` endpoint had positive complete-rate gain.
- Confirmation `q/k/v`: `1.109692 -> 0.996464 bpw`, a `0.113228 bpw` or `10.20%` reduction.
- Confirmation aggregate over all seven projections: `0.028073 bpw` gain because `o_proj` and FFN deliberately use the global fallback.
- Across all four layers and seven projections: `1,529,901` bytes saved, or `2.136%` of the global CTXPQ files.

## Decision

The coding effect is positive, but the frozen full gate is **FAIL**. The real confirmation gain exceeded the matched-marginal control by `0.116999 bpw`, yet exceeded the per-row-shuffle q95 by only `0.004256 bpw`, below the frozen `0.03 bpw` threshold.

Under the frozen real-trained codebooks and the current complete-rate metric, row composition is sufficient to retain almost all of the measured gain. This does not establish that within-row ordering is irrelevant to distortion, task quality, or other codecs. Conditional ECVQ was therefore not run.

## Acceleration

The post-gate single-process benchmark alternated global/adaptive order for five timed repetitions per endpoint. All 12 adaptive endpoints were slower: summed medians were `26.78929 s` global versus `31.19590 s` adaptive. The `1,529,901` saved bytes imply an I/O break-even of only `0.347 MB/s`, so this implementation does not provide practical load-time or inference acceleration. A fused fixed-width VQ GEMM kernel is a separate future task.

## Evidence

- Frozen protocol: `configs/attention_adaptive_full_v1.json`
- Full result: `results/attention_adaptive_full_v1/ATTENTION_ADAPTIVE_FULL_RESULT.md`
- Recomputed audit: `results/attention_adaptive_full_v1/LOCAL_AUDIT.md`
- Sequential decode benchmark: `results/attention_adaptive_full_v1/sequential_decode_benchmark.json`
- Complete run history: `results/attention_adaptive_full_v1/RUN_HISTORY.md`
- Technical interpretation: `docs/ROW_CONDITIONED_PRIOR_INNOVATION_AND_ACCELERATION.md`
