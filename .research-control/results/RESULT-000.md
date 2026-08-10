# RESULT-000: Retrospective SFCT evidence audit

- Experiment: EXP-000
- Status: invalid after sole review
- Outcome class: invalid
- Date: 2026-08-07
- Claims: C-001, C-002, C-003, C-004
- Candidate: L-000
- Gate: G-000

## Outcome

The deterministic values reconciled. Existing evidence consistently supports
row-composition source information, projection-dependent functional tolerance,
local/mixed exact circuit reuse, and the rule that hardwiring transfers model
identity into topology rather than creating a zero-cost representation.

The outcome was subsequently invalidated because the implementation did not
fail closed on complete source/candidate/PPL and case-level RTL/DC identities.
The numerical rows are preserved as development history, but `EXP-002` and
`RESULT-001` supersede this record for decision use.

## Code and repository identity

- Repository commit before the audit: `b012150f69502f37aaa0275c074d361812f742ac`
- Dirty state: true; pre-existing and newly generated evidence are uncommitted.
- Audit script SHA-256:
  `8790fc971ee6dba0a9899fc123b23abe84a14caf682fc7d322d0fa88d4eab0df`
- Python environment: local workspace interpreter; standard-library audit.

## Inputs

The complete paths and SHA-256 identities for the full Q/K/V manifest,
lossless streams, ETPQ candidates, frozen PPL table, and DC synthesis summary
are recorded in [protocol.json](../../results/sfct_frontier_v1/protocol.json).

## Command

```powershell
python scripts\build_sfct_frontier.py `
  --weight-manifest results\mainline_full_projection_v1\remote_snapshot_v3\results\full_weight_manifest.csv `
  --lossless-results results\mainline_full_projection_v1\remote_snapshot_v3\lossless\full_qkv\lossless_codec_results.csv `
  --etpq-dir results\mainline_full_projection_v1\remote_snapshot_v3\etpq `
  --ppl-results results\mainline_full_projection_v1\remote_snapshot_v3\results\etpq_full_projection_ppl.csv `
  --synthesis-summary results\synthesis_summary.csv `
  --output-dir results\sfct_frontier_v1
```

## Artifacts

- `results/sfct_frontier_v1/source_function_frontier.csv`
  SHA-256 `7ed574a14fa7b7b0e637e7d22576ac472ab7e275212d0a4618625d927637a1f6`
- `results/sfct_frontier_v1/circuit_evidence.csv`
  SHA-256 `d6a51cee89673c9b20942e2d491366d12f333e3760c5f3a83e5f68f01ffd1e79`
- `results/sfct_frontier_v1/SFCT_FRONTIER_AUDIT.md`
  SHA-256 `ca05f1a36524359b21a9986bb0279283fb84bab510ce6b045ce240c30ad815ad`

## Key reconciled observations

- Full layer-0 Q/K/V dual-rail zero-bit ratios are `73.37%`, `73.12%`, and
  `77.16%`; these fall inside TOM's reported test range but do not transfer its
  density result to the local process.
- Aggregate exact enumerative and row-cluster rates reproduce `1.263964` and
  `1.280073 bpw`.
- ETPQ remains projection-specific: V passes and Q/K/joint fail.
- Direct nonzero term counts are `5.45M`, `5.51M`, and `4.68M` for Q/K/V.
- The generic circuit counting threshold is not an instance lower bound and is
  not presented as an available reduction factor.
- Existing pre-layout DC rows reproduce local/mixed CSE: mean delay improves,
  while mean area and vectorless power worsen.

## Verification

- `python -m pytest tests/test_build_sfct_frontier.py -q`: `3 passed`
- `python -m ruff check scripts/build_sfct_frontier.py tests/test_build_sfct_frontier.py`: PASS
- strict research-control validation: PASS

## Decision impact

Close retrospective `G-000`. Keep the Information-to-Topology mainline, but do
not promote C-000/C-005. Open only the bounded prospective `G-001` hardware
frontier after its resource cap and common interface are accepted.
