# Information-to-Topology Mainline Review

## Verdict (FAIL)

The Information-to-Topology mainline is coherent and worth retaining, and the
current recorded numbers independently reconcile to their source artifacts.
The tranche nevertheless fails release review because `EXP-000` is not
fail-closed on source/candidate identity and because `EXP-001` is not yet a
frozen, fair, bounded, realistically executable common-boundary experiment.
This is a provenance-and-protocol failure, not evidence that the scientific
mainline is false.

## Major Issues

1. **`EXP-000` can silently combine different weight and quality artifacts.**
   `build_frontier_rows` joins the manifest, lossless rows, and ETPQ row by
   projection and weight count only; it never compares the lossless
   `source_sha256`, ETPQ `source_sha256`, raw-artifact identity, candidate ID,
   or stream identity (`scripts/build_sfct_frontier.py:145-180`). The ETPQ
   loader selects the unique `correction_count == 0` row without checking that
   it is the candidate evaluated by PPL (`scripts/build_sfct_frontier.py:461-470`).
   `_quality_gates` accepts any nonempty subset of rows for a scenario, so one
   `PASS` dataset is sufficient even though the frozen gate requires both
   Wikitext-2 and C4 (`scripts/build_sfct_frontier.py:108-127`). Independent
   mutation checks confirmed that a deliberately wrong ETPQ source hash is
   accepted and that a one-row V-only PPL table still returns `PASS`.

   The required identity chain already exists in
   `results/mainline_full_projection_v1/remote_snapshot_v3/lossless/full_qkv/protocol.json:59-96`
   and
   `results/mainline_full_projection_v1/remote_snapshot_v3/results/etpq_full_projection_ppl.metadata.json:2-34`.
   Neither file is an input to the emitted protocol
   (`results/sfct_frontier_v1/protocol.json:10-38`). Add both as hashed inputs;
   require the raw-artifact-to-ternary-source crosswalk, candidate-results hash,
   candidate ID, source/stream hash, complete bits/bpw, exact scenario set, and
   exact dataset set to match before producing `PASS`. Record both the raw
   artifact identity and ternary source identity in each frontier row.

2. **The mapped-circuit scope is asserted rather than proven by the audit.**
   `build_hardware_rows` copies every row from an aggregate CSV and hard-codes
   the label `prelayout_dc_real_weight_crops`
   (`scripts/build_sfct_frontier.py:286-320`). The input
   `results/synthesis_summary.csv:1` contains no model, layer, projection,
   crop/source hash, RTL hash, EDA profile, baseline pairing, or report-health
   identity. Consequently the script cannot enforce the `EXP-000` requirements
   to join explicit identities and preserve scope
   (`.research-control/experiments/protocols/EXP-000.md:15-28`), even though the
   copied means happen to match the existing reviewed summary.

   Rebuild this table from the case-level RTL manifest and DC result rows.
   Require source-matched direct/candidate pairs, exact-equivalence status,
   source/RTL hashes, identical library and constraints, and passing report
   health before aggregation. Keep the current rows explicitly labeled as the
   separate 2B-model crop corpus; do not let them appear source-matched to the
   3B full-projection source/function rows.

3. **`EXP-001` cannot yet deliver the decision claimed by `G-001`.**
   The protocol lists five exact families but computes the 48-point cap using
   four, then says the entropy decoder enters later without saying which route
   it replaces or whether the cap expands
   (`.research-control/experiments/protocols/EXP-001.md:22-31,55-60`). It
   requires disjoint held-out layers while declaring one initial layer stratum,
   and later switches to held-out tiles without freezing either split
   (`EXP-001.md:15-20,62-67`). The selector features, training procedure,
   Pareto objectives/dominance rule, invalid-point policy, and geometric-mean
   regret formula are unspecified. With the approximate route outside the
   initial matrix, the first sweep can test exact realization diversity but
   cannot by itself promote the source-plus-functional compiler claim `C-005`.

   More fundamentally, packed memory, a sequential entropy decoder, an
   addressable logic ROM, and a fully unrolled datapath do not share a fair
   boundary merely by naming the same widths and latency class
   (`EXP-001.md:33-53`). The protocol must freeze tile coordinates and shape,
   activation/accumulator widths, outputs and weights consumed per cycle,
   total cycles and pipeline cuts, memory ports or characterized macros,
   decoder lane count, buffering, drive/load, clock/corner, switching activity,
   and synthesis hierarchy/constant-folding policy. Otherwise packed memory
   may be optimized into logic ROM, or sequential routes may be compared with
   an unrolled route at different throughput. Freeze one machine-readable
   48-row manifest and either narrow `G-001` to a pre-layout mapped tile
   area-delay frontier or add the missing characterized memory/dataflow model;
   the current vectorless-power and byte-count fields do not establish complete
   system cost.

4. **The supported runtime-read claim overgeneralizes the direct-topology boundary.**
   `C-004` says that moving information into "ROM or circuit topology" removes
   runtime scalar-weight reads
   (`.research-control/research/claims.csv:6`). The recorded zero-byte result
   applies specifically to `direct_hardwired_topology` at a declared external
   runtime-weight boundary
   (`results/mainline_full_projection_v1/remote_snapshot_v3/results/system_boundary/HARDWIRED_SYSTEM_BOUNDARY.md:3-20`).
   TOM's public design remains an addressable ROM that recalls local weight
   bits before ternary compute; it eliminates or localizes off-chip movement,
   not every logical read. Split the claim: direct fused topology has zero
   bytes across the declared scalar-stream boundary and `bpw` is not
   applicable, while logic/mask ROM relocates model information and changes
   access cost. Keep both physical representation costs explicit.

## Minor Issues

1. The type-class equation is notationally inconsistent. The expression named
   `L_source(W | C)` includes `L(C)`, and the prose allows `C` to be an
   approximation (`docs/INFORMATION_TO_TOPOLOGY_MAINLINE.md:53-64`). Use
   `L(W,C) = L(C) + sum_r log2 multinomial(...)` for exact row counts and
   `L(W | C)` for the sum alone. A clustered/approximate row model needs its
   actual cross-entropy plus model/framing cost; the exact multinomial formula
   does not apply unchanged.

2. "Weights are conditionally exchangeable" is stronger than the current
   evidence. The full rates are full `3200x3200` projections, but the decisive
   order/shuffle attribution remains deterministic `64x3200` crops. The scope
   is correctly disclosed in the evidence table
   (`docs/INFORMATION_TO_TOPOLOGY_MAINLINE.md:137-151`), while `C-000` states the
   property without that qualifier (`.research-control/research/claims.csv:2`).
   Until multilayer/full-scope controls pass, call conditional exchangeability
   a tested coding model or hypothesis, not an established distributional law.

3. The asymptotic SLP counting insight is reasonable, but the numerical
   "threshold gates" needs a fully declared circuit grammar. The implementation
   counts descriptions of exactly `s` gates and does not include the cumulative
   count for all sizes up to `s`; free sign changes, constants, overflow, and
   bit-width semantics are also unstated
   (`scripts/build_sfct_frontier.py:71-105`). The NIST hardness result cited in
   `docs/INFORMATION_TO_TOPOLOGY_MAINLINE.md:87-100` is for linear programs over
   `GF(2)`, not directly the fixed-width signed-integer `C_+-(W)` just defined.
   Preserve the valid `Omega(MN/log(M+N))` restricted-family intuition, but
   label the emitted 451,518 value an illustrative description-count crossing,
   add the cumulative-count term and exact grammar, and do not transfer the
   `GF(2)` NP-hardness result without a cited reduction.

4. TOM is public synthesis/P&R prior art, not presently a reproducible baseline
   in the strict artifact sense. The main table correctly calls it
   modeled/synthesized evidence
   (`docs/INFORMATION_TO_TOPOLOGY_MAINLINE.md:179-189`), but RDR-0001 calls it
   "public reproducible" (`.research-control/docs/decisions/RDR-0001-adopt-information-to-topology-mainline.md:49-52`).
   Use "closest public synthesis/P&R baseline" until the local TOM-style route
   is reproduced. Taalas is otherwise scoped correctly as company/proprietary
   evidence; archive or hash the supplied secondary report if the one-transistor
   claim is retained (`docs/INFORMATION_TO_TOPOLOGY_MAINLINE.md:153-177`).

5. The three unit tests pass but are not adequate for an evidence-audit tool.
   They cover valid entropy/dual-rail arithmetic, a self-consistent threshold
   crossing, and one happy-path frontier
   (`tests/test_build_sfct_frontier.py:16-94`). Add adversarial tests for source
   hash drift, candidate/stream drift, missing or duplicate datasets/scenarios,
   duplicate codec rows, wrong scope, invalid DC health, and an end-to-end
   golden reproduction. The existing direct dictionary access and absence of
   exception suppression conform to project Python constraints.

## Verified Checks

- Full/crop scope is not numerically merged in the emitted artifacts:
  source/function rows are labeled `full_layer0_projection`, while DC rows are
  separately labeled pre-layout crops
  (`results/sfct_frontier_v1/source_function_frontier.csv:2-5`,
  `results/sfct_frontier_v1/circuit_evidence.csv:2-7`).
- The dual-rail zero-bit formula `(weight_count + count_zero) / (2*weight_count)`
  is correct (`scripts/build_sfct_frontier.py:64-68`). Q/K/V reproduce
  `73.3681%`, `73.1162%`, and `77.1633%`, all within TOM's published 65%-95%
  zero-bit sweep; the report explicitly does not transfer TOM density to the
  local process (`results/sfct_frontier_v1/SFCT_FRONTIER_AUDIT.md:8-18`).
- Input SHA-256 values in `results/sfct_frontier_v1/protocol.json` match the
  current files. The script hash and all three output hashes match
  `.research-control/experiments/registry.csv:2` and
  `.research-control/results/RESULT-000.md:22-55`.
- Independent recomputation reproduced the four frontier rows exactly,
  including aggregate enumerative `1.2639640625 bpw`, row-cluster rANS
  `1.2800731770833333 bpw`, and joint ETPQ `1.07215078125 bpw` with `FAIL`.
  The existing provenance metadata also confirms that the current Q/K/V
  candidate IDs, source hashes, stream hashes, complete bits, and two-dataset
  PPL rows are internally consistent; the defect is that the audit code does
  not enforce this consistency.
- Crop attribution reproduces a `0.219648-0.330859 bpw` matched-global gap,
  consistent with the reported `0.220-0.331 bpw` range. The exact-residual file
  contains 1,365 unique exact candidates and zero wins over the same-source
  direct lossless baseline. Signed CSE reproduces `1/18` area-positive and
  `15/18` delay-positive case/tile points.
- The SLP output is explicitly marked as not being an instance lower bound,
  direct terms are not called mapped gates, and hardwire runtime `bpw` is
  `not_applicable`, not zero
  (`results/sfct_frontier_v1/SFCT_FRONTIER_AUDIT.md:20-28,48-50`). No reviewed
  artifact claims silicon, routed full-layer PPA, universal optimality, or a
  reproduced Taalas transistor primitive.
- Taalas's `17K tokens/s/user`, TSMC 6 nm, `815 mm^2`, and `53B` figures are
  present on Taalas's own pages and are treated as company-reported evidence.
  TOM publicly documents dual-rail `00/01/10` encoding, zero-bit elimination,
  EDA CSE, Fusion Compiler/PowerArtist evaluation, and P&R validation of core
  ROM modules; it is correctly distinguished from measured Taalas silicon.
- `python -m pytest tests/test_build_sfct_frontier.py -q` passed `3/3` and Ruff
  passed. Strict research-control validation also passed with one mainline,
  zero side probes, one active plan, and two registered experiments.

## Recommended Next Step

Do not approve remote `EXP-001` execution yet. First repair the `EXP-000`
identity chain and adversarial tests, regenerate the frontier in a new immutable
result directory, and update its result/registry status. Then freeze a
machine-readable `EXP-001` manifest that resolves the four-versus-five-route
cap, exact train/held-out split, common service and memory boundary, candidate
implementation policy, report-health gate, Pareto rule, and selector-regret
calculation. Re-review that protocol once; if it passes, execute exactly the
accepted matrix. This is a bounded repair of the accepted mainline, not a new
research direction.
