# BitNet Source-Function-Circuit-Topology

Updated: 2026-08-07

## North star

Determine the attainable source, functional, circuit, and system cost frontier for fixed ternary BitNet weights without conflating bits, gates, or PPA.

## Primary falsifiable claim

`C-000`: Native ternary BitNet weights can be usefully modeled as
conditionally exchangeable within tested row type classes and are functionally
anisotropic; exploiting both before topology lowering can improve the
quality-cost frontier, while exact circuit reuse remains local and
synthesis-dependent.

## Scientific value

The project asks where information actually resides after a model has already
been ternarized and frozen. A correct answer determines whether the next unit
of optimization should be a checkpoint bit, a task-equivalent codeword, a
logic gate, a mask-programmed ROM cell, or the surrounding dataflow. A negative
result is still useful because it closes repeated searches for global exact
motifs and establishes direct memory/ROM compute as the correct baseline.

## Success envelope

- Evidence threshold: replicate row-conditioned source information and
  projection/layer-dependent task tolerance, then show on held-out real tiles
  that a source-and-sensitivity-aware realization reaches a strictly better
  mapped Pareto point than every single fixed representation under one quality,
  arithmetic, throughput, library, and constraint contract.
- Falsification threshold: narrow or refute the compiler claim if the source or
  functional signals disappear under full-scope controls, or if the integrated
  realization is never Pareto-superior after decoder, topology, routing proxy,
  activation distribution, and metadata costs are charged.
- Reproducibility: source hashes, exact round trips, frozen quality sequences,
  generated-RTL closure, tool/library/constraint identities, raw reports, and
  an independent review are mandatory for any promoted result.
- Resource envelope: the current cycle is a local evidence audit. The next
  synthesis gate is capped by its protocol and may not expand without an
  explicit decision.

## Non-goals

- Do not claim that zero runtime weight traffic means zero representation cost.
- Do not convert bits/weight, gate count, mapped area, delay, energy, or NRE
  into one scalar without a declared deployment objective and exchange rates.
- Do not claim direct hardwiring, mask ROM, ANS, VQ/PQ, or CSE as inventions.
- Do not use crop-level NMSE as full-model quality or generic cells as PPA.
- Do not revive shared logic decoders, global COPY/NEG, or exact VQ residuals
  without evidence satisfying their recorded revival conditions.

## Protected human decisions

The researcher owns changes to:

- the north star and primary claim;
- the project mainline and portfolio priority;
- protected architecture and irreversible design commitments;
- budget expansion, canonical-repository changes, and external release;
- interpretations that depend on tacit domain knowledge or scientific value judgments.

## Repository boundary

- Project root: repository containing `.research-control.json`
- Control root: `.research-control`
- Canonical implementation: this repository on branch
  `exp/vq_information_attribution`; the dirty state is evidence-bearing and
  must not be silently reset.
- Canonical data: hashes and external artifact identities recorded by each
  existing result bundle; no path alone is treated as an identity.
