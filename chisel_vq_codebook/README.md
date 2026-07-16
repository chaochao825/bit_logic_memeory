# Chisel VQ Hardwired Codebook

Canonical artifact:

```text
l0_q_proj_d16_k64_h815b557416b2707d
```

The codebook and Signed-CSE mapping are Scala elaboration-time constants.
Production RTL contains fixed ternary add/subtract topology and a runtime
partial-sum selector. It contains no scalar weight SRAM/ROM or runtime scalar
weight port.

## Commands

```bash
sbt -batch test
sbt -batch "runMain bitnetvq.EmitAll"
```

The current environment status is:

```text
Scala/Chisel generation: PASS
CIRCT RTL emission:      PASS
Local ChiselSim:         FAIL (Windows/POSIX launcher environment)
Independent VCS RTL:     PASS
Overall RTL validation:  PASS
```

The ChiselSim failure is an environment limitation, not recorded as a DUT
mismatch. The emitted RTL is validated independently by:

```text
generated/tb/tb_chisel_vq_l0_q_proj_d16_k64_h815b557416b2707d.sv
```

That testbench checks 20 directed/random vectors, all 64 direct outputs, all
64 Signed-CSE outputs, and 32 selector outputs for 3,200 four-state
comparisons. The VCS run reports zero mismatch.

Generated production files are listed in `generated/rtl/filelist.f`.
