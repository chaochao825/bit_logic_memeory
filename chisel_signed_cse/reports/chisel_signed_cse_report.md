# Chisel Signed CSE Flow Report

## Summary

- Overall: **PASS**
- Canonical case: `c00_l0_q_t16_h9eb2bc08`
- Shape: `16x64`
- Weight SHA256-16: `9eb2bc082043dd08`
- COPYNEG expressions: `0`
- Signed CSE expressions: `87`
- Test vectors: `37`
- Chisel / Scala: `7.11.0` / `2.13.18`
- Standalone testbench: `chisel_signed_cse/generated/sim/tb_ChiselUnified_c00_l0_q_t16_h9eb2bc08.sv`

## Checks

- weight_and_python_equivalence: **PASS** - weight=`9eb2bc082043dd08`; vectors=37; pair_expr=0; cse_expr=87
- tracked_copyneg_mapping_match: **PASS** - `mapping/rtl/c00_l0_q_t16_h9eb2bc08_copyneg_mapping.json`
- tracked_signed_cse_mapping_match: **PASS** - `mapping/rtl/c00_l0_q_t16_h9eb2bc08_signed_cse_mapping.json`
- generate_chisel_project: **PASS** - `chisel_signed_cse`
- generate_standalone_systemverilog_tb: **PASS** - `chisel_signed_cse/generated/sim/tb_ChiselUnified_c00_l0_q_t16_h9eb2bc08.sv`
- sbt_compile: **PASS** - `sbt -batch compile`; exit=0
- sbt_test: **PASS** - `sbt -batch test`; exit=0
- sbt_emit: **PASS** - `sbt -batch "runMain bitnet.EmitAll"`; exit=0
- Tool versions: sbt `1.9.9`, Scala `2.13.18`, Chisel `7.11.0`.
- Raw sbt logs are local-only and ignored; the committed status CSV records
  commands, versions, exit codes, and downstream VCS evidence.
- emitted_rtl_static_scan: **PASS** - 3 RTL files; no banned production
  constructs; complete filelist at
  `chisel_signed_cse/generated/rtl/filelist.f`
- VCS simulation: **PASS** - 1,776 output comparisons; zero mismatch

## Hardware Contract

- Purely combinational `RawModule`; no clock or reset.
- Flat unsigned bit-pack ports; every input lane is interpreted as signed
  two's-complement `XW=8`.
- Every output lane is signed two's-complement `ACCW=32` with explicit modular
  wrap semantics.
- `+1` emits a sign-extended activation term.
- `-1` emits explicit two's-complement negation.
- `0` emits no term.
- COPYNEG and Signed CSE pre-add/sub nodes use `XW+1` bits.
- Row reductions are balanced combinational adder trees.

## Claim Boundary

Passing this flow establishes bit-exact elaboration and synthesizable RTL
generation for the selected fixed-model crop. It does not by itself establish
area, power, timing, or PPA improvement.
