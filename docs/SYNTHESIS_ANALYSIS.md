# Standard-Cell Synthesis Analysis

## Scope

- Real BitNet ternary weights, fixed representative crops.
- Direct, cost-aware exact COPYNEG, and binary Signed CSE use identical
  `XW=8`, `ACCW=32`, flat ports, and combinational latency.
- Synopsys Design Compiler, SCC28 library, TT 0.8 V / 25 C.
- `compile_ultra`, 5 ns virtual clock, zero I/O delay, no area cap.
- Power is DC vectorless low-effort estimation, not signoff power.

## Aggregate Results

| tile | method | cases | area delta | cell delta | delay delta | power delta |
|---:|---|---:|---:|---:|---:|---:|
| 8 | copyneg | 6 | +0.87% | +4.68% | +4.20% | -0.06% |
| 8 | direct | 6 | +0.00% | +0.00% | +0.00% | +0.00% |
| 8 | signed_cse | 6 | -5.56% | -6.04% | +11.97% | -11.45% |
| 16 | copyneg | 12 | -0.04% | -0.12% | -0.11% | -0.02% |
| 16 | direct | 12 | +0.00% | +0.00% | +0.00% | +0.00% |
| 16 | signed_cse | 12 | -3.60% | -3.36% | +9.83% | -11.36% |

Positive delta means an improvement relative to Direct.

Signed CSE has area wins in `1/18` valid
case/tile points and delay wins in `15/18`.
Exact COPYNEG synthesized identically to Direct in `12`
case/tile points. The health gate passed `54/54` rows.
The runs exposed `27` intentionally unused activation lanes and
`3` explicitly all-zero output lanes across method rows.
The former came from all-zero weight columns; the latter came from all-zero
weight rows. Both warning classes were accepted only after complete-lane and
generated-source checks.

## Full-Layer Scale

The real `1x2560` q-projection row probe mapped to area `29892.744`, `22794` cells, and a `1.704 ns` critical path. Linear replication across `2560` output rows gives `76525425.498` library area units as a first-order logic estimate. This is not a placed-and-routed full-layer result.

| method | estimated area | estimated cells | vectorless power | logic delay basis |
|---|---:|---:|---:|---:|
| direct | 76525425.498 | 58352640 | 18227.200 mW | 1.704 ns |
| signed_cse_crop_delta_projection | 79279887.140 | 60311706 | 20298.181 mW | 1.537 ns |

The Direct row uses measured full-input-width logic followed by linear row replication. The Signed CSE row additionally applies the mean tile-16 crop delta and is therefore a more speculative heuristic. Vectorless power does not include routed activity or physical effects.

## What The Synthesizer Optimized

| tile | method | logic levels | buffers | inverters |
|---:|---|---:|---:|---:|
| 8 | copyneg | 34.00 | 312.83 | 1761.50 |
| 8 | direct | 37.00 | 308.17 | 2048.50 |
| 8 | signed_cse | 33.00 | 310.33 | 2271.67 |
| 16 | copyneg | 35.75 | 309.92 | 2022.33 |
| 16 | direct | 35.50 | 308.17 | 2018.67 |
| 16 | signed_cse | 31.92 | 309.17 | 2177.33 |

1. Constant ternary coefficients were propagated into add/sub wiring; no
   runtime weight memory remained.
2. Zero terms and complete all-zero input columns were pruned. The latter
   produce `LINT-28` only when a stable flat interface keeps the unused lane;
   automation accepts this warning only for complete, source-unreferenced
   lanes.
3. Direct and COPYNEG become bit-for-bit equivalent synthesis points when the
   positive-gain matcher selects no pair.
4. The tool re-associated and mapped balanced arithmetic trees. Signed CSE can
   reduce logic depth while adding buffers, inverters, or duplicated logic, so
   the structural FA proxy does not imply area reduction.
5. No black boxes, sequential cells, runtime ROMs, or constraint violations
   are accepted as a passing result.

## Claim Boundary

These are pre-layout standard-cell synthesis results. They support statements
about mapped combinational cell area, cell count, and logic delay under one
library/constraint point. They do not establish routed area, timing closure,
IR drop, clock-tree cost, or measured silicon power.
