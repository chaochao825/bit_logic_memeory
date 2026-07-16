# Chisel Emitted RTL VCS Validation

The three emitted production modules were compiled together with the generated
self-checking SystemVerilog testbench:

- `ChiselDirect_c00_l0_q_t16_h9eb2bc08`
- `ChiselCopyNeg_c00_l0_q_t16_h9eb2bc08`
- `ChiselSignedCSE_c00_l0_q_t16_h9eb2bc08`

VCS K-2015.09-SP2-1 completed with zero error markers and zero warning
markers. The testbench exercised 37 deterministic activation vectors and
performed 1776 output comparisons.

```text
UNIFIED_RTL_PASS checks=1776
SIM_SUMMARY PASS
```

This is independent confirmation that the Chisel-emitted SystemVerilog
implements the original weight crop under the documented signed lane and
accumulator contract.
