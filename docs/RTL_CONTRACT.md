# Unified Fixed-Ternary RTL Contract

## Module family

Each synthesis point emits three independent top modules:

```text
Direct
Cost-aware exact COPY/NEG
Binary Signed CSE
```

All three implement the same fixed matrix:

```text
y = W x
W in {-1, 0, +1}^{M x N}
```

They differ only in the elaborated arithmetic topology.

## Interface

The first comparison flow uses a pure combinational flat packed interface:

```systemverilog
input  logic [N*XW-1:0]   i_x_flat;
output logic [M*ACCW-1:0] o_y_flat;
```

Element `x[c]` occupies:

```text
i_x_flat[c*XW +: XW]
```

Output row `y[r]` occupies:

```text
o_y_flat[r*ACCW +: ACCW]
```

There is no clock, reset, valid, ready, or runtime weight port. Latency is
combinational propagation delay and throughput is limited by the synthesized
critical path.

## Arithmetic

Default comparison point:

```text
XW   = 8
ACCW = 32
```

The aggregate packed ports are unsigned bit containers. Each `XW` activation
lane and each `ACCW` result lane is explicitly cast or declared as signed
two's-complement inside the module. All arithmetic intermediate values are
signed.

- A direct activation is explicitly sign-extended from `XW` to `ACCW`.
- A binary pre-add/sub expression has width `XW+1`.
- A pre-add/sub result is explicitly sign-extended to `ACCW`.
- Negative contribution uses explicit two's-complement `~value + 1`.
- Every adder-tree node has width `ACCW`.
- Architectural overflow policy is two's-complement wrap at `ACCW`.

For the generated `N <= 128`, `XW=8` experiments, the exact mathematical
range fits well within `ACCW=32`; wrap is nevertheless stated so simulation
and synthesis have one unambiguous contract.

## Topologies

### Direct

```text
+1 -> +x
-1 -> -x
 0 -> no emitted term
```

Each output uses a balanced tree over its nonzero contributions.

### Cost-aware COPY/NEG

Only exact tile-local relations are legal:

```text
COPY: W[:, j] =  W[:, i]
NEG:  W[:, j] = -W[:, i]
```

Selected column pairs are disjoint within each row tile and come from
maximum-weight matching over positive-gain candidate edges.

```text
COPY -> z = x_i + x_j
NEG  -> z = x_i - x_j
```

Unmatched columns use the Direct topology.

### Binary Signed CSE

The shared expression can cover a strict subset of output rows:

```text
z_add = x_i + x_j
z_sub = x_i - x_j
```

For each consumer row, the expression contributes either `+z` or `-z`.
Every `(row, input-column)` term may belong to at most one expression in this
first-level DAG. All uncovered nonzero terms use the Direct topology.

## Synthesis fairness

Controlled comparisons must hold constant:

- matrix crop and weight hash;
- `XW`, `ACCW`, port shape, and combinational latency;
- balanced accumulator-tree generation;
- standard-cell library and PVT corner;
- clock/virtual-clock period and I/O delays;
- output load and input drive;
- flattening, compile, and optimization options.

The synthesis file list for one run contains only the selected top's RTL file.
The Tcl `TOP_MODULE` must exactly match the manifest's `top_module`.

## Verification

Before synthesis:

1. `W_recon == W` for COPY/NEG and Signed CSE.
2. Python direct, optimized evaluator, and generated testbench agree.
3. Directed vectors cover zero, maximum positive, maximum negative,
   alternating signs, sparse activations, and deterministic random int8.
4. Python-only validation additionally covers random int16 activation values.
5. Design files contain no `initial`, delay, file I/O, dynamic array, DPI,
   randomization, or system-task functional shortcut.
6. Simulator/lint/Yosys results are reported separately; one does not stand
   in for another.
