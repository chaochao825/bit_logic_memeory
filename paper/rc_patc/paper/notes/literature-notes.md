# Literature Notes

## Closest Reference: BiSCo-LLM

BiSCo-LLM partitions real-valued LLM matrices into chunks, maps each chunk to a
unit-sphere binary latent, and reconstructs it with a category-shared neural
decoder. It adds a second residual BSQ stage, a small 8-bit protected-channel
path, and category-wise recovery distillation. Its real-size expression charges
binary codes, decoders, protected channels, LoRA, and metadata.

Useful design lessons for RC-PATC:

- nominal code bits are not a fair storage metric;
- residual capacity should be compared at matched real bytes;
- module categories have different sensitivity;
- local reconstruction does not guarantee assembled-model quality;
- mixed-rate category/layer allocation and fused code consumption are natural
  next steps.

Important differences:

- BiSCo starts from real-valued weights; RC-PATC starts from native ternary
  weights, for which magnitude has already collapsed.
- BiSCo puts representation capacity in a binary latent plus neural decoder;
  RC-PATC uses exact row statistics or explicit ternary PQ codewords and an
  entropy-coded index stream.
- RC-PATC's central evidence is information attribution with matched-marginal
  and row-preserving nulls, not only reconstruction quality.
- BiSCo currently materializes decoded weights for standard GEMM. RC-PATC also
  has no fused runtime result yet and makes no acceleration claim.

The July 2026 v1 preprint should be treated as concurrent evidence, not a final
gold-standard benchmark: its main table omits bit-width columns, uses differing
available task sets, and leaves the LLaMA3-8B BiSCo row unfilled.

## Conditional Coding Prior Art

- ECVQ optimizes distortion plus a code-length penalty.
- Conditional ECVQ explicitly conditions code lengths on side information.
- Entropy-constrained product-code VQ includes independent and conditional
  feature-index entropy codes.
- DeepCABAC and NNCodec apply context-adaptive arithmetic coding to neural
  network parameters.

Consequently, `p(index | row_class)` is not a new source-coding principle. The
research contribution must be the native-ternary conditioning signal, physical
format, controls, and adaptive deployment policy.

## Extreme Low-Bit LLM Quantization

- AQLM uses additive multi-codebook quantization and block-level optimization.
- GPTVQ uses Hessian-informed high-dimensional VQ.
- VPTQ adds second-order optimization, residual VQ, and outlier handling.
- QuIP# and QTIP use incoherence plus lattice or trellis structure.
- VQ-LLM demonstrates that inference gains require a codebook-centric fused
  dataflow rather than checkpoint compression alone.

These methods establish task-aware/vector coding as prior art. RC-PATC differs
by operating on already-ternary sources and by routing between exact and lossy
physical formats with an exact fallback.

## Exact Weight Compression and Runtime

Shannonic and Approaching Shannon Bound with Lossless LLM Weight Compression
show that entropy-near coding can be practical when tables, tiling, and runtime
consumption are designed together. They narrow any claim around ANS itself.
RC-PATC's exact novelty is not ANS, but the measured row-composition source
model for native ternary weights and its integration with a lossy mode policy.

## Citation Policy

Only primary papers, proceedings pages, standards papers, or official arXiv
records are used for technical claims. No numerical comparison across different
models, datasets, task subsets, or unreported real bit-widths is presented as a
fair leaderboard result.
