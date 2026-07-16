# Hierarchical VQ V2 Contract

## Research Question

V2 tests whether a ternary BitNet layer can improve the quality versus
hardware trade-off by combining:

1. a task-weighted global ternary codebook;
2. small codebooks specialized to clusters of input groups;
3. a frequency-ranked hardwired head;
4. exact direct ternary fallback for the remaining blocks.

The task signal is a diagonal Fisher-style proxy derived from language-model
loss gradients and projection inputs. It is not full quantization-aware
training and must not be reported as such.

The required control uses the same activation statistics, sample counts,
seeds, restart count, and hyperparameter grid, while replacing row importance
with uniform weights. A result is not a task-aware win unless it beats this
activation-matched control.

## Mathematical Representation

For row `r` and input group `g`, the software hierarchy first chooses either a
global or group-cluster-local codeword:

```text
W_vq[r,g] = C_global[i]  or  C_local[q(g)][j]
```

Only selected high-frequency entries are emitted as shared hardwired
arithmetic. The final hybrid representation is:

```text
W_hybrid[r,g] =
    selected hardwired codeword,  when the block passes the error gate
    original ternary block,       otherwise
```

The fallback is exact. A zero-Hamming threshold therefore guarantees
`W_hybrid == W`, while larger thresholds intentionally explore approximate
quality versus hardwired coverage.

## Task-Weighted Objective

For projection input block `x_g`, row importance `f_r`, and weight error
`delta_w`, the calibration proxy is:

```text
f_r * E[(delta_w^T x_g)^2]
```

`f_r` is the normalized mean squared gradient of language-model loss with
respect to projection output row `r`. Input second moments are measured per
group. The sample weights affect codebook updates and candidate selection, not
only post-training reporting.

Candidate configurations are compared with a discrete joint score containing:

```text
task/output error
+ rate/description cost
+ number of hardwired head entries
+ direct fallback fraction
```

This is a candidate sweep objective, not differentiable end-to-end training.

## Hardware Boundary

The intended fixed-model RTL contains:

- shared global and local hardwired ternary dot-product banks;
- a small compile-time route per row and input group;
- exact hardwired direct blocks for fallback routes;
- signed accumulation across input groups;
- no runtime scalar ternary weight port.

The first implementation compiles route and fallback constants into RTL. Its
reported description bits are a decodable representation accounting model,
not an SRAM macro measurement. Gate proxy terms are structural counts, not
synthesis PPA.

Two implementation variants are kept explicit:

- Python RTL uses asynchronous active-low reset.
- Chisel/CIRCT RTL uses synchronous active-low reset and emits with
  `disallowLocalVariables,disallowPackedArrays`.

Absolute area differences between these variants must not be attributed only
to the generator because reset semantics differ.

## Required Gates

A result row is valid only when it reports separately:

- task-signal source: gradient-aware or activation-only fallback;
- hardwired head entry count;
- hardwired and fallback block fractions;
- weight exact fraction and held-out output NMSE;
- description bits per weight;
- structural term proxy;
- RTL bit-exact status;
- synthesis tool, clock constraint, area, and delay when synthesis was run.

No configuration is a joint positive unless it passes both a declared quality
gate and a declared mapped hardware gate against the same fixed-model direct
baseline.

The current declared software gate is:

```text
description_bpw < 1.58
output_nmse < 1e-3
```

The limited perplexity smoke test is supporting evidence only. It does not
replace the output-NMSE gate or establish full-model quality.

## RTL Validation Scope

The checked-in VCS evidence covers a 16-row by 8-group crop with vector
dimension 8, 25 deterministic/random vectors, and 800 comparisons per run.
Passing simulation proves agreement for those vectors; it is not exhaustive
formal equivalence.

Design Compiler data is pre-layout SCC28 TT 0.8 V, 25 C synthesis. Area and
`report_qor` critical-path length are synthesis estimates. Power is vectorless
low-effort estimation and must not be reported as activity-based PPA.
