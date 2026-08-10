# Current Research Status

Updated: 2026-08-10

## Mainline

`L-000` is the accepted **Information-to-Topology** mainline. It treats
conditional exchangeability and functional anisotropy as the scientific core,
then lowers the chosen representation into stream, ROM, or fixed topology.
RC-PATC is an integrated prototype, not the primary novelty claim.

The scientific core is now sharpened as **Conditional Functional
Rate-Distortion**. The completed `EXP-003` refutes a universal static,
block-diagonal allocator but does not replace or refute `L-000`.

## Current Gate

`G-001`: does the local/mixed exact topology opportunity found in the 2B4T crop
corpus transfer to untouched 3B Q/K/V tiles under the same full-vector RTL and
Design Compiler boundary?

## Unique Bottleneck

Source-rate and functional evidence are materially stronger than the current
circuit/system evidence. The missing fact is whether moving information into
logic/ROM changes total implementation cost after compute and dataflow are
included, rather than merely removing runtime weight bytes.

## Evidence since last decision

- Full layer-0 Q/K/V per-row enumerative coding reaches an aggregate
  `1.263964 bpw`; row-cluster rANS reaches `1.280073 bpw`.
- Row-conditioned PQ-index coding improves all tested endpoints, but its gain
  is reproduced by row-composition-preserving shuffles; the defensible signal
  is composition, not within-row grammar.
- V-only task-aware PQ passes the frozen PPL gate; Q, K, and joint QKV fail.
- Direct hardwire is bit-exact. Broad COPY/NEG is negative and Signed CSE is
  local/mixed after Design Compiler mapping.
- TOM and Taalas support the systems relevance of fixed-model ROM/topology,
  but neither establishes a source-compression theorem for this project.
- `EXP-003` closes with `NEGATIVE_TRANSFER`: Combined wins all four
  common-feasible unseen-model targets and all budgets on 3B layers 10/20/25,
  but layer 0 loses four of five budgets. Only one of four within-model
  aggregate targets clears the frozen material-win rule.
- The Source-Function portfolio rank signal remains strong (`0.8972` mean
  Spearman overall), so the adverse result narrows static local separability
  rather than proving that functional information is absent.
- Shape-reweighted sampled exact rates are `1.506598 bpw` for 3B and
  `1.574341 bpw` for large. Their ideal payload reductions cannot establish
  ROM, hardwire, or total-chip area.
- The sole independent review returns PASS with no major issues. Its two minor
  issues, cross-model wording and a missing convergence preflight guard, are
  resolved without regenerating the frozen result.

## User Decision

The researcher accepted the Information-to-Topology mainline on 2026-08-07.
The repaired `EXP-001` is capped at 36 exact-topology points and remains a
protocol-level approval point before remote execution.

A stronger candidate refinement, **Functional Topology Resynthesis**, is now
documented but not accepted: search the task-equivalent ternary class for a
cheaper directly mapped representative, with no runtime decoder or exact
residual. It would change the algorithmic core and therefore remains pending
an explicit researcher decision. See
`docs/FUNCTIONAL_TOPOLOGY_RESYNTHESIS_PROPOSAL.md`.

## Next Actions

1. Use the completed fail-closed `EXP-002` frontier as the immutable starting
   ledger; retain invalid `EXP-000` only as review history.
2. Freeze the 12 source-hashed 3B Q/K/V tile coordinates for `EXP-001`.
3. Generate and verify direct, COPYNEG, and Signed-CSE RTL under one full-vector
   combinational contract, then approve and execute exactly 36 DC points.
4. Open a separate addressable-ROM/dataflow gate only if exact topology
   diversity survives transfer; do not mix it into `EXP-001`.

Proposed scientific follow-up, pending explicit researcher priority: one
predeclared context-stability diagnostic to distinguish layer-0 calibration
instability from failure of local functional separability. Do not add a new
codec or promote the current crop allocation to PPL.

## Parked

No side probes are active. Full-model codec polishing, K>2 exact fusion,
learned logic decoders, approximate residual logic, and physical layout are
parked until `G-001` establishes that representation choice matters.

## Evidence Packaging

The complete positive, negative, invalid, superseded, parked, and planned
history is indexed by `RESEARCH_HISTORY_LEDGER.md`. GitHub publishes source,
configs, compact result tables, manifests, decisions, and reviews; regenerable
binary streams and intermediate arrays remain external under the contract in
`docs/GITHUB_EVIDENCE_MANIFEST.md`.
