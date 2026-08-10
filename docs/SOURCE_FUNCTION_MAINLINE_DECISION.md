# Information-to-Topology After the Source-Function Transfer Gate

Date: 2026-08-09

Status: evidence-based mainline refinement. This document does not replace the
researcher's accepted `L-000 Information-to-Topology` decision.

## Decision

Keep **Information-to-Topology** as the system mainline. Sharpen its scientific
core to **Conditional Functional Rate-Distortion (CFRD)**:

> A fixed ternary model has no single meaningful bitwidth. Model information
> can be retained exactly, discarded inside a task-equivalence class, or moved
> into a physical topology. The useful object is the context-conditional
> quality-cost curve of each executable representation, followed by physical
> lowering under a declared service contract.

This is not a decision to invent another entropy model, PQ variant, or gate
rewrite. Those are candidate realizations and experimental probes. The
scientific claim is valuable only if the quality-cost law predicts decisions
on unseen layers/models and the compiler later preserves those decisions at a
common physical boundary.

The frozen Source-Function V1 outcome is `NEGATIVE_TRANSFER`. It rejects the
universal version of a static, block-diagonal, additive Source-Function law.
It does not reject the broader Information-to-Topology question.

## Core Insight

For endpoint or region `e` and executable representation `a`, separate:

```text
R_e(a)       complete executable source rate
D_e(a | c)   task damage under deployment context c
C_e(a | S)   physical cost under service contract S
```

A local diagonal approximation used in the completed gate is

```text
D_local(E) = tr(G E Sigma_x E^T),
```

where `E = W_hat - W`, `G` is a calibration Fisher row diagonal, and
`Sigma_x` is the projection-input covariance. The representation allocation is

```text
minimize    sum_e D_e(a_e | c)
subject to  sum_e R_e(a_e) <= B.
```

The completed experiment shows why `c` cannot be dropped. The same local
metric transfers strongly on the unseen large model and on three later 3B
layers, but it is unstable on 3B layer 0 at intermediate budgets. A useful
future law must express estimator confidence, distribution shift, and, where
applicable, upstream/layer interactions. It must not repair failures by adding
new codecs after seeing heldout quality.

## Evidence Synthesis

| Domain | Strongest current evidence | Mainline consequence |
|---|---|---|
| Exact source | Full 3B layer-0 Q/K/V enumerative rate is `1.263964 bpw`; row-cluster rANS is `1.280073 bpw` | Conditional row composition is real exact information, but it is not uniform across projections/models |
| Broad exact motifs | COPY/NEG nonzero-weighted reuse vanishes with tile length; exact residual VQ/PQ loses to direct lossless coding | Stop global exact motif and exact-residual codec searches |
| Functional anisotropy | V-only ETPQ passes the frozen two-corpus PPL gate; Q, K, and joint QKV fail | Weight MSE and one global precision are invalid decision variables |
| Source-Function transfer | Cross-model Combined wins all four common-feasible targets by `26.74%-51.90%`; strict aggregate outcome is still Negative | The metric carries signal, but the universal separable law is falsified |
| Circuit topology | Direct RTL is bit-exact; Signed CSE usually improves crop delay but worsens mean area; selected exact routes are Mixed | Hardwiring/CSE are physical backends, not a universal compression theorem |

The Source-Function V1 result used 48 source-closed endpoints, 768 common
candidates, 1,392 frozen allocation rows, and 480 unique heldout
reconstructions. The selection manifest was hashed before heldout values were
exposed. Its main observations are:

- unseen-model Source-Function portfolio Spearman correlation: `0.9111`;
- all-fold Source-Function portfolio Spearman correlation: `0.8972`;
- layer 10/20/25 Combined beats projection sensitivity at every tested budget;
- layer 0 Combined loses at four of five budgets and by more than `100%` at
  `1.0-1.2 bpw` relative to projection sensitivity;
- only one of four common-feasible within-model aggregate targets is a
  material win, so the frozen support rule correctly returns Negative.

Each Spearman value ranks only five or six allocator portfolios at one
fold/target, and budget rows share endpoints and candidates. Their average is a
diagnostic of ordering consistency, not an independent-sample confidence
statement. Likewise, the cross-model result covers one unseen model family and
cannot establish broad architecture transfer.

This pattern is a boundary result, not evidence that the heldout failure can be
ignored. The good cross-model result is hypothesis-generating until the layer-0
failure mechanism is prospectively resolved.

## Capacity And Hardware Boundary

The sampled exact streams set a modest ideal stored-state opportunity:

| Model | Shape-reweighted sampled exact rate | Payload reduction vs 1.58 |
|---|---:|---:|
| BitNet 3B | `1.506598 bpw` | `4.65%` |
| BitNet large | `1.574341 bpw` | `0.36%` |

Applying TOM's reported `58%` ROM-area fraction and assuming free decoding plus
linear bit-to-area scaling gives only illustrative upper bounds of `2.69%` and
`0.21%` total die area. These are not local PPA and are optimistic by
construction. Local mapped evidence is also Mixed: Signed CSE worsens mean crop
area by `3.60%-5.56%`, while five selected V4 exact-route crops span
`-17.94%` to `+17.30%` area reduction.

Therefore exact entropy reduction alone is unlikely to be the transformative
hardware result. The larger systems hypothesis is that specialization can
remove runtime movement and change dataflow even when model identity still
occupies ROM cells, masks, gates, or wires. That hypothesis needs a
source-matched physical comparison; bits per weight cannot establish it.

## What Is Closed

Do not spend the next cycle on:

- another global shared logic decoder;
- broader exact COPY/NEG or K-way exact fusion without a new revival signal;
- VQ plus exact residual as a general lossless codec;
- direct hardwire presented as the algorithmic novelty;
- blind conditional entropy models whose gain is reproduced by matched nulls;
- a universal static `source score x sensitivity scalar` allocation rule;
- conversion of bpw or structural term count into chip area.

These routes remain useful as baselines or backends, but not as the central
research contribution.

## Prior-Art Boundary

Sensitivity-aware allocation alone overlaps
[HAWQ-V2](https://arxiv.org/abs/1911.03852) and
[BAQ](https://arxiv.org/abs/2506.05664). Hessian/input-aware vector
quantization overlaps [GPTVQ](https://arxiv.org/abs/2402.15319) and
[AQLM](https://arxiv.org/abs/2401.06118). Quantizer-specific rate-distortion
curves are explicit in [RateQuant](https://arxiv.org/abs/2605.06675), while
[MixQuant](https://arxiv.org/abs/2607.23047) already demonstrates that upstream
precision can change downstream sensitivity. Learned task-aware weight codecs
are explored by [Neural Weight Compression](https://arxiv.org/abs/2510.11234),
and fixed ternary ROM/topology is covered by
[TOM](https://arxiv.org/abs/2602.20662) and earlier ternary unrolling work.

The defensible differentiation is therefore the full falsifiable chain:

```text
native ternary conditional source curve
  + context-conditional functional equivalence
  + complete executable representation rate
  -> heldout representation decision
  -> common-boundary stream/ROM/topology lowering.
```

Without transferred decisions and common-boundary physical evidence, this is a
framework hypothesis rather than a demonstrated innovation.

## One Next Scientific Action

Run a **predeclared context-stability gate**, not a new codec sweep. Reuse the
same representation candidates. Restrict estimator development to the existing
calibration and selection sequence blocks; the previously evaluated heldout
blocks may not become tuning data. Freeze sequence-block resampling and the
confidence-aware ranking rule, then hash newly collected C4 sequence blocks as
an untouched final test. This distinguishes finite-sample ranking instability
from a genuine failure of the local diagonal decomposition without expanding
the codec search space.

- If confidence-aware calibration predicts layer 0 while retaining the later
  layers and unseen model, advance one frozen allocation to full-model PPL.
- If selection remains context-dependent or unstable, reject local CFRD as a
  transferable allocator and move the scientific emphasis to explicit
  interaction-aware task equivalence.

This proposed gate does not replace the currently accepted control-plane gate
or change portfolio priority without researcher approval.

## Success Definition

The mainline becomes a demonstrated contribution only when all three hold:

1. A frozen CFRD estimator predicts representation choices on unseen
   layers/models and passes end-to-end quality.
2. At least two representation families own meaningful Pareto regions under
   the same physical service, process, timing, and dataflow boundary.
3. A heldout compiler chooses those regions with bounded regret and preserves
   source, stream, functional, RTL, and EDA identity closure.

That is a coherent research program. Another isolated codec, entropy prior, or
gate rewrite is not.
