# Topic Brief

## Working Title

**What Survives Ternarization? Row-Conditioned, Projection-Adaptive Coding for Native BitNet Weights**

## Research Question

After a language model has already been trained with native ternary weights,
which information remains useful for exact storage and which approximation
directions remain tolerable at the model level? Can those two signals support a
single codec that selects exact or lossy representations per layer/projection
under complete executable-rate accounting?

## Proposed Method

The working method name is **RC-PATC**: Row-Conditioned,
Projection-Adaptive Ternary Codec. It has three separable stages:

1. an exact row-aware ternary stream used as the fail-closed default;
2. task-aware ternary PQ candidates whose index streams may be entropy coded
   with a source-only row-composition context;
3. a layer/projection router that enables a lossy candidate only after an
   untouched model-quality gate, otherwise retaining the exact stream.

The current implementation verifies the exact and lossy components and a
fixed-index row-conditioned recoding. Cross-layer mode allocation, a unified
container, and fused execution remain planned submission gates.

## Central Evidence

- Full layer-0 Q/K/V exact enumerative coding reaches `1.263964 bpw`; a
  16-table row-cluster rANS stream reaches `1.280073 bpw` and round-trips.
- Across four layers, all 12 Q/K/V endpoints obtain a positive complete-stream
  saving from row-conditioned recoding; aggregate Q/K/V saving is
  `0.099603 bpw` (`8.94%`).
- Across all seven projection families, projection-adaptive use of that prior
  saves `0.024695 bpw` (`2.14%`).
- Per-row shuffle retains almost all of the contextual-rate gain: the real
  result exceeds its per-row-shuffle q95 by only `0.004256 bpw`, below the
  frozen `0.03 bpw` attribution gate. The defensible source signal is row-wise
  ternary composition, not within-row order.
- Exact-codec shuffle and higher-order controls support the same interpretation
  only on deterministic `64x3200` Q/K/V crops; full-projection exact null
  controls have not yet been run.
- At the full layer-0 projection scope, V-only task-aware PQ at `1.093246 bpw`
  passes a frozen 1% PPL gate (`+0.587%` WikiText-2, `+0.273%` C4); Q-only,
  K-only fail their 1% gate, and joint QKV fails its frozen 3% gate.
- Combining the already verified Q/K exact row-cluster streams with the
  verified V lossy stream gives a supported layer-0 calculation of
  `1.218991 bpw` (exactly `1.218990625`) with the V-only PPL deltas. This is not yet a unified stream or
  a full-model multi-layer result.

## Relation to BiSCo-LLM

BiSCo-LLM maps real-valued chunks to binary spherical codes and amortizes
compact neural decoders across module categories. RC-PATC starts from weights
whose magnitude alphabet has already collapsed to three values. Its central
problem is therefore not removing an explicit real-valued codebook, but
separating exact row-composition information from projection-specific
functional tolerance. BiSCo motivates residual capacity, category sensitivity,
real-size accounting, and mixed-rate allocation; it does not supply evidence
for a native-ternary row-conditioned codec.

## Novelty Boundary

The following are established and are not claimed as new:

- context-adaptive entropy coding;
- ECVQ, conditional ECVQ, and entropy-constrained product VQ;
- task/Hessian-aware LLM vector quantization;
- binary spherical quantization and codebook-free neural decoders;
- mixed precision, protected channels, sparse residuals, and direct hardwiring.

The potentially publishable contribution is the BitNet-specific combination
of null-controlled information attribution, a row-composition side latent,
projection-adaptive exact fallback, executable stream accounting, and a
fail-closed model-quality protocol.

## Audience and Venue

- Audience: model-compression, information-theory, MLSys, and low-bit LLM
  deployment researchers.
- Working venue: MLSys-style empirical systems paper; IEEEtran is retained as a
  portable preprint scaffold until a final venue is selected.
- Target length: 8-10 pages plus references and an artifact appendix.

## Non-Claims

- No claim that row-conditioned entropy coding is a new principle.
- No claim that fixed-index recoding improves perplexity.
- No cross-model numerical superiority claim over BiSCo-LLM.
- No inference or practical load-time acceleration claim from the Python
  decoder.
- No full-model mixed-allocation result until the cross-layer gate is run.
- No area, power, timing, or compression claim from hardwired RTL in this paper.

## Evidence Date

Evidence and literature are frozen for this draft as of 2026-08-07.
