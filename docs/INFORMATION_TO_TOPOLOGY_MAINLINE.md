# From Information to Topology: Main Research Line

## Executive thesis

The project should no longer ask whether one more codec or one more exact reuse
rule can compress BitNet weights. The stronger question is:

> What is the least costly physical realization of a fixed ternary model after
> every removable source uncertainty and every task-tolerable error direction
> has been accounted for?

The central empirical signal is asymmetric:

- in coordinate order, native ternary weights have little broad exact grammar;
- as a source, they retain strong row-composition heterogeneity;
- as a function, their error sensitivity is strongly projection-dependent;
- as a circuit, exact reuse is local and synthesis-dependent.

This motivates a single mainline:

```text
Conditional-Exchangeability Model x Functional Anisotropy
  -> representation contract
  -> Information-to-Topology lowering
```

RC-PATC is one prototype of the first arrow. Direct hardwire, logic ROM, an
entropy stream, and a codebook engine are alternative implementations of the
second. None is the research core by itself.

## 1. Why this is not another incremental codec

Most prior attempts optimize one object:

| Attempt | Object optimized | What it cannot establish |
|---|---|---|
| Entropy coding | exact checkpoint/runtime bits | mapped hardware benefit |
| VQ/PQ | rate-distortion | exact recovery or fixed-topology cost |
| COPY/NEG and CSE | arithmetic expression count | source entropy or PPA |
| Direct hardwire | runtime weight traffic | minimum circuit or system cost |
| Logic ROM | ROM density/bandwidth | task-equivalent representation limit |

The new unit of reasoning is an equivalence class under a declared deployment
contract. Two weights may be indistinguishable because the source model treats
their order as exchangeable, because the task tolerates their difference, or
because two netlists compute the same linear map. These are different
equivalences and must be applied in the correct order.

## 2. Four non-equivalent complexity domains

For `W in {-1,0,+1}^{M x N}`, define four quantities.

### 2.1 Exact source description

For row `r` with exact transmitted counts `(n_r-, n_r0, n_r+)`, the
row-type-class model gives

```text
L(W,C)
  = L(C)
  + sum_r log2(N! / (n_r-! n_r0! n_r+!)).
```

Here `L(W | C)` is the multinomial sum alone. A clustered or approximate row
model instead pays its measured cross-entropy, model, and framing cost; it does
not inherit the exact multinomial expression. Current order/shuffle attribution
supports row exchangeability only on deterministic crops, so conditional
exchangeability remains a tested coding model rather than an established law
of every BitNet layer. This coding quantity says nothing about gates or wires.

### 2.2 Task-preserving description

Let `Delta_task` be a frozen full-model metric. The operational target is

```text
R_task(epsilon)
  = min_z L_complete(z)
    subject to Delta_task(f_decode(z), f_W) <= epsilon.
```

Activation/Hessian/Fisher structure makes this ball anisotropic. A direction
with large weight MSE can be harmless while a small error in Q or K can be
catastrophic. Current V-only versus Q/K evidence demonstrates this boundary.

### 2.3 Exact arithmetic-circuit complexity

Let `C_+-(W)` be the smallest fan-in-two signed add/sub straight-line program
that computes `Wx` under a fixed integer-width contract. Direct hardwire gives
an upper bound near the nonzero-term count; Signed CSE supplies another upper
bound. Neither proves optimality.

The exact minimum is computationally difficult. The shortest linear
straight-line-program problem is NP-hard over `GF(2)` in the cited restricted
setting; that result motivates caution but is not a hardness proof for the
signed mathematical-integer grammar used here. A counting argument does show
why random-looking dense matrices cannot
generically collapse to tiny circuits: circuits of `s` gates and `N` inputs
have at most roughly

```text
2^[s(1 + 2 log2(N+s)) + M log2(N+s)]
```

descriptions, with an additional `log2(s+1)` term covering all sizes up to
`s`. Covering all `3^(MN)` ternary matrices therefore requires
`s = Omega(MN / log(M+N))` for almost all matrices in this restricted grammar.
This is not an instance-specific lower bound for BitNet, but it explains why
global exact motif searches can fail without implying implementation failure.

### 2.4 Physical topology and dataflow complexity

For deployment contract `S`, the target is a Pareto set rather than one unit:

```text
P_S(W, epsilon) = ParetoMin [
  die area, critical delay, energy/token, runtime bandwidth,
  model-specific mask/RTL payload, NRE, update latency
]
```

subject to exact arithmetic or the frozen task-quality constraint. Runtime
weight traffic is only one term. Activation distribution, reduction trees, KV
state, adapters, control, pipeline registers, test/repair, routing, and yield
remain present when scalar weight reads disappear.

## 3. The information conservation view

A fixed model cannot obtain a free zero-bit representation. Its identity must
appear somewhere:

```text
portable stream -> ROM contents -> RTL constants -> mask/via pattern
                -> placed cells and wires
```

Hardwiring can still be highly valuable because access energy and bandwidth
are changed. The claim is **movement elimination and specialization**, not an
exception to source information limits. For a particular fixed matrix, the
absolute shortest description is related to Kolmogorov complexity and is not
computable in general. Likewise, globally minimum physical implementation is
technology-, constraint-, and tool-dependent. A responsible project therefore
reports lower/upper bounds and measured gaps rather than a fictional universal
optimum.

## 4. What the current evidence already says

| Domain | Strongest current result | Scope-safe verdict |
|---|---|---|
| Exact source | full layer-0 Q/K/V aggregate enumerative `1.263964 bpw`; row-cluster rANS `1.280073 bpw` | strong within the declared row-exchangeable class |
| Source attribution | row-preserving shuffles retain the gain; matched-global shuffling removes `0.220-0.331 bpw` in the controlled crop study | row composition, not sequential grammar |
| Functional | V-only ETPQ passes frozen PPL; Q, K, joint QKV fail | real but projection-specific anisotropy |
| Exact residual VQ/PQ | `0/1365` beats the best same-source lossless codec | closed as a general exact route |
| COPY/NEG | broad incidence does not translate into broad term or mapped gain | negative as a global principle |
| Signed CSE | source proxy positive; mapped area positive in only `1/18`, delay positive in `15/18` tested points | local/mixed, timing-oriented candidate |
| Direct hardwire | Python/RTL equivalence and synthesis closure pass | functional baseline; full-system benefit unresolved |

The conclusion is not that BitNet weights are incompressible. It is that their
useful redundancy is concentrated in **conditional statistics and functional
tolerance**, while exact algebraic redundancy is mostly local.

## 5. Taalas: what it contributes and what remains opaque

Taalas publicly describes a model-specialized chip that merges storage and
compute, hardwires Llama 3.1 8B, keeps configurability for context and LoRA,
and reports `17K tokens/s/user`. Its product page lists TSMC 6 nm, `815 mm^2`,
and `53B` transistors. These are important system demonstrations of the value
of removing the conventional memory/compute boundary.

A public secondary report describes a mask-ROM recall fabric and a claim that
one transistor can represent four parameter bits while participating in
multiplication. No public transistor schematic, mask organization, compiler,
or source-matched PPA breakdown was found. That claim is therefore an opaque
proprietary implementation assertion, not a reproducible primitive or a
theoretical baseline.

The defensible lesson is architectural:

- model identity is paid in model-specific masks/topology;
- runtime weight movement can be almost eliminated;
- dataflow specialization can dominate local gate-count savings;
- LoRA/KV/state remain programmable memory objects;
- model lifetime, volume, NRE, and update cadence are first-class costs.

Sources: [Taalas technical post](https://taalas.com/the-path-to-ubiquitous-ai/),
[Taalas product page](https://taalas.com/products/),
[EE Times secondary report](https://www.eetimes.com/taalas-specializes-to-extremes-for-extraordinary-token-speed/).

## 6. Closest reproducible prior work

| Work | Relevance | Boundary for this project |
|---|---|---|
| [TOM](https://arxiv.org/abs/2602.20662) | dual-rail ternary standard-cell ROM, zero-bit elimination, EDA CSE, distributed ROM/SRAM compute | closest public synthesis/P&R logic-ROM baseline; local reproduction is pending and its evidence is not Taalas silicon |
| [Unrolling TNN](https://arxiv.org/abs/1909.04509) | fixed ternary add/sub/skip and customized routing | direct hardwire is prior art |
| [LogicNets](https://arxiv.org/abs/2004.03021) | quantized neurons lowered to truth tables | LUT cost grows exponentially with fan-in; unsuitable as a direct dense-LLM recipe |
| [LUTNet](https://arxiv.org/abs/1910.12625) | learned FPGA LUT operators | requires topology/training co-design and small LUT fan-in |
| [Shortest linear SLP](https://www.nist.gov/publications/shortest-linear-straight-line-program-computing-linear-forms) | formalizes exact linear-expression minimization | proves why a globally optimal CSE compiler is not a realistic LLM-scale oracle |
| [Structured matrix-vector multiplication](https://pmc.ncbi.nlm.nih.gov/articles/PMC6534155/) | links fast MVM to low linear-circuit complexity | supports separating structured transforms from generic matrices |
| [GPTVQ](https://arxiv.org/abs/2402.15319), [AQLM](https://arxiv.org/abs/2401.06118) | task-aware vector/additive quantization | establishes that task-aware VQ itself is not the novelty |

The literature gap to test is not another isolated technique. It is whether a
single source-closed compiler can expose and choose among these representation
domains under the same functional and physical contract.

## 7. Proposed compiler

```text
Stage 0: immutable weight and model-quality identities
Stage 1: source analysis
         row composition, entropy, zero/sign structure, exact controls
Stage 2: functional analysis
         projection/layer sensitivity and frozen acceptable distortion
Stage 3: representation candidates
         exact stream | task-aware codebook | exact fixed contents
Stage 4: topology lowering
         fused decoder | distributed logic ROM | direct/CSE datapath
Stage 5: source closure and quality certificate
Stage 6: common-boundary synthesis/system Pareto selection
```

The compiler must use direct fallback. It may select approximate topology only
after an independent model-quality gate. It may select CSE only after mapped
benefit. The first experiment asks whether multiple routes own Pareto regions;
only then is a sophisticated selector justified.

## 8. The single discriminating next experiment

`EXP-001` first asks a narrower transfer question: do Direct, exact COPYNEG,
and exact Signed CSE retain route diversity on untouched 3B Q/K/V tiles under
one full-vector combinational interface? Addressable ROM and entropy decode are
deferred because their streaming service boundary is not equivalent to this
unrolled datapath. If exact topology diversity survives, a later protocol must
compare those scheduled dataflows with characterized memory and all buffering
charged.

The gate is intentionally hostile to incremental work:

- if Direct is materially undefeated, adaptive exact topology is rejected;
- only transferred material area/delay wins advance to a separate prediction
  and ROM/dataflow gate;
- `EXP-001` alone cannot establish the cross-domain compiler claim.

## 9. Practical and theoretical limit program

The project can approach, but not claim to compute, a universal optimum:

| Limit | Lower anchor | Current upper anchor | Missing gap |
|---|---|---|---|
| Exact source | row-type-class model | executable enumerative/rANS | full-checkpoint replication and deployable decoder |
| Task source | task rate-distortion converse unknown | ETPQ feasible points | full-layer/full-model frontier |
| Exact circuit | generic counting bound only | direct/COPYNEG/CSE RTL | instance lower bound and routed cost |
| Logic ROM | information must be mask/topology encoded | TOM-style synthesis | source-matched local P&R and bank granularity |
| System | service-contract conservation | Taalas/TOM/local DC anchors | unified compute/dataflow and lifetime cost |

This ladder makes the remaining work precise. Exact source coding is close to
its declared model limit. The largest uncertainty is now between arithmetic
circuit upper bounds and physical/system cost, not between two more entropy
engines.

## 10. Claim discipline

Allowed now:

- conditional row composition is a strong exact source signal;
- task tolerance is projection-specific;
- direct fixed ternary RTL is bit-exact and synthesizable;
- exact CSE opportunity is local and synthesis-dependent;
- direct fused topology removes scalar-weight bytes across its declared
  external stream boundary, while addressable logic/mask ROM still performs a
  logical read and pays ROM, decode, routing, and compute cost;

Not allowed now:

- all BitNet redundancy has been compressed;
- hardwired representation is `0 bpw`;
- Taalas's proprietary transistor claim has been reproduced;
- full-layer area, power, or timing improved;
- the proposed cross-domain compiler beats all single representations.

Those last three statements are exactly what the next physical evidence must
resolve.
