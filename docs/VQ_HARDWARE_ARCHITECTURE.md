# VQ Hardwired Codebook Architecture

## Boundary

The synthesized VQ datapath consumes one activation block and runtime code
indices:

```text
i_x_flat          d signed activations
i_code_idx_flat   R codeword indices
o_selected_flat   R selected codeword dot products
```

It contains:

1. one hardwired ternary codebook dot-product engine;
2. one `K:1` signed partial-sum selector per reused output row.

It does not contain:

- scalar weight SRAM or ROM;
- VQ index storage;
- activation storage;
- accumulation across input groups;
- pipeline registers;
- clock tree or physical routing.

The scalar comparison top similarly includes programmable ternary decode and
dot-product arithmetic, while excluding scalar weight storage. This keeps the
comparison focused on arithmetic plus selection, but it is not a complete
accelerator-area comparison.

## Hardwired Ternary Arithmetic

For codeword `C[k]`:

```text
C[k, j] = +1  -> add x[j]
C[k, j] = -1  -> subtract x[j]
C[k, j] =  0  -> no term
```

No runtime weight input is present in the codebook engine. The codebook is
expanded into constants during Python or Chisel elaboration.

Three engine variants are emitted:

### Direct

Each nonzero codebook coefficient contributes one signed activation term. A
balanced adder tree produces each of the `K` partial sums.

### Signed CSE

Repeated signed pairs shared by multiple codewords are materialized once:

```text
z = x_i + x_j
z = x_i - x_j
```

Each CSE expression is selected only when both original coefficients are
consumed exactly. A reconstruction check proves that the transformed codebook
is bit-identical to the source codebook.

### Width-Aware Signed CSE

The same exact mapping is used, but every internal adder is assigned the
minimum signed width covering its proven numeric range. The final value is
sign-extended to the public partial-sum width.

## Selector and Amortization

The codebook engine computes all `K` partial sums once for an activation block.
The selector chooses one result for each of `R` output rows:

```text
selected[r] = partial[code_index[r]]
```

The codebook arithmetic is therefore amortized over `R`. Increasing `R`
reduces codebook-engine cost per selected row, but selector cost and routing
grow approximately with `R * K * partial_width`. Generated RTL covers
`R in {8, 16, 32, 64, 128}`, with selected mapped points used to expose this
tradeoff.

## Scalar Runtime Baseline

Each scalar ternary coefficient is represented by a 2-bit runtime input:

```text
00 -> 0
01 -> +1
10 -> -1
11 -> 0 (defined fallback)
```

Each output row has `d` ternary selects followed by a balanced adder tree. The
baseline is intentionally programmable, unlike the fixed codebook engine.
Its runtime weight-storage cost is outside the synthesized boundary, just as
VQ index storage is outside the VQ boundary.

This asymmetry is deliberate and remains visible in interpretation: the
scalar design pays runtime ternary decode, while the VQ design pays a shared
fixed codebook engine plus `K:1` selectors. The comparison asks whether
codebook reuse can amortize those selectors within the stated arithmetic
boundary; it is not a complete memory-system comparison.

## Chisel Implementation

The Chisel project emits:

- a direct hardwired codebook engine;
- a Signed-CSE hardwired codebook engine;
- a runtime selector.

The codebook and CSE mapping are Scala elaboration-time constants. Generated
SystemVerilog has only packed combinational ports and contains no `initial`,
file I/O, dynamic arrays, DPI, or runtime weight memory.

The independent SystemVerilog testbenches check:

- directed zero, extrema, alternating-sign, and sparse activation vectors;
- deterministic random activation vectors;
- all `K` direct outputs against the Python codebook;
- all `K` Signed-CSE outputs against the same oracle;
- all `K` width-aware Signed-CSE outputs in the Python-generated suite;
- integrated direct/CSE/width-aware VQ tiles with rotating selector indices.

The Python-generated suite uses 36 vectors per artifact. The independent
Chisel-emitted suite uses 20 vectors. Each testbench prints `SIM_SUMMARY PASS`
only after every four-state comparison passes and reports the exact comparison
count consumed by the VCS audit.

## Synthesis Contract

The standard-cell runs use the profile-169 wrapper with:

```text
compile_ultra
virtual combinational clock
clock period = 2.0 ns
clock uncertainty = 0
input delay = 0
output delay = 0
area constraint = none
```

Every run passes an explicit source closure, so unrelated RTL cannot enter the
generated file list. The wrapper updates the temporary top module and archives
the exact Tcl, logs, reports, source list, and payload.

Reported area is mapped standard-cell area from Design Compiler. Reported
delay is the mapped combinational critical path under the stated virtual-clock
constraint. Power is vectorless low-effort estimation and is not a measured or
post-layout result.

## Automatic Tool Optimization

`compile_ultra` performs source-independent simplification and mapping,
including:

- constant propagation and zero-codeword removal;
- boundary and Boolean optimization;
- DesignWare arithmetic decomposition;
- resource sharing;
- delay, leakage, and mapping optimization;
- flattening of the selected combinational top.

Consequently, a large source-level reduction in explicit terms does not imply
a proportional cell-area reduction. Direct RTL is already highly optimizable,
so the only valid comparison is the mapped result under identical constraints.

The archived DC logs record evidence for design simplification, resource
sharing, mapping, delay, and leakage optimization. Warning acceptance is
structural: constant outputs must correspond to a complete explicit zero
codeword; selector sign-extension aliases must stay lane-local; and
cross-codeword arithmetic bit sharing is accepted only inside a generated
engine whose source hash and complete output assignments match the manifest.
