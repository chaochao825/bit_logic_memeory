# RDR-0001: Adopt the Information-to-Topology mainline

- Status: accepted
- Date: 2026-08-07
- Decider: researcher
- Supersedes: no prior mainline decision

## Context

The repository has tested lossless entropy coding, VQ/PQ, shared logic
decoders, exact COPY/NEG, Signed CSE, direct hardwiring, Chisel generation, RTL
simulation, and standard-cell synthesis. Continuing to add another local codec
or reuse heuristic would be incremental and would not resolve why positive and
negative results coexist.

## Options considered

1. Promote RC-PATC as the final algorithmic core.
2. Make direct hardwired ternary compute the core.
3. Treat source, functional, circuit, and deployed topology complexity as
   distinct stages of one fixed-model compiler.

Option 1 is too narrow and overlaps established conditional entropy/VQ ideas.
Option 2 is established by prior fixed-weight unrolling and logic-ROM work, and
the local mapped benefit is mixed. Option 3 explains the complete evidence and
creates a discriminating system experiment.

## Decision

Adopt the tested **Conditional-Exchangeability Model x Functional Anisotropy**
as the scientific core and **Information-to-Topology** as the system
realization:

```text
exact source class + task sensitivity
  -> permitted representation
  -> stream / codebook / ROM / direct topology
  -> common-boundary physical implementation
```

RC-PATC is retained as a source/function prototype. Direct hardwire, TOM-style
logic ROM, entropy decode, and exact CSE are competing lowering targets. No
lowering target is itself the mainline innovation.

## Consequences

- Bits, task distortion, gates, PPA, and NRE remain separate metrics.
- The next experiment must expose whether realization diversity exists before
  building a learned or elaborate router.
- Taalas is a systems reference for model-specialized silicon, not a
  transistor-level reproducible baseline.
- TOM is the closest public synthesis/P&R logic-ROM baseline; local
  reproduction remains pending.
- Negative shared-decoder and global exact-reuse results remain first-class
  evidence and are not rerun without a revival condition.

## Revisit condition

Supersede this decision if controlled multi-layer evidence removes either the
source or functional signal, or if a common-boundary sweep shows one simple
realization dominates the complete design space.
