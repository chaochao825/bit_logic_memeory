# Exact VQ/PQ Residual Rebaseline

## Result

- Exact candidates checked: `1365`
- Candidates beating the best complete direct entropy stream: `0`
- Best-direct codec distribution: `{'global_rans': 420, 'per_row_enumerative': 945}`
- Candidate rate is the executable zlib-wrapped exact VQ/PQ residual stream; direct rate includes model, framing, padding, header, source digest, and encoded-stream digest.

| Projection | Candidates | Wins | Best delta, all sources | Median delta, all sources | Best delta, real weights |
|---|---:|---:|---:|---:|---:|
| k_proj | 455 | 0 | +0.033594 | +0.665703 | +0.163945 |
| q_proj | 455 | 0 | +0.025352 | +0.660234 | +0.140898 |
| v_proj | 455 | 0 | +0.073750 | +0.703438 | +0.173008 |

## Conclusion

An exact VQ/PQ residual representation is not a lossless compression win unless its complete stream beats the strongest direct entropy codec on the same source. The comparison does not alter approximate VQ/PQ rate-distortion results, but those index streams still need executable entropy coding and full metadata accounting.
