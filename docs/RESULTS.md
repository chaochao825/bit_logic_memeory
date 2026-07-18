# Exact Hardwire and Signed CSE Results

This document covers the exact-hardwire/Signed-CSE stage. See the
[repository-wide current status](../CURRENT_METHODS_AND_RESULTS.md).

## 1. Evidence Scope

The published experiment uses real `BitNet-b1.58-2B-4T-bf16` tensors from
layers 0, 10, 20, and 29 across:

- `q_proj`
- `k_proj`
- `v_proj`
- `o_proj`
- `up_proj`
- `down_proj`

The entropy and shuffle-null study covers 48 deterministic representative
`256x512` crops. Exact COPYNEG and Signed CSE analysis uses 48 deterministic
`32x128` crops. Generated RTL uses 12 fixed `16x64` crops at tile 8 and tile
16. No crop is selected because it contains a reuse opportunity.

## 2. Functional Validation

| Check | Result |
|---|---:|
| Generated RTL design points | 24/24 PASS |
| Direct/COPYNEG/Signed CSE Python comparisons | 1,776/1,776 PASS |
| Signed CSE reconstruction and matvec tests | 8,640/8,640 PASS |
| Chisel flow stages | 9/9 PASS |
| Chisel-emitted RTL under VCS | 1,776 comparisons, zero errors |
| Numerical fault-injection checks | 3,756/3,756 PASS |
| Audited Design Compiler rows | 54/54 PASS |
| Final canonical mapping hashes | 336/336 consistent |

The mapping search uses only ternary weight equality and signed weight
patterns. It does not consume activation values, expected outputs, or test
answers.

## 3. Exact COPYNEG Reuse

For a row tile, two column segments are reusable only when they are exactly
equal or exact negatives. The raw segment ratio and useful arithmetic ratio
are intentionally reported separately.

| tile_m | mean raw segment reuse | mean nonzero-weighted reuse |
|---:|---:|---:|
| 8 | 26.9669% | 9.7594% |
| 16 | 5.0217% | 0.3547% |
| 32 | 3.9256% | 0.0491% |
| 64 | 3.7374% | 0.0028% |
| 128 | 3.7150% | 0.0000% |

Raw long-tile reuse is dominated by all-zero segment collisions. Such pairs
are mathematically legal but do not remove any nonzero hardwired term.

Against the strict `per_row_trit_shuffle` null at tile 8:

- median useful-reuse Z-score is `0.9704`;
- 18/48 crops exceed `Z=2`;
- 8/48 crops are below `Z=-2`.

The aggregate evidence therefore does not support a broad learned exact
column-segment codebook. Exact COPYNEG is a local, short-tile opportunity.

## 4. Signed CSE Structure

Binary Signed CSE shares exact `x_i + x_j` or `x_i - x_j` expressions only
across output rows whose two source weights support that expression.

| tile_m | mean selected expressions | mean fanout | mean FA-equivalent reduction |
|---:|---:|---:|---:|
| 8 | 291.96 | 3.161 | 37.84% |
| 16 | 299.29 | 3.298 | 40.58% |
| 32 | 271.44 | 3.777 | 42.61% |

This is a structural gate-count proxy, not synthesis PPA. Exact COPYNEG has a
much smaller proxy reduction: 2.24% at tile 8, 0.047% at tile 16, and zero at
tile 32.

## 5. Standard-Cell Synthesis

The controlled comparison uses Synopsys Design Compiler, SCC28 TT 0.8 V /
25 C, `compile_ultra`, a 5 ns virtual clock, zero I/O delay, and no area cap.
Positive delta means improvement relative to Direct.

| tile | method | cases | area delta | cell delta | delay delta | power delta |
|---:|---|---:|---:|---:|---:|---:|
| 8 | COPYNEG | 6 | +0.87% | +4.68% | +4.20% | -0.06% |
| 8 | Signed CSE | 6 | -5.56% | -6.04% | +11.97% | -11.45% |
| 16 | COPYNEG | 12 | -0.04% | -0.12% | -0.11% | -0.02% |
| 16 | Signed CSE | 12 | -3.60% | -3.36% | +9.83% | -11.36% |

Signed CSE improves delay in 15/18 synthesized case/tile points, but improves
area in only 1/18 and improves vectorless power in 0/18. The current exact
sharing heuristic therefore trades more mapped logic and estimated power for
a shallower arithmetic implementation.

The real full-input-width `1x2560` Direct q_proj row maps to `22,794`
combinational cells, `29,892.744` library area units, a `1.704 ns` critical
path, and `7.120 mW` vectorless power. Linear replication to all 2,560 output
rows estimates `58,352,640` cells and `76,525,425.498` library area units.
This is an order-of-magnitude logic estimate, not a synthesized or routed full
layer.

All 54 rows pass the report-health gate:

- zero DC errors or fatal markers;
- zero black boxes or sequential cells;
- zero timing or constraint violations at 5 ns;
- expected unused inputs only for complete all-zero weight columns;
- expected constant outputs only for explicit all-zero weight rows;
- one `VO-4` case accepted only after confirming a pure wire feed-through
  assignment and no `tran` primitive.

See [SYNTHESIS_ANALYSIS.md](SYNTHESIS_ANALYSIS.md) for absolute mapped values,
the full-input-width row probe, and the bounded full-layer estimate.

## 6. Fault Amplification

The maximum measured shared-node amplification is `A_g=11`, and the mean
Signed CSE shared-node amplification is `3.27365`. The maximum normalized
shared-node output error in the tested unit-error model is `3.787662e-6`.

Sharing therefore creates bounded common-mode fault domains even when
bit-exact functionality is preserved.

## 7. Verdict

```text
Functional validation:          PASS
Exact segment reuse:            Mixed; useful mainly at tile 8
Signed CSE structural proxy:    Positive
Mapped area benefit:            Negative on average
Mapped vectorless power:        Negative on average
Mapped combinational delay:     Positive in most sampled points
Synthesizability/report health: PASS
Physical PPA claim:             Not made
```

The next experiment should make expression selection library-cost-aware and
fanout-aware, then test whether delay benefit can be retained without the
current area and power penalty.
