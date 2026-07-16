# review_report.md

## pass / fail

**PASS**

The revised implementation and run `bit_logic_memory_20260427_041111` pass the requested 7-point audit. The experimental outcome is still **Negative** for aggregate compression: no non-raw aggregate row has `total_bpp < 1.58`.

## major issues

None.

## minor issues

- Route A is still evaluated as a soft differentiable logic relaxation rather than a hardened/discretized gate net. This is not a blocker for this run because all Route A rows are far above 1.58 bpp and balanced accuracy is only 0.3333, so it does not create a false positive.
- Some per-block rows are below 1.58 bpp, e.g. dictionary residual about 7.36% and Route B about 7.23%, but no aggregate method/config row is below raw. The report's Negative verdict is therefore acceptable, while these blocks remain useful evidence for possible adaptive hybrid follow-up.

## audit checklist

1. **Ternary weights:** pass. Selected tensors are `torch.bfloat16` from the `BitNet-b1.58-2B-4T-bf16` checkpoint. Raw stats and ternary counts are reported; all six target matrices have nonzero `-1/0/+1` counts.
2. **Dual-rail encoding:** pass. `pos = blocks == 1`, `neg = blocks == -1`, and reconstruction is `pos - neg`.
3. **block_code storage / leakage:** pass. Route A features contain only `code_id` bits plus local row/col address. Dictionary/Route B use one code id per block; target block content is only represented through the counted codebook/decoder cost.
4. **Same block set across methods:** pass. For each matrix/block size, raw, address-only, dictionary, Route B, and Route A reuse the same sampled `blockset`. Row counts match the full grid: 1620 aggregate rows and 102528 per-block rows.
5. **Cost accounting:** pass. Non-raw rows satisfy `total_bpp = decoder_bpp + block_code_bpp + residual_bpp + metadata_bpp`; no missing required cost fields were found.
6. **Balanced accuracy and conflict rate:** pass. Both are present for all rows. Non-raw rows have no missing/nan class recall fields; conflict rate is reported and is 0 throughout this run.
7. **No false compression claim:** pass. No non-raw aggregate row is below 1.58 bpp; `compress_success` flags are consistent, and the report verdict is Negative.

## recommended next step

Treat the shared-decoder result as negative under the current accounting. If continuing, focus on an adaptive hybrid codec using the small fraction of compressible blocks, and harden/discretize Route A before using it for any positive compression claim.
