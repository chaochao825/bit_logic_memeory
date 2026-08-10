# Innovation Candidates

Each candidate is evaluated against the current artifact record and the closest
primary literature. A candidate survives only if it has a measurable gap, a
direct experiment, and a clear falsifier.

| ID | Candidate | Gap vs. prior work | Evidence or required experiment | Falsifier | Decision |
|---|---|---|---|---|---|
| I1 | Lookup-free neural decoder for ternary weights | BiSCo-LLM already establishes codebook-free BSQ for real-valued LLM weights | Re-run a decoder family with full decoder/residual bytes on native ternary weights | Fails to beat explicit ternary PQ or exact streams at matched quality and real bytes | Reject as primary |
| I2 | Row-conditioned probability model as a new coding principle | DeepCABAC, NNCodec, ECPVQ, and CECVQ already establish context and conditional entropy coding | Literature comparison plus fixed-index executable rANS experiment | Prior art covers the principle; only application-specific signal remains | Reject foundational claim |
| I3 | BitNet-native row-composition prior with null-controlled attribution | Existing LLM quantizers do not establish that a low-dimensional native-ternary row statistic predicts physical PQ-index rate | Held-out rows; complete bytes; class-label null; matched-marginal and per-row-shuffle controls | Gain vanishes after overhead or cannot beat label-preserving nulls | Retain as secondary method/empirical contribution |
| I4 | Projection-adaptive exact/lossy ternary codec with fail-closed fallback | BiSCo uses category-wise recovery and identifies mixed-rate allocation as future work; current BitNet evidence shows V tolerates a tested lossy point while Q/K do not | Multi-layer candidate frontier, interaction-aware allocation, untouched PPL/downstream suite, complete container | No assignment beats all-exact at the quality gate, or gains disappear beyond layer 0 | Select as primary extension |
| I5 | Direct hardwired ternary compute as the paper core | Fixed-weight unrolling, LogicNets, TOM, and the repository's own synthesis study already cover this space | Full-layer mapped/system study | Existing local/mixed results do not establish a broad advantage | Reject for this paper; retain as orthogonal backend |

## Selection

The paper combines I3 and I4:

> Native ternary weights carry usable source information in row composition and
> usable functional redundancy in projection-specific error tolerance. RC-PATC
> conditions the physical index stream on the former and dispatches exact or
> lossy representations using the latter.

This framing is stronger than presenting a new entropy coder, a new VQ
objective, or a ternary adaptation of BiSCo. It is also honest about the current
boundary: I3 is verified, while the full cross-layer form of I4 remains a
submission gate.

## Rejected Claim Wording

- "First row-conditioned entropy coder for neural weights."
- "A novel conditional ECVQ objective."
- "Lookup-free ternary decoding beats VQ."
- "The codec accelerates inference."
- "The full BitNet checkpoint is compressed to 1.218991 bpw."

The last number is only a layer-0 QKV supported calculation from three verified
standalone streams.
