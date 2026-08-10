# SFCT Attempt and Negative-Evidence Ledger

Updated: 2026-08-10

This is the compact mainline-facing ledger. The exhaustive project history is
[Research History, Attempts, and Results](../RESEARCH_HISTORY_LEDGER.md). This
table prevents valid negative routes, invalid runs, and parked ideas from
returning under new names.

| Attempt | Outcome class | What was learned | Mainline role | Revival condition |
|---|---|---|---|---|
| Raw `1.58 bpw` | boundary | nominal ternary reference is not a complete optimized codec | reference only | never used as the sole exact baseline |
| Generic compression | valid positive, bounded | Zstd improves base-3 packing but loses to row-aware models | engineering baseline | container/tool convenience only |
| Per-row enumerative | valid positive | near the declared row-exchangeable exact limit | source anchor | full-checkpoint scaling |
| Row-cluster rANS | valid positive | small rate penalty buys few tables and parallel streams | deployable exact candidate | compiled/fused decoder |
| Higher-order horizontal context | null/adverse | order 1/2 does not beat order 0 after overhead | rejected source model | new ordering with controlled complete-rate gain |
| Standard VQ/PQ | valid lossy | generic rate-distortion exists even for matched-random sources | baseline | task-aware comparison only |
| Task-aware ETPQ | boundary | V passes the frozen PPL gate; Q/K/joint fail | functional evidence | untouched V-only multi-layer quality gate |
| Exact VQ/PQ residual | adverse | `0/1365` beats the same-source best direct exact codec | rejected exact route | a new residual model beats enumerative at complete rate |
| Fixed row-conditioned PQ prior | valid positive, attribution boundary | row composition predicts frozen PQ indices and saves `0.121805 bpw` on layer-0 Q/K/V | source-context evidence | multi-layer source-matched confirmation |
| Multi-layer six-prior crop gate | valid negative broad gate | attention is positive but only 6/12 confirmation endpoints pass and FFN is negative | projection-adaptive clue | a predeclared narrower gate, not post-hoc method growth |
| Full attention-adaptive prior | valid coding positive, attribution-gate negative | Q/K/V save `0.113228 bpw`, but real minus row-shuffle q95 is only `0.004256 bpw` | establishes composition sufficiency under the tested transform | a new context must clear the frozen attribution margin |
| Conditional ECVQ with row context | parked without execution | prerequisite full attribution gate failed | none | revive only under a new prospectively approved protocol |
| Shared differentiable logic decoder | adverse | aggregate exact residual cost remains above raw; soft gates are not hardened netlists | rejected | hardened, source-closed, common-boundary mapped evidence |
| Exact COPY/NEG | adverse globally, local boundary | relation incidence does not imply nonzero-term or mapped gain | exact local baseline | broad held-out mapped benefit |
| Signed CSE | boundary | term proxy strong, area usually worse, delay often better | synthesis-gated exact route | retain only where mapped Pareto-positive |
| Direct hardwire | valid functional | add/sub/skip RTL is exact; model information moves into topology | mandatory fixed-topology baseline | total system benefit remains open |
| Hardwired VQ/codebook | adverse/mixed | arithmetic amortization does not repair poor rate-quality points | parked | quality and source-matched hardware gate both pass |
| Hierarchical VQ | valid trend, joint adverse | task-aware fitting helps, but no joint rate/NMSE point passes | parked lossy hardware route | new model-quality evidence and common mapped boundary |
| Sparse sensitive correction | local positive | selected crop corrections are rate-efficient | permitted lossy component | full-model quality gate |
| Dense low-rank correction | adverse | rank 64-96 factor cost is too high on tested residuals | rejected default | fast regional spectral decay and complete-rate win |
| Static Source-Function allocation | valid adverse transfer | cross-model ranking is strong, but only 1/4 within-model aggregate targets is a material win | refutes universal static local separability | frozen context-stability mechanism, not allocator retuning |
| Conditional Functional Rate-Distortion | bounded hypothesis | source rate and task curvature are context dependent | scientific refinement | prospective evidence across contexts and quality gates |
| RC-PATC codec/paper direction | superseded as mainline | useful prototype, but conditional coding and mixed allocation are not a sufficient novelty core | historical integration artifact | may return only as a backend under the accepted compiler |
| Information-to-Topology | accepted direction | representation and lowering must be selected under source, function, circuit, and system boundaries | current mainline | supersede only by a protected research decision |
| Exact topology transfer `EXP-001` | planned | current missing fact is source-matched mapped route diversity | current gate | execute only after explicit protocol approval |
| Taalas-style specialization | external systems signal | model-specific dataflow may remove weight-memory traffic | reference ceiling | public reproducible circuit/compiler evidence |
| TOM-style logic ROM | external positive baseline | dual-rail zero-bit removal and EDA CSE can help ROM, but ROM still pays read/decode/routing/compute | future exact realization | local source-matched reproduction |
| Streaming hidden-state predictor/controller | mixed/negative side study | raw PQ is useful; predictor and skip controller fail | kept separate | end-to-end causal task and a new signal |

## Invalid and Superseded Chain

| Record | Status | Reason | Authoritative replacement |
|---|---|---|---|
| Lossless V1 | failed integrity review | incomplete source/stream identity closure | V2 dual-digest; V3 reviewed row-cluster release |
| ETPQ V1 | failed review | streams/accounting were valid, but the claimed exact centroid was a two-pass heuristic and 8/13 selected fits were partly unconverged | exhaustive four-trit centroid and converged ETPQ V2 |
| VQ/PQ attribution first review | failed review | incomplete task/source identity, conflated operating points, weak real-source identity, and unstated iid scope | corrected attribution release and same-reviewer PASS |
| Synthesis-calibrated VQ V3 | failed review | heldout leakage and `compile` versus executed `compile_ultra` provenance mismatch | split-isolated, source-closed V4 and independent PASS |
| Row prior crop/full drafts | superseded | progressed from standalone indices to integrated streams and stronger provenance | `row_conditioned_index_prior_v1_full_validated` |
| Context-prior initial crop | superseded | maxT candidates did not share one row permutation | synchronized replay |
| Context-prior synchronized crop | superseded | review amendment absent from protocol snapshot | `crop_syncmaxt_final` |
| Attention-adaptive probe 1 | fail-closed engineering failure | audit treated canonical code-ID renumbering as corruption | reconstruction/codeword-provenance audit; third probe passed |
| Attention-adaptive probe 2 | fail-closed engineering failure | obsolete heldout metric key stopped serialization | current `heldout_net_gain_bits/bpw` contract and regression test |
| SFCT frontier V1 / `EXP-000` | invalid | incomplete source and circuit-case identity joins | V3 / `EXP-002` |
| Information-to-Topology first release review | failed review | invalid artifact joins, unproved mapped scope, unfair service boundary, and overbroad ROM-read claim | fail-closed `EXP-002`, bounded exact `EXP-001`, and claim split |
| Mainline technical report first review | failed review | conditional-index evidence and pure-engine attribution were overstated | seven claim/accounting/gate fixes and final PASS |
| Source-Function max-30 and max-80 fits | fail-closed engineering retries | exact codebook convergence cap reached | immutable-grid max-200 retry |
| Allocator raw-Fisher preflight | fail-closed implementation mismatch | verifier omitted the collector `1e-8` floor; stopped before heldout exposure | corrected verifier and unchanged final allocation |

## Evidence Entry Points

- [Consolidated current results](../CURRENT_METHODS_AND_RESULTS.md)
- [Accepted research history](../RESEARCH_HISTORY_LEDGER.md)
- [Research-control status](../.research-control/STATUS.md)
- [Exact source boundary](LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md)
- [VQ/PQ attribution](VQ_INFORMATION_ATTRIBUTION_PROTOCOL.md)
- [Fixed hardwire method](METHOD.md)
- [Mapped synthesis](SYNTHESIS_ANALYSIS.md)
- [Context-prior gate](CONTEXT_PRIOR_MULTILAYER_RESULT.md)
- [Source-Function transfer decision](SOURCE_FUNCTION_MAINLINE_DECISION.md)
- [GitHub publication boundary](GITHUB_EVIDENCE_MANIFEST.md)
