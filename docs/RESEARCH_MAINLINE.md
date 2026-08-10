# BitNet Ternary Weight Research Mainline

> **Track contract, not the latest project decision.** This document preserves
> the exact-storage, lossy-codec, and hardwire track boundaries established
> before the later transfer gates. The accepted project-level mainline is now
> [Information-to-Topology](INFORMATION_TO_TOPOLOGY_MAINLINE.md), refined by
> the [Source-Function transfer decision](SOURCE_FUNCTION_MAINLINE_DECISION.md).

## 1. Positioning

This repository now treats three questions as orthogonal research tracks:

1. **Exact storage:** how many complete executable bits are required to recover
   every ternary weight exactly?
2. **Task-aware lossy coding:** how little complete storage can preserve a
   declared task-quality target?
3. **Fixed-model hardwired compute:** what system benefit follows when fixed
   ternary weights become circuit topology instead of runtime memory state?

A positive result on one track is not evidence for another. In particular,
lossless entropy rate is not hardwired area, layer-output NMSE is not full-model
quality, and a structural RTL proxy is not standard-cell PPA.

## 2. Current Decision

| Track | Best current evidence | Verdict | Next release gate |
|---|---|---|---|
| Exact storage | Full layer-0 Q/K/V enumerative rates of `1.283430`, `1.248009`, and `1.260454 bpw`; row-cluster K=16 is within about `0.016 bpw` | Positive | Implement compiled GPU/CPU rANS or tANS and fused consumption |
| Task-aware lossy codec | Full-projection PPL: V-only passes; Q-only, K-only, and joint QKV fail the frozen gate | Mixed / projection-specific | Expand V only across layers with untouched evaluation data |
| Fixed-model hardwired compute | Bit-exact RTL flow; broad COPY/NEG reuse Negative; Signed CSE and mapped wins Local/Mixed | Functional PASS, system benefit unresolved | Compare a declared fixed-model compute boundary including weight-memory traffic and mapped implementation cost |

There is therefore no single aggregate GO/NO-GO. Each track has a different
objective, artifact, and acceptance gate.

## 3. Track A: Exact Storage Baseline

### Question and anchor

Exact storage requires a self-contained stream whose decoder reconstructs the
original ternary matrix and verifies its full source digest. The nominal
equiprobable ternary rate

```text
log2(3) = 1.5849625 bits/weight
```

is only a raw source reference. The fair baseline is the smallest complete
executable same-source stream, including probability models, framing, states,
padding, headers, and integrity fields.

For the full layer-0 Q/K/V `3200x3200` tensors, per-row enumerative coding is
the best measured exact-storage anchor at `1.283430`, `1.248009`, and
`1.260454 bpw`. Row-cluster K=16 reaches `1.299523`, `1.264202`, and
`1.276494 bpw`. This is a near-bound result for the declared row-exchangeable
model class, not a universal shortest-code proof.

### Information source

Per-row and zero-mask/sign shuffles preserve the measured row-aware rate, while
matched-global shuffling removes `0.220-0.331 bpw`. Order-1 and order-2 context
models do not beat order 0. The dominant measured exact-storage signal is
therefore **row-wise ternary-distribution heterogeneity**, not long horizontal
weight grammar.

### Storage winner versus deployment candidate

- **Rate diagnostic:** per-row enumerative coding.
- **Deployment candidate:** row-cluster rANS/tANS, currently led by the
  full-projection 16-table rANS result at `1.299523`, `1.264202`, and
  `1.276494 bpw` for Q/K/V. The lower `1.275625`, `1.185273`, and
  `1.201055 bpw` values belong only to the earlier 64-row crop study.

The Python deployment baseline measures row-cluster decode at about
`0.00283 Gtrit/s`, a 64 KiB minimum symbol LUT, and `0.010003 bpw` for an
optional O(1) row-offset index. This is not deployable throughput. The choice
remains open until a compiled CPU/GPU rANS or tANS implementation and fused
consumption are measured.

## 4. Track B: Task-Aware Lossy Codec

### Target objective

The intended complete-rate objective is

```text
minimize  D_task
        + lambda_i * R_actual_index
        + lambda_s * R_actual_sparse
        + lambda_c * R_codebook.
```

All rate terms must refer to decodable physical representations. A minus sign
would reward larger streams and is therefore incorrect for this minimization
form. Equivalent constrained forms may minimize rate subject to a quality
target or minimize distortion subject to a rate budget.

`D_task` must be calibrated without evaluation leakage and selected on a split
disjoint from final testing. Full-model PPL or downstream quality is a separate
gate after layer-level selection.

### What V2 implements

The current executable V2 implements:

- calibration-only block covariance and Fisher-style row importance;
- ECVQ assignment with the explicit occupancy proxy
  `lambda_i[-log2 p(i)]`;
- exact four-trit ternary centroid updates over all `3^4=81` candidates;
- transmitted per-component histograms and executable static rANS indices;
- benefit-per-bit ranked sparse corrections with physical Rice-coded streams;
- complete codebook, model, correction, framing, padding, and digest accounting;
- selection-only operating-point choice followed by final-test evaluation.

It does **not** place the physical rANS byte count directly inside ECVQ or solve
all three rate penalties jointly inside one optimizer. Codebook size, entropy
multiplier, and sparse-prefix budget are swept as discrete candidates, and
final choice uses measured complete rate. Thus V2 is a valid feasible frontier
and an empirical upper bound on required rate, not a global optimum of the
target objective.

### Current boundary

The full-projection transfer uses converged `K=32` ECVQ fits and executable
rANS streams. Density-scaled sparse prefixes worsen selection NMSE and are
rejected. At `1.037651 / 1.085555 / 1.093246 bpw`, Q/K/V-only relative PPL
increases are respectively `2.93-4.48%`, `1.61-2.51%`, and `0.27-0.59%` across
the two frozen datasets. V-only passes; Q, K, and joint QKV fail. The route is
therefore projection-specific, and only V advances under a new untouched gate.
The release rerun is fail-closed to selected-row, stream, checkpoint, dtype,
dataset, token-sequence, and scenario identities and reproduced the initial PPL
table exactly.

## 5. Track C: Fixed-Model Hardwired Compute

This track changes implementation form rather than claiming a smaller runtime
weight bitstream:

```text
fixed ternary weight
  -> compile-time add / subtract / skip topology
  -> constant propagation and zero-path elimination
  -> optional exact add/sub expression sharing
  -> no runtime scalar-weight read
```

The valid opportunities are:

- constant propagation and dead-logic removal;
- zero-term elimination;
- add/subtract network restructuring;
- exact COPY/NEG pair fusion or Signed CSE when mapped evidence supports it;
- removal of scalar-weight SRAM/ROM access at a declared system boundary.

The valid outputs are bit-exact equivalence, generated synthesizable RTL,
mapped cells/area/path under a named library and constraint, and eventually a
system comparison that includes weight-memory traffic. Source term count and
Yosys generic cells remain proxies. They cannot establish area, power, timing,
or energy improvement by themselves.

Current evidence validates the functional flow. Broad exact COPY/NEG reuse is
Negative; Signed CSE and synthesis-calibrated exact routes are Local/Mixed.
No result establishes a whole-layer or post-layout system benefit, and this
track no longer uses `1.58 bpw` as its success criterion.

## 6. Routing Policy

Use the tracks independently:

| Requirement | Primary route | Required comparison |
|---|---|---|
| Exact portable checkpoint | Per-row enumerative or row-cluster entropy coding | Best complete same-source `D=0` stream |
| Lower model representation rate with tolerated error | Entropy-constrained task-aware VQ/PQ plus sparse correction | Equal complete rate and disjoint quality evaluation |
| Fixed deployed model with no scalar-weight reads | Direct hardwire with synthesis-gated exact sharing | Same arithmetic boundary plus memory/system accounting |

An adaptive system may combine them, but accounting remains explicit: a
runtime-coded region pays its decoder and stream; a hardwired region pays its
circuit; a direct fallback pays its own implementation cost.

## 7. Immediate Roadmap

1. Implement a compiled row-cluster rANS/tANS decoder and measure rate, GB/s,
   random access, table/scratch memory, and fused consumption separately.
2. Expand only the passing V projection across layers using a new untouched
   quality set; do not retune Q/K on the completed PPL sequences.
3. Replace singleton-ranked sparse prefixes with an interaction-aware method
   only if a new selection protocol justifies the added search.
4. Evaluate hardwired compute as a tiled system experiment against entropy
   decode plus the same accumulator and runtime-memory boundary.
5. Require mapped and eventually placed/routed evidence before any hardwired
   area, power, timing, or energy claim.

Stop expanding a route when its own gate fails. In particular, do not use a
hardwired local win to justify a lossy-codec claim, or a low storage rate to
claim hardware PPA.

## 8. Central Finding

The strongest current interpretation is:

> BitNet ternary weights expose more usable information through row-wise
> statistical heterogeneity and task-distortion anisotropy than through long
> exact logical patterns. Exact hardwiring may still improve how a fixed model
> is implemented, but substantial representation-rate reduction should pursue
> entropy-constrained task-aware VQ/PQ rather than a larger exact differential
> logic decoder.

## 9. Evidence

- [Exact entropy boundaries](LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md)
- [Unified codec protocol](UNIFIED_ENTROPY_RATE_DISTORTION_PROTOCOL.md)
- [Entropy-constrained task-PQ method](ENTROPY_CONSTRAINED_TASK_PQ.md)
- [Exact hardwire and Signed CSE results](RESULTS.md)
- [Hardwired synthesis interpretation](SYNTHESIS_ANALYSIS.md)
- [Consolidated methods and results](../CURRENT_METHODS_AND_RESULTS.md)
- [Lossless executable report](../results/lossless_entropy_boundaries_v3/LOSSLESS_ENTROPY_CODEC_REPORT.md)
- [Entropy-task-PQ V2 report](../results/entropy_constrained_task_pq_v2_20260730/ENTROPY_TASK_PQ_REPORT.md)
- [Entropy-task-PQ V2 rereview](../reviews/entropy_task_pq_rereview.md)
- [Full-projection mainline validation](../results/mainline_full_projection_v1/MAINLINE_FULL_PROJECTION_REPORT.md)
- [Research-mainline initial review](../reviews/research_mainline_review.md)
- [Research-mainline narrow rereview](../reviews/research_mainline_rereview.md)
