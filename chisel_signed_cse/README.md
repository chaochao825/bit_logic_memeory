# Chisel Fixed-Model Ternary Signed CSE

This generated Chisel 7 project is the canonical implementation of
`c00_l0_q_t16_h9eb2bc08` (`16x64`, weight hash
`9eb2bc082043dd08`).

Production modules:

- `ChiselDirect_c00_l0_q_t16_h9eb2bc08`
- `ChiselCopyNeg_c00_l0_q_t16_h9eb2bc08`
- `ChiselSignedCSE_c00_l0_q_t16_h9eb2bc08`

Run:

```bash
sbt -batch test
sbt -batch "runMain bitnet.EmitAll"
verilator --lint-only -sv -Wall -Wno-fatal -f generated/rtl/filelist.f
```

The weights and mappings are Scala elaboration-time constants. The
emitted SystemVerilog is a combinational arithmetic topology and
does not implement runtime weight SRAM/ROM.
