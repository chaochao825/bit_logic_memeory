# V4 Matched DC Synthesis and Optimizer Audit

All rows are selected `16 x 128` fixed-weight RTL crops, not complete layers. The matched direct and exact-residual designs use one explicit SystemVerilog source, a 6 ns clock, SCC28 TT 0.8 V 25 C libraries, and verified `compile_ultra -no_autoungroup`. Values are pre-layout synthesis estimates; vectorless power is not an activity-based PPA claim.

| Projection | Exact blocks | Generic cells delta | Mapped cells delta | Area delta | Path delta | Optimizer result |
|---|---:|---:|---:|---:|---:|---|
| k_proj | 39 | +44 | +3281 | +17.941% | -0.102% | `exact_residual_mapped_overhead` |
| o_proj | 0 | +0 | +0 | +0.000% | +0.000% | `no_route_collapsed_to_direct` |
| q_proj | 2 | +75 | -39 | +0.080% | +0.141% | `exact_residual_mapped_overhead` |
| up_proj | 6 | +0 | +23 | +0.149% | +1.262% | `generic_absorption_only_mapper_diverged` |
| v_proj | 20 | +98 | +574 | -17.298% | -0.050% | `exact_residual_mapped_saving` |

## Observed optimization signatures

- `k_proj`: combinational area +19.253%, mapped cells +3281, registers +30, final constant-output warnings 16 -> 1, final unused-cell warnings 0 -> 0.
- `o_proj`: combinational area +0.000%, mapped cells +0, registers +0, final constant-output warnings 0 -> 0, final unused-cell warnings 0 -> 0.
- `q_proj`: combinational area +0.086%, mapped cells -39, registers +0, final constant-output warnings 0 -> 0, final unused-cell warnings 0 -> 0.
- `up_proj`: combinational area +0.164%, mapped cells +23, registers +0, final constant-output warnings 0 -> 0, final unused-cell warnings 0 -> 1.
- `v_proj`: combinational area -19.340%, mapped cells +574, registers +0, final constant-output warnings 0 -> 0, final unused-cell warnings 0 -> 0.

## Audit conclusion

- Report health: PASS.
- Raw DC status: 7 `PASS_WITH_WAIVER` and 3 retained `WARN`; explained optimizer warnings are not silently promoted to raw PASS.
- Functional equivalence is established separately by the generated three-way Chisel/Icarus tests; synthesis does not replace that proof.
- Constant-output `LINT-52` messages are retained and counted. They expose when DC folds zero rows or individual constant bits.
- Final unused-cell `LINT-1` messages are also retained and counted; they identify mapped optimizer residue rather than being silently waived.
- Generic Yosys cell deltas and mapped DC area can disagree because constant propagation, register removal, Boolean restructuring, cell sizing, and technology mapping happen after source-level term counting.
- No full-layer area, timing, power, or compression claim is made.
