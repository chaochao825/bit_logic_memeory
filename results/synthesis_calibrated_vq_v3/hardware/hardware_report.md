# Synthesis-Calibrated Hybrid Hardware Report

## Scope

- Real BitNet q_proj ternary crop: 16 rows x 128 input channels.
- Chisel 7.11.0 emitted direct, approximate shared-head, and exact-residual tops.
- Independent Icarus result: PASS.
- Yosys values are generic gate counts. DC values are pre-layout mapped estimates,
  not signoff PPA; reported power is vectorless.

## Structural Evidence

- Direct nonzero terms: 1186.
- Shared-head proxy terms: 1170.
- Shared routes / fallback blocks: 25 / 103.
- Compact heads: 4; max fanout: 17.
- Exact residual coefficients: 23.

## Synthesis Results

| Variant | Exact | Yosys cells | 3 ns area (um2) | 3 ns path (ns) | 6 ns area (um2) | Area vs direct |
|---|---:|---:|---:|---:|---:|---:|
| Direct | yes | 40990 | 18558.79 | 0.6708 | 13255.07 | 0.00% |
| Approximate hybrid | no | 40593 | 24248.57 | 0.5259 | 15487.92 | 16.85% |
| Exact residual | yes | 41037 | 21210.71 | 0.6443 | 13650.59 | 2.98% |

The 3 ns point violates setup for all variants and is useful only as a
controlled timing-pressure comparison. The 6 ns point meets setup for all
three variants (with only the documented zero-load min-capacitance waiver).

## Tool Optimization

Yosys reduces the approximate hybrid by 0.97%
generic cells, but DC maps it to 16.85% more area at
met timing. The shared heads lower logic depth under tight timing, while
fanout, selection, and cell sizing dominate area. Exact residual logic is
largely absorbed, but still costs 2.98% area.

## Calibration Decision

Both shared-head variants are **REJECT_TO_DIRECT** for this crop. This is a
negative hardware result, not evidence that VQ itself is ineffective for
model compression. A transferable hardware-aware objective requires a
multi-shape and multi-projection synthesis sweep.
