# BiSCo-LLM and RC-PATC: Precise Relationship

| Dimension | BiSCo-LLM | RC-PATC |
|---|---|---|
| Source | pretrained real-valued LLM weights | native ternary BitNet weights |
| Primary code | binary spherical sign vector | exact ternary stream or ternary PQ indices |
| Reconstruction | category-shared neural decoder | exact entropy decoder or explicit ternary codebook |
| Extra capacity | residual BSQ stage | lower-rate PQ candidate; optional correction only if selected |
| Sensitivity handling | 1% 8-bit protected path plus recovery distillation | fail-closed exact fallback and layer/projection mode allocation |
| Probability model | entropy regularization on binary codes | physical rANS with optional `p(index | row-composition class)` |
| Main side information | decoder/category identity, protection map | row class, probability tables, mode map |
| Quality gate | category-wise and end-to-end recovery | disjoint selection followed by untouched PPL/downstream gate |
| Runtime today | decoded weights materialized for standard GEMM | Python offline decode; fixed-width/fused consumer planned |
| Main scientific question | can codebook-free BSQ retain real-weight model quality near 2 bits? | what source and functional information remains after native ternarization? |

## What RC-PATC Borrows

1. Charge the decoder or probability model rather than quoting code bits alone.
2. Treat module categories as heterogeneous.
3. Compare additional residual capacity at matched real bytes.
4. Separate local reconstruction from assembled-model recovery.
5. Pursue mixed-rate allocation and fused consumption as system closure.

## What RC-PATC Does Not Borrow

- It does not claim a new lookup-free latent.
- It does not use a neural decoder as the default representation.
- It does not assume a uniform two-bit budget.
- It does not use recovery training to hide source-code failure.
- It does not compare its BitNet-3B numbers numerically against BiSCo's Qwen3-8B table.

## Why the Difference Matters

For real weights, a learned decoder can amortize a map from binary directional
codes back to a continuous vector. For native ternary weights, the exact source
already has only three symbols. The measured remaining redundancy is dominated
by row-to-row composition differences, and the useful lossy freedom is dominated
by task sensitivity. An explicit conditional source model and exact fallback are
therefore a more direct hypothesis than another unconstrained shared decoder.

## BiSCo Reproduction Policy

BiSCo-LLM is included as a primary literature reference. A direct baseline may
enter the main result table only after an official implementation or an
architecture-faithful reproduction is run on the same source model and every
binary-code, decoder, residual, protected-channel, adapter, and metadata byte is
charged. Until then, no dash in a cross-paper table may be interpreted as a win.
