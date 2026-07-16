# Method

## 1. Fixed-Model Datapath

The implementation targets a fixed ternary matrix:

```text
y = W x
W in {-1, 0, +1}^{M x N}
```

Weights are generator inputs, not runtime ports or memories.

## 2. Compared Topologies

### Direct

Every nonzero weight emits one signed activation contribution. Zero weights
emit no term. Each output row uses a balanced `ACCW`-bit adder tree.

### Cost-Aware Exact COPYNEG

Within each row tile, exact COPY/NEG candidates are scored with arithmetic,
depth, distance, and fanout terms. A maximum-weight matching selects disjoint
positive-gain pairs. Unmatched terms remain Direct.

### Binary Signed CSE

The search finds repeated `x_i + x_j` and `x_i - x_j` expressions over subsets
of output rows. Each source weight term may be consumed once. Every uncovered
term remains Direct, so the mapping is exact.

## 3. Data Selection

The analysis uses the real `BitNet-b1.58-2B-4T-bf16` checkpoint and the
checkpoint's existing `round_mean_abs` ternarization rule.

Entropy/null coverage:

- layers 0, 10, 20, and 29;
- `q_proj`, `k_proj`, `v_proj`, `o_proj`, `up_proj`, `down_proj`;
- two deterministic representative 256x512 crops per tensor;
- tile sizes 8, 16, 32, 64, and 128;
- no crop is selected because it contains a pair.

Hardware analysis:

- 48 fixed 32x128 representative crops for Python structural analysis;
- 12 fixed 16x64 crops for generated RTL;
- tile 16 across all 12 crop/projection points for the main DC sweep;
- a fixed tile-8 projection subset for the second synthesis point;
- one real 1x2560 full-input-width q-projection probe for absolute scale.

All result rows record source coordinates and a ternary weight hash.

## 4. Arithmetic Contract

```text
XW = 8
ACCW = 32
```

- Flat ports are unsigned bit packs.
- Each `XW` lane is interpreted as signed two's-complement.
- Pre-add/sub nodes use `XW+1` bits.
- Contributions are sign-extended to `ACCW`.
- Row-tree operations wrap modulo `2^ACCW`.

The tested ranges do not approach 32-bit overflow, but wrap behavior remains
explicit.

## 5. Verification

Python checks:

```text
W_reconstructed == W
Direct(W, x) == COPYNEG(W, mapping, x)
Direct(W, x) == SignedCSE(W, mapping, x)
```

Vectors include:

- all zero;
- maximum positive and negative int8;
- alternating signs;
- sparse activations;
- deterministic random int8;
- additional random int16 for Python-only checks.

Generated SystemVerilog uses a self-checking testbench. The canonical Chisel
case additionally runs ChiselSim and VCS.

## 6. Chisel Generator

`scripts/run_chisel_signed_cse_flow.py` creates
`chisel_signed_cse/` with:

- elaboration-time weight and mapping constants;
- Direct, COPYNEG, and Signed CSE `RawModule`s;
- balanced adder trees and explicit width handling;
- ChiselSim tests;
- emitted SystemVerilog;
- a standalone self-checking SystemVerilog testbench.

Production modules contain no clock, reset, memory, file I/O, `initial`,
randomization, or test-only system task.

## 7. Standard-Cell Synthesis

The controlled comparison uses:

- Synopsys Design Compiler;
- SCC28 standard-cell library;
- TT, 0.8 V, 25 C;
- `compile_ultra`;
- 5 ns virtual clock;
- zero input/output delay;
- no area cap;
- exactly one selected design source in the synthesis file list.

The top is combinational. The virtual clock constrains input-to-output paths
without pretending that the design contains a clock port.

DC vectorless power is reported as a low-effort estimate, not signoff power.

## 8. Fault Model

The fault study injects one additive error into:

- a COPYNEG activation pre-adder;
- a Signed CSE shared expression;
- an ordinary non-shared term;
- a row adder-tree node.

It reports exact output-domain amplification and normalized output error over
deterministic real-weight activation tests.
