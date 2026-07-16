# Yosys Synthesis Analysis for Fixed-Model Hardwired Ternary RTL

- Generated at: `2026-05-20 13:04:20`
- Yosys: private conda executable; the current executable reports `Yosys 0.64` (queried 2026-07-16), while the exact original-run version was not retained.
- Scope: current `q_proj` crop, `M=16`, `N=64`, `XW=8`, `ACCW=32`.
- Important caveat: no real PDK/standard-cell Liberty was found. Area is Yosys `stat -tech cmos` transistor proxy; latency is longest topological gate-level path after ABC. This is not silicon PPA.

## Synthesized Designs

| design | mapper | status | post cells | transistor proxy | LTP levels | pre `$add` | pre `$sub` |
|---|---:|---:|---:|---:|---:|---:|---:|
| hardwire_direct | cmos_balanced | PASS | 23,150 | 170,618 | 26 | 568 | 0 |
| hardwire_pair_fused | cmos_balanced | PASS | 23,913 | 169,168 | 28 | 559 | 1 |
| chisel_direct | cmos_balanced | PASS | 33,553 | 235,158 | 106 | 579 | 0 |
| chisel_pair_fused | cmos_balanced | PASS | 33,536 | 234,690 | 105 | 574 | 1 |

## Direct vs Pair-Fused Delta

| family | mapper | cell delta | transistor delta | LTP delta |
|---|---:|---:|---:|---:|
| python_sv | cmos_balanced | +3.30% | -0.85% | 2 levels (+7.69%) |
| chisel | cmos_balanced | -0.05% | -0.20% | -1 levels (-0.94%) |

## RTL Structure Proxy for This Crop

- Direct nonzero terms: `592`
- Direct generated tree adders: `576`
- Pair COPY count: `1`
- Pair NEG count: `1`
- Pair preadd/sub count: `2`
- Pair nonzero terms: `575`
- Pair generated tree adders: `559`

This crop was chosen to contain exact reusable column segments, so it is a functional/synthesis test crop rather than a random representative sample.

## Full q_proj Layer Extrapolation

- Full `q_proj` was not synthesized as a monolithic RTL netlist; it would expand to millions of nonzero hardwired terms.
- The estimate below scales the current crop's Yosys CMOS transistor proxy by full-layer structural counts, so it is order-of-magnitude guidance only.
- Full q_proj tile_m=16 direct nonzero terms: `3,222,166`
- Full q_proj tile_m=16 fused total terms: `3,164,249`
- Full q_proj tile_m=16 pair count: `30,112`
- Estimated direct transistor proxy: `928,647,835`
- Estimated pair-fused transistor proxy: `963,891,527`
- Estimated pair-vs-direct delta: `+3.80%`
- Latency does not scale linearly with matrix size; for a fully combinational layer it is dominated by sign/negation logic plus the adder-tree depth and carry chains. The current crop's LTP levels are the measured value; a full layer should be retimed or pipelined before real timing closure.

## What Yosys/ABC Optimized Automatically

- `wreduce` and `opt` removed constant/unused bits caused by zero ternary weights and sign-extension structure.
- The `cmos_balanced` flow explicitly ran `opt_balance_tree` before gate mapping; this tests whether Yosys can reduce adder-chain depth when the RTL generator emits a less balanced expression tree.
- `techmap` lowered word-level `$add`/`$sub` operations into bit-level logic.
- `abc` rebuilt local logic cones and reduced them into generic gates; this can merge inversions, simplify carry/borrow logic, and rebalance Boolean cones.
- The tool did not invent new high-level pair fusion. Any activation preadd/sub sharing comes from the generated RTL structure.
- Because no Liberty/SDC/physical load model was used, the reported transistor proxy and LTP depth are relative synthesis indicators, not area/power/timing closure.

## Artifacts

- `results/synthesis/yosys_synth_summary.csv`
- `results/synthesis/yosys_synth_deltas.csv`
- `results/synthesis/yosys_provenance.json`
- Raw `synth_yosys/*/yosys.log` and `postabc_netlist.v` files are intentionally excluded from Git and can be regenerated with `scripts/run_yosys_hardwire_synth.py`.
