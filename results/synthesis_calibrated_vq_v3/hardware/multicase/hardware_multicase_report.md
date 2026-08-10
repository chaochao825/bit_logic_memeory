# Multi-Case Synthesis-Calibrated HVQ Hardware Report

## Scope

- Fixed 16x128 ternary crops, Chisel 7.11.0, SCC28 TT 0.8V 25C.
- DC uses 6 ns, `compile`, default effort, and no area constraint.
- RTL equivalence uses independent three-way Icarus tests; Yosys is generic synthesis.
- DC values are pre-layout estimates; power is vectorless and not activity PPA.

## Exact-Residual Results

| Case | Routes | Zero rows | Residual | Area delta | Delay delta | Decision |
|---|---:|---:|---:|---:|---:|---|
| k_proj | 55 | 5 | 18 | -4.355% | -0.002% | STRONG_MEASURED_ACCEPT_EXACT |
| k_rs0_gs24 | 55 | 5 | 21 | -0.304% | -0.690% | WEAK_MEASURED_ACCEPT_EXACT |
| k_rs32_gs144 | 37 | 0 | 46 | +0.140% | -0.011% | INCONCLUSIVE_FALLBACK_DIRECT |
| o_proj | 0 | 0 | 0 | +0.000% | +0.000% | INCONCLUSIVE_FALLBACK_DIRECT |
| q_proj | 25 | 0 | 23 | +2.984% | +0.049% | REJECT_TO_DIRECT |
| up_proj | 5 | 0 | 8 | +0.000% | +0.000% | INCONCLUSIVE_FALLBACK_DIRECT |
| v_proj | 7 | 0 | 6 | +0.000% | +0.000% | INCONCLUSIVE_FALLBACK_DIRECT |

The zero-reuse o_proj control maps direct, hybrid, and exact RTL to
the same area and delay, showing that the generator abstraction has no
irreducible fixed overhead when all routes fall back direct.

## Cost Model

- Training R2: 0.420.
- Leave-one-case-out sign accuracy: 0.714.
- Leave-one-case-out MAE: 240.61 um2.
- Transferable for unsynthesized tiles: **False**.

If the model is non-transferable, uncertain tiles must remain direct or
be evaluated synthesis-in-the-loop. No layer-wide area, power, timing, or
compression claim follows from these crop measurements.
