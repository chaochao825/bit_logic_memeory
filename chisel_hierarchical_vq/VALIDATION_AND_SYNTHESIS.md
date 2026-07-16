# Chisel Hierarchical VQ Validation and Synthesis

## Design Contract

- Chisel 7.11.0 with CIRCT SystemVerilog emission.
- Original ternary blocks, hardwired heads, routes, and fallback blocks are
  elaboration-time constants.
- One activation group is accepted per cycle.
- Reset is synchronous active-low.
- No runtime scalar weight memory or scalar weight port.

CIRCT emission disables local variables and packed arrays for compatibility
with the Yosys-oriented lowering guidance:

```text
--lowering-options=disallowLocalVariables,disallowPackedArrays
```

## Validation

| Check | Result |
|---|---|
| `sbt compile` | PASS |
| CIRCT emission | PASS |
| Production RTL forbidden-construct scan | PASS |
| Verilator lint | PASS |
| Yosys generic synthesis check | PASS |
| Icarus simulation | PASS |
| VCS simulation | PASS, 25 tests / 800 comparisons |

The independent SystemVerilog testbench checks direct and hybrid outputs
against Python-computed references.

## Design Compiler at 2 ns

| Metric | Direct | Hybrid | Delta |
|---|---:|---:|---:|
| Total cell area | 5648.58 | 5607.00 | -0.74% |
| Combinational area | 4618.91 | 4509.29 | -2.37% |
| Noncombinational area | 1029.67 | 1097.71 | +6.61% |
| QoR critical path | 1.9020 ns | 1.9424 ns | +2.12% |
| Setup WNS | 0.0779 ns | 0.0382 ns | both met |
| Logic levels | 29 | 29 | 0 |

These are pre-layout synthesis estimates for one crop. Vectorless power is not
used as a positive PPA claim.

The Chisel result should be compared only within its synchronous-reset pair.
The Python generator uses asynchronous reset and therefore is not a
generator-only apples-to-apples area comparison.
