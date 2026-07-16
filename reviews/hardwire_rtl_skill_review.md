# Hardwire RTL Skill Review

Status: PASS

## Remaining Findings

No findings.

## Confirmed

- RTL modules use fixed `localparam int XW/ACCW/N/M` and fixed signed 512-bit ports; public parameter override was removed.
- The self-checking testbench has `timeunit 1ns`, `timeprecision 1ps`, `errors/checks` counters, pass/fail messages, and `$fatal(1, ...)` on validation failure.
- `results/hardwire_rtl_check.csv` records `Verilator 4.036 2020-06-06 rev v4.036`.
- `synth_check/hardwire_verilator_version.log` records Verilator 4.036.
- `synth_check/hardwire_verilator_binary_probe.log` records `--binary supported: False`.
- `lint_strict` remains PASS; strict lint log is empty.
- Simulation is honestly marked PARTIAL because the installed Verilator lacks `--binary`, with the probe log referenced.
