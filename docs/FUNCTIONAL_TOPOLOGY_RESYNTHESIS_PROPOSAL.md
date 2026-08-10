# Functional Topology Resynthesis for Native Ternary Models

Status: **PROPOSED MAINLINE REFINEMENT, NOT YET ACCEPTED**

Date: 2026-08-10

This proposal does not supersede the accepted
[Information-to-Topology decision](../.research-control/docs/decisions/RDR-0001-adopt-information-to-topology-mainline.md).
Changing the protected project mainline requires the researcher's explicit
acceptance and a new decision record.

## One-Sentence Thesis

Do not keep trying to encode a random-looking ternary checkpoint exactly.
Search its task-equivalent ternary neighborhood for a representative that maps
to cheaper fixed logic or ROM, then deploy that representative directly with
no runtime codebook, decoder, or exact residual.

## The Core Insight

The experiments reveal an asymmetry:

```text
the exact checkpoint is weakly structured as a long coordinate sequence,
but the function is not equally sensitive to every ternary perturbation.
```

Exact shared decoders, long COPY/NEG motifs, and exact VQ residuals therefore
attack the wrong object. They try to recover one particular parameterization
`W`. Deployment only requires a model inside an accepted task-quality
equivalence set. The research object should be that set, not the original byte
string.

For a native ternary layer `W`, define

```text
E_epsilon(W) = {
  W_tilde in {-1,0,+1}^{M x N} :
  D_task(f_W_tilde, f_W) <= epsilon
}.
```

For a frozen physical service and EDA contract `S`, define functional-topology
slack as

```text
FTS_epsilon(W; S)
  = C_S(W)
  - min_{W_tilde in E_epsilon(W)} C_S(W_tilde).
```

With several physical objectives, the subtraction is replaced by Pareto
dominance under a fixed timing or throughput guard. `C_S` must be a measured
mapped cost, or a prospectively validated surrogate that falls back to real
synthesis when uncertain. It is not bits/weight, nonzero-term count, or a
generic-cell proxy.

The primary scientific question becomes:

> Does a native ternary BitNet checkpoint have material, transferable
> functional-topology slack under an end-to-end quality guard?

## Why The Existing Evidence Points Here

| Existing result | Consequence for this proposal |
|---|---|
| Per-row enumerative coding is strong, but shape-reweighted exact rates are `1.506598 bpw` for 3B and `1.574341 bpw` for large | Exact source coding is useful for storage, but its full-model hardware opportunity is modest and cannot establish PPA. |
| Per-row shuffles retain nearly all row-aware coding gain; order-1/2 contexts do not beat order 0 | More coordinate grammar or another context model is unlikely to be the central insight. |
| Exact VQ/PQ residual wins `0/1365` against the best same-source lossless codec | Approximate structure becomes expensive again when the original checkpoint must be reconstructed. Do not require reconstruction. |
| Shared logic decoding is aggregate Negative; exact COPY/NEG decays with segment length | A near-random checkpoint should not be expected to contain enough global exact motifs. Induce useful structure instead of discovering it. |
| V-only task-PQ passes the frozen two-corpus PPL gate while Q, K, and joint QKV fail | Nonzero functional slack exists, but it is projection- and context-dependent. A universal perturbation rule is not credible. |
| Source-Function ranking is strong, but the static allocator fails its within-model transfer rule | Sensitivity is informative, but a static scalar score is insufficient. End-to-end quality and uncertainty-aware selection are required. |
| Signed CSE and V4 mapped deltas range from clear wins to clear losses, while structural proxies fail to predict them | The physical objective must include actual synthesis under a common boundary. |
| Direct hardwired RTL is exact and TOM-style logic ROM is physically plausible | A resynthesized ternary representative has a real fixed-model lowering target and needs no runtime weight decoder. |

These results do not yet prove positive slack. They identify the strongest
remaining candidate with both a measured source of freedom and a direct path
to a system endpoint. Functional-topology slack is a deployment quantity under
the declared contract `S`, not a Shannon entropy or universal circuit lower
bound.

The bounded gate cannot evaluate the global minimum above. Let `S_B` be the
complete service contract `S` instantiated with a preregistered physical bank
panel `B`. For a frozen finite search procedure `A`, the gate instead measures
the observable lower bound

```text
FTS_hat_epsilon(W; S_B, A)
  = C_S_B(W)
  - min_{W_tilde in A(W) intersection E_epsilon(W)} C_S_B(W_tilde).
```

Because `A(W)` is only a subset of the full task-equivalence set,
`FTS_hat(W; S_B, A) <= FTS(W; S_B)`. A positive transferable
`FTS_hat` establishes an existence result for this search. A null result only
rejects procedure `A` under its declared budget; it does not prove that the
global minimum, or `FTS` under another physical boundary, is zero.

## What Changes Conceptually

Previous exact route:

```text
W -> compact predictor/code -> exact residual -> reconstruct W -> compute
```

Proposed route:

```text
W + calibration/task guard + mapped cost
  -> choose W_tilde in the ternary task-equivalence set
  -> synthesize W_tilde directly as fixed ROM/topology
  -> no residual and no runtime decoder
```

Candidate transformations may zero low-sensitivity trits, snap segments toward
COPY/NEG relations, or create synthesis-friendly repeated expressions. Those
are search moves, not separate novelty claims. The contribution succeeds only
if the resulting representative passes untouched model-quality evaluation and
improves real mapped cost over fair baselines.

## Prior-Art Boundary

- [GPTVQ](https://arxiv.org/abs/2402.15319),
  [AQLM](https://arxiv.org/abs/2401.06118), and related Hessian-aware methods
  search task-tolerable weight approximations, but optimize a quantized
  representation and its runtime consumption rather than a directly mapped
  fixed ternary topology.
- [Neural Weight Compression](https://arxiv.org/abs/2510.11234) learns a
  task-aware entropy-coded weight codec. It supports the importance of
  functional distortion, but still emits a representation to decode.
- [Unrolling Ternary Neural Networks](https://arxiv.org/abs/1909.04509) and
  [TOM](https://arxiv.org/abs/2602.20662) establish fixed-weight ternary
  unrolling and logic-ROM lowering, but map the supplied checkpoint rather than
  search its task-equivalent ternary class for lower mapped cost.
- [NullaNet](https://arxiv.org/abs/1807.08716),
  [LogicNets](https://arxiv.org/abs/2004.03021), and later LUT-aware training
  co-design networks for Boolean/LUT hardware. They make a broad claim of
  hardware-aware training prior art and prevent us from claiming that idea.
- [KronQ](https://arxiv.org/abs/2607.07964) makes joint activation/gradient
  curvature and inter-layer sensitivity allocation explicit prior art, while
  [HGQ-LUT](https://arxiv.org/abs/2604.22293) makes LUT-resource-aware training
  with a hardware surrogate explicit prior art. The proposal cannot claim a
  Hessian metric or a hardware-aware loss as its contribution.

The candidate differentiator is therefore narrow:

```text
post-training native ternary LLM
  + task-equivalent discrete resynthesis
  + direct fixed-model standard-cell ROM/topology
  + synthesis-in-the-loop cost
  + untouched full-model quality and transfer.
```

Novelty is not established by this formulation alone. It requires an
independent search and a positive transfer result. A one-tile proxy win would
be incremental and insufficient.

## One Decision Gate: Does Functional-Topology Slack Exist?

Before building a large optimizer, run one bounded oracle-style existence
test. It should replace, not join, a growing portfolio of codec experiments.

### Frozen scope

- Develop only on `bitnet_b1_58-3B` `layer0_v_proj`, the projection for which
  the prior full-projection replacement passed the frozen PPL gate.
- After freezing the search, edit budget, and selection rule, open
  `layer20_v_proj` as the first unseen confirmation endpoint and
  `layer25_v_proj` as the second unseen endpoint.
- Apply the same frozen procedure to `layer20_k_proj` as the predeclared
  sensitivity control. It cannot substitute for either V confirmation.
- Keep weights ternary throughout; no residual, codebook, runtime decoder, or
  architecture change.
- Permit only calibration-selected discrete trit edits in the first gate. Do
  not fine-tune other weights, scales, activations, adapters, or architecture.
- Compare source-hashed original and modified full projections for quality.

### Frozen physical service

- The sole synthesis unit is a pure-combinational `16 x 64` fixed ternary
  dot-product bank implementing `y = W_tile x`, with flat packed ports,
  `XW=8`, `ACCW=32`, balanced accumulator trees, and no runtime weight port.
- Each endpoint has exactly two SHA256-derived panels fixed before search; each
  panel contains 12 disjoint bank coordinates. A panel wrapper exposes the 12
  banks as independent lanes without sharing logic across banks.
- The only physical baseline is the original-weight Direct topology from the
  existing unified RTL contract. Every modified design uses the same ports,
  hierarchy, arithmetic, and panel coordinates.
- Design Compiler uses SCC28 TT, 0.8 V, 25 C, `compile_ultra`, a 5 ns virtual
  clock, zero I/O delay, and the same drive, load, flattening, and file-list
  policy. The source list contains only the selected top.
- Area is summed across the two panels for an endpoint. Timing passes only when
  every panel meets the 5 ns constraint; no panel may be dropped or replaced.

### Baselines

1. Original Direct hardwire under the frozen `16 x 64` bank contract.
2. Sensitivity-only zeroing/snapping at matched perturbation count.
3. Topology-only moves without task sensitivity.
4. Matched random ternary perturbations.
5. Joint task-aware, synthesis-aware resynthesis.

### Primary endpoint and guards

- Primary endpoint: mapped area at a fixed timing/throughput target.
- Hard quality guard: at most `1%` relative PPL increase on both frozen
  corpora, followed by a genuinely untouched confirmation set.
- Correctness guard: generated RTL must be bit-exact to `W_tilde`; quality is
  compared with the original model, not confused with RTL equivalence to `W`.
- Material positive rule: at least `5%` mapped-area reduction with timing met
  on `layer20_v_proj`, and a positive mapped-area direction with timing met on
  `layer25_v_proj`. Both must pass the quality guard.
- Cost cap: the four non-original methods are paired with Direct for two panels
  at each of four endpoints, giving exactly 32 final Design Compiler
  candidate/baseline pairs after a frozen open-source prefilter. No adaptive
  expansion is allowed after opening either unseen V endpoint.

### Outcome mapping

- `PASS`: material mapped improvement transfers under the quality guard.
  Promote Functional Topology Resynthesis to the mainline algorithmic core.
- `BOUNDARY`: only V or isolated regions improve. Narrow to an adaptive
  projection/region backend; do not claim a universal compiler.
- `NULL/ADVERSE`: the synthesis-aware candidates do not beat sensitivity-only
  or original topology. Reject frozen procedure `A` as the core; do not infer
  that global `FTS` is zero. Retain Direct hardwire as a systems baseline.
- `INVALID`: identity, quality isolation, or common EDA boundary fails. Repair
  once within the fixed cap without updating scientific belief.

## What This Mainline Is Not

- not another entropy model, PQ variant, or mixed-precision allocator;
- not exact compression below `1.58 bpw`;
- not a claim that the original random-looking matrix has hidden exact motifs;
- not proxy-only hardware optimization;
- not a claim that zero runtime weight bytes mean zero physical model cost;
- not an area, power, or timing claim before common-boundary mapped evidence.

## Proposed Decision

Keep **Information-to-Topology** as the broad system frame, but replace its
diffuse algorithm portfolio with one candidate core:

> **Functional Topology Resynthesis:** optimize the physical representative of
> a ternary model's task-equivalence class rather than the exact representation
> of its original checkpoint.

If accepted, the current exact-topology transfer protocol should be retained as
the immutable baseline tranche and the next active protocol should test only
the existence of functional-topology slack. Context-prior, new-codec, K-way
fusion, and generic allocator work remain parked.
