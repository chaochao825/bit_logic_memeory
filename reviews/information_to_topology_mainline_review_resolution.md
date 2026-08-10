# Information-to-Topology Review Resolution

## Status

All four major and five minor issues in the sole review were addressed. This is
an engineering resolution record, not a second independent review.

## Major issues

1. **Incomplete source/candidate identity:** fixed in `EXP-002`. The audit now
   hashes and verifies manifest metadata, lossless protocol, candidate and
   selected results, PPL metadata, exact scenario/dataset sets, candidate IDs,
   complete bits/rates, source, reconstruction, and stream identities.
2. **Asserted mapped scope:** fixed. Aggregate rows are rebuilt from 54
   case-level DC rows only after direct/candidate pairing, source hash, RTL
   manifest/hash, equivalence, common constraints, and report health pass. The
   2B4T crop corpus is explicitly separate from the 3B full projections.
3. **Unfair/unbounded EXP-001:** fixed by narrowing the gate to Direct,
   COPYNEG, and Signed CSE under one `16x64` full-vector combinational contract.
   The cap is exactly 36 points and the material area/delay rule is frozen.
   ROM, entropy decode, selector regret, and system cost move to later gates.
4. **ROM versus direct read claim:** split into C-004 for zero external
   scalar-stream bytes in direct fused topology and C-006 for addressable ROM,
   which still performs logical reads and pays physical cost.

## Minor issues

1. Replaced the conditional-length notation with `L(W,C)` and separated
   `L(W|C)` from exact-count metadata.
2. Scoped conditional exchangeability as a tested coding model/hypothesis.
3. Added the cumulative circuit-count term and exact restricted grammar;
   removed the direct-term/count-crossing ratio and limited the GF(2)
   NP-hardness citation.
4. Reworded TOM as the closest public synthesis/P&R baseline with local
   reproduction pending; Taalas remains company/proprietary evidence.
5. Expanded the audit suite from 3 to 8 tests with adversarial identity, scope,
   dataset, duplicate-codec, DC-health, and real-artifact golden checks.

## Result versioning

`EXP-000`/`RESULT-000` and `results/sfct_frontier_v1` are preserved but marked
invalid for decision use. `EXP-002`/`RESULT-001` and
`results/sfct_frontier_v3` are the corrected source of truth.
