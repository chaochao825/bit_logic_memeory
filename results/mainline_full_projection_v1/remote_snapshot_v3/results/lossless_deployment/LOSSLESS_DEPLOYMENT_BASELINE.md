# Lossless Entropy Deployment Baseline

## Scope

Every timed stream is a complete bit-exact BLMEC stream. Timing is the single-threaded Python reference decoder and is not a GPU, SIMD, tANS, or fused-kernel throughput claim.

## Measurements

| Projection | Codec | bpw | Median s | Input GB/s | Output Gtrit/s | Offset index bpw |
|---|---|---:|---:|---:|---:|---:|
| k_proj | `per_row_rans` | 1.268962 | 3.745874 | 0.000434 | 0.002734 | 0.010003 |
| k_proj | `row_cluster_rans_k16` | 1.264202 | 3.578308 | 0.000452 | 0.002862 | 0.010003 |
| q_proj | `per_row_rans` | 1.304384 | 3.771269 | 0.000443 | 0.002715 | 0.010003 |
| q_proj | `row_cluster_rans_k16` | 1.299523 | 3.604998 | 0.000461 | 0.002841 | 0.010003 |
| v_proj | `per_row_rans` | 1.281495 | 3.744722 | 0.000438 | 0.002735 | 0.010003 |
| v_proj | `row_cluster_rans_k16` | 1.276494 | 3.623747 | 0.000451 | 0.002826 | 0.010003 |

## Access and Tables

The current streams frame independent rows but store row lengths sequentially. Native lookup therefore scans preceding lengths. A 32-bit offset per row plus one terminal offset changes this to O(1) row lookup at the explicitly reported rate cost.

For row-cluster rANS, `minimum_symbol_lut_bytes` counts one byte per 12-bit rANS state per shared table. It is a lower implementation reference, not measured cache/SRAM area. Frequency/cumulative state is reported separately. A tANS implementation has not been built.

## Decision

Row-cluster rANS remains the deployment candidate because it stays near the enumerative rate with 16 shared models and row-parallel framing. Deployment throughput remains unresolved until a compiled CPU/GPU or hardware decoder is measured.
