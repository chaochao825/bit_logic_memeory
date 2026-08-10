# Outline Contract

## Paper Type

Empirical method/characterization paper with a frozen completion contract. The
current draft may state verified results and supported arithmetic inference; it
must mark cross-layer codec superiority and runtime benefit as planned.

## Primary Narrative

1. Native ternarization removes magnitude precision but does not remove all
   source or functional redundancy.
2. Full-matrix contextual controls and `64x3200` exact-codec controls point to
   row-wise trit composition rather than within-row ordering; full-projection
   exact attribution remains open.
3. Full-projection model evaluation shows that lossy tolerance is
   projection-specific; local NMSE is not a reliable mode selector.
4. RC-PATC uses the row-composition signal to code exact trits/PQ indices and
   uses model-level gates to select exact or lossy mode per unit.
5. The current artifacts establish the components and a layer-0 supported mixed
   point; multi-layer allocation and fused execution are the remaining paper
   closure experiments.

## Section Contract

### 1. Introduction

- Establish the native-ternary setting and the distinction from compressing
  FP16/BF16 weights toward two bits.
- Position BiSCo-LLM as the closest codebook-free reference.
- State C1-C5 only; keep C6 explicitly supported and C7-C8 open.

### 2. Related Work

- Native ternary LLMs and exact entropy coding.
- Task-aware VQ and entropy-constrained VQ.
- Lookup-free spherical coding and neural weight codecs.
- Runtime/fused codebook consumers.
- No novelty claim for ANS, conditional ECVQ, mixed precision, or hardwiring.

### 3. Problem Formulation

- Define exact source rate and functional distortion separately.
- Define complete physical rate.
- Define row class and mutual information.
- Define per-unit exact/lossy mode selection with a non-additive quality gate.

### 4. RC-PATC

- Exact row-aware fallback.
- Task-aware ternary PQ.
- Fixed-index row-conditioned recoding (implemented).
- Conditional assignment (planned ablation, established principle).
- Projection/layer routing and unified container (partial/planned).
- Runtime boundary.

### 5. Experimental Protocol

- Source identity, tensor scopes, data splits, metrics, controls, baselines.
- Explicit status labels for verified, supported inference, and planned results.

### 6. Results

- Exact row-aware rate table.
- Row-conditioned index-rate and attribution table.
- Model-quality table.
- Supported layer-0 mixed point.
- Negative runtime and hardwire/shared-decoder boundaries.

### 7. Completion Experiments

- Multi-layer V expansion and mode allocation.
- Full-projection exact null controls before any full-scale exact-attribution claim.
- Second native-ternary model.
- Unified physical container.
- Compiled/fused runtime.
- Architecture-faithful BiSCo-style baseline only if reproducible.

### 8. Limitations and Conclusion

- One-model/partial-quality boundary.
- No acceleration, full-checkpoint, or cross-model claim.
- State the scientific conclusion separately from the proposed system claim.

## Required Figures and Tables

- Fig. 1: information-separated RC-PATC pipeline.
- Fig. 2: source attribution logic and null controls.
- Table 1: BiSCo-LLM versus RC-PATC representation boundary.
- Table 2: exact Q/K/V rates.
- Table 3: fixed-index row-conditioned savings.
- Table 4: layer-0 model-quality gate.
- Table 5: status ledger for submission closure.

## Abstract Gate

The abstract may include only C1-C5 as direct findings. C6 must be called a
supported calculation. C7-C8 must appear only as open work.
