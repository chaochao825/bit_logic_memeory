# Bit Logic Memory Experiment Report

Run time: 2026-04-27 04:57:51

## Scope

- Raw baseline: 1.58 bpp
- Block sizes: 16, 32, 64
- Code sizes: 2, 4, 8, 16
- Decoder sizes: 128, 256, 512, 1024, 2048
- Depths: 2, 3, 4, 6
- Route A mode: differentiable soft truth-table gate decoder

## Selected Matrices

- q_proj: `external://BitNet-b1.58-2B-4T-bf16/model.layers.0.self_attn.q_proj.weight` shape=(2560, 2560) source=model.safetensors
- k_proj: `external://BitNet-b1.58-2B-4T-bf16/model.layers.0.self_attn.k_proj.weight` shape=(640, 2560) source=model.safetensors
- v_proj: `external://BitNet-b1.58-2B-4T-bf16/model.layers.0.self_attn.v_proj.weight` shape=(640, 2560) source=model.safetensors
- o_proj: `external://BitNet-b1.58-2B-4T-bf16/model.layers.0.self_attn.o_proj.weight` shape=(2560, 2560) source=model.safetensors
- up_proj: `external://BitNet-b1.58-2B-4T-bf16/model.layers.0.mlp.up_proj.weight` shape=(6912, 2560) source=model.safetensors
- down_proj: `external://BitNet-b1.58-2B-4T-bf16/model.layers.0.mlp.down_proj.weight` shape=(2560, 6912) source=model.safetensors

## Ternary Data Audit

| suffix | raw dtype | raw min | raw max | scale | count -1 | count 0 | count +1 |
|---|---|---:|---:|---:|---:|---:|---:|
| q_proj bs=16 | torch.bfloat16 | -39.75 | 37 | 1.219 | 1609634 | 3331434 | 1612532 |
| q_proj bs=32 | torch.bfloat16 | -39.75 | 37 | 1.219 | 1609634 | 3331434 | 1612532 |
| q_proj bs=64 | torch.bfloat16 | -39.75 | 37 | 1.219 | 1609634 | 3331434 | 1612532 |
| k_proj bs=16 | torch.bfloat16 | -43 | 40 | 1.794 | 443623 | 751080 | 443697 |
| k_proj bs=32 | torch.bfloat16 | -43 | 40 | 1.794 | 443623 | 751080 | 443697 |
| k_proj bs=64 | torch.bfloat16 | -43 | 40 | 1.794 | 443623 | 751080 | 443697 |
| v_proj bs=16 | torch.bfloat16 | -106.5 | 106.5 | 2.293 | 477227 | 683548 | 477625 |
| v_proj bs=32 | torch.bfloat16 | -106.5 | 106.5 | 2.293 | 477227 | 683548 | 477625 |
| v_proj bs=64 | torch.bfloat16 | -106.5 | 106.5 | 2.293 | 477227 | 683548 | 477625 |
| o_proj bs=16 | torch.bfloat16 | -20 | 20.25 | 0.9656 | 1711657 | 3132965 | 1708978 |
| o_proj bs=32 | torch.bfloat16 | -20 | 20.25 | 0.9656 | 1711657 | 3132965 | 1708978 |
| o_proj bs=64 | torch.bfloat16 | -20 | 20.25 | 0.9656 | 1711657 | 3132965 | 1708978 |
| up_proj bs=16 | torch.bfloat16 | -83.5 | 82 | 1.831 | 5437440 | 6820244 | 5437036 |
| up_proj bs=32 | torch.bfloat16 | -83.5 | 82 | 1.831 | 5437440 | 6820244 | 5437036 |
| up_proj bs=64 | torch.bfloat16 | -83.5 | 82 | 1.831 | 5437440 | 6820244 | 5437036 |
| down_proj bs=16 | torch.bfloat16 | -116.5 | 117 | 2.163 | 5414575 | 6863467 | 5416678 |
| down_proj bs=32 | torch.bfloat16 | -116.5 | 117 | 2.163 | 5414575 | 6863467 | 5416678 |
| down_proj bs=64 | torch.bfloat16 | -116.5 | 117 | 2.163 | 5414575 | 6863467 | 5416678 |

## Method Summary

| method | rows | mean total_bpp | median total_bpp | mean balanced acc | mean conflict | success rows |
|---|---:|---:|---:|---:|---:|---:|
| address_only_logic_rom | 18 | 6.4482 | 6.2417 | 0.3334 | 0.000000 | 0 |
| dictionary_residual | 72 | 3.6225 | 2.6918 | 0.7326 | 0.000000 | 0 |
| raw_storage | 18 | 1.5800 | 1.5800 | 1.0000 | 0.000000 | 0 |
| route_a_differentiable_logic | 1440 | 6.8241 | 6.7760 | 0.3333 | 0.000000 | 0 |
| route_b_classical_logic | 72 | 3.8625 | 2.9512 | 0.7326 | 0.000000 | 0 |

## Verdict

**Negative.** no non-raw row is below 1.58 bpp under the reported accounting.

The report never treats a method as compressed unless `total_bpp < 1.58`.

## Lowest-Cost Non-Raw Rows

| method | suffix | block | code | decoder | depth | total_bpp | bal_acc | conflict | residual_bpp |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| dictionary_residual | q_proj | 64 | 8 |  |  | 1.5901 | 1.0000 | 0.000000 | 0.0000 |
| dictionary_residual | k_proj | 64 | 8 |  |  | 1.5901 | 1.0000 | 0.000000 | 0.0000 |
| dictionary_residual | v_proj | 64 | 8 |  |  | 1.5901 | 1.0000 | 0.000000 | 0.0000 |
| dictionary_residual | o_proj | 64 | 8 |  |  | 1.5901 | 1.0000 | 0.000000 | 0.0000 |
| dictionary_residual | up_proj | 64 | 8 |  |  | 1.5901 | 1.0000 | 0.000000 | 0.0000 |
| dictionary_residual | down_proj | 64 | 8 |  |  | 1.5901 | 1.0000 | 0.000000 | 0.0000 |
| dictionary_residual | q_proj | 64 | 16 |  |  | 1.5920 | 1.0000 | 0.000000 | 0.0000 |
| dictionary_residual | k_proj | 64 | 16 |  |  | 1.5920 | 1.0000 | 0.000000 | 0.0000 |
| dictionary_residual | v_proj | 64 | 16 |  |  | 1.5920 | 1.0000 | 0.000000 | 0.0000 |
| dictionary_residual | o_proj | 64 | 16 |  |  | 1.5920 | 1.0000 | 0.000000 | 0.0000 |
| dictionary_residual | up_proj | 64 | 16 |  |  | 1.5920 | 1.0000 | 0.000000 | 0.0000 |
| dictionary_residual | down_proj | 64 | 16 |  |  | 1.5920 | 1.0000 | 0.000000 | 0.0000 |

## Cost Accounting

- `decoder_bpp`: shared decoder or codebook bits amortized over the sampled blocks for the same matrix/block-size run.
- `block_code_bpp`: exactly `code_size / (block_size * block_size)` for coded methods.
- `residual_bpp`: per dual-rail error stores block-local error position plus the correct trit.
- `metadata_bpp`: residual count metadata per block.
- `total_bpp = decoder_bpp + block_code_bpp + residual_bpp + metadata_bpp`.

## Artifacts

- `results.csv`: all method/config aggregate metrics
- `per_block.csv`: per-block total_bpp and compressible flags
- `summary.json`: aggregate summary plus best/worst blocks
- `accuracy_cost_curve.png`, `code_size_ablation.png`, `compressible_block_ratio.png`, `error_breakdown.png`
