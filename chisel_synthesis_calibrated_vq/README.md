# Chisel Hierarchical Ternary VQ

This project is generated from `layer0_q_proj_d16_kg32_kl4_q2_l32_h0p125_lm_loss_gradient_fisher_diag_s20299609`.
Original ternary blocks, global/local hardwired heads, routes, and
direct fallback blocks are Scala elaboration-time constants. The
production modules expose no runtime scalar weight memory or port.

```bash
sbt -batch compile
sbt -batch "Test / compile"
sbt -batch "runMain bitnethvq.EmitAll"
```

The independent SystemVerilog testbench is
`generated/tb/tb_chisel_hvq_l0_q_proj_d16_r16_g8_h25_e0_125_m84cb5367_6d549163.sv`. It checks the direct,
approximate hierarchical, and exact-residual hierarchical modules
against independently computed Python references.

Hardware contract:

- one accepted activation group per cycle;
- `i_w_start` identifies group zero of a new vector;
- registered result after the final accepted group;
- synchronous active-low reset;
- no backpressure;
- no runtime scalar ternary weight memory.

CIRCT emission uses:

```text
--lowering-options=disallowLocalVariables,disallowPackedArrays
```

This removes generated local procedural variables and packed-array
forms that are inconvenient for the available Yosys flow. The
emitted production modules contain no `initial`, file I/O, DPI,
or runtime weight memory.

See [VALIDATION_AND_SYNTHESIS.md](VALIDATION_AND_SYNTHESIS.md) for
VCS, Yosys, Icarus, and Design Compiler evidence.
