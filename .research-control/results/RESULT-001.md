# RESULT-001: Fail-closed SFCT evidence audit

- Experiment: EXP-002
- Status: completed
- Outcome class: boundary
- Date: 2026-08-07
- Claims: C-001, C-002, C-003, C-004, C-006
- Candidate: L-000
- Gate: G-000
- Supersedes: RESULT-000

## Outcome

PASS. The corrected audit rejects incomplete source, candidate, scenario,
dataset, equivalence, pairing, RTL, or DC-health identity chains. All existing
records passed these checks without changing the published numerical results.

The result remains `boundary`: source/function evidence and local/mixed exact
topology evidence reconcile, but no common system frontier or cross-domain
compiler advantage has been measured.

## Code identity

- Script SHA-256:
  `d99c18ae59da32b7a2630aaa27693a2dfbb89279519ef680b4bfe81b547832c5`
- Repository base commit:
  `b012150f69502f37aaa0275c074d361812f742ac`
- Dirty state: true and explicitly preserved.

## Artifacts

- `source_function_frontier.csv`:
  `98f2e1698d9a44b2b24f4ff4fc05c0e927d0bdc2b4e8d46d79d0870e9b74f023`
- `circuit_case_evidence.csv`:
  `6724daaa01045c8d020b3ca68ac51f953277ec2dff96394d7aa6f0855d8b74fe`
- `circuit_evidence.csv`:
  `392c8537737200377468b01c8eaf9fa8cf10074b856df1e388bee1fd4c05cd06`
- `SFCT_FRONTIER_AUDIT.md`:
  `efcadc54439a51999b4bfe81ddc584368e3757c7688a1740fbc0d6814f2656a3`
- `protocol.json`:
  `f8c2429da26d4d134188d53dd69aef460811db85e1438deff1911c1c332b777b`

The protocol records SHA-256 identities for 17 tabular/metadata inputs and all
54 generated RTL sources used by the DC crop audit.

## Reconciled results

- Q/K/V dual-rail zero-bit ratios: `73.37% / 73.12% / 77.16%`.
- Aggregate exact enumerative: `1.2639640625 bpw`.
- Aggregate row-cluster rANS: `1.2800731770833333 bpw`.
- ETPQ: Q FAIL, K FAIL, V PASS, joint FAIL under the exact two-dataset set.
- Mapped evidence: 54/54 paired 2B4T crop rows pass source closure,
  equivalence, and DC health; they are not source-matched to the 3B rows.
- Signed CSE retains the reviewed local/mixed result: delay commonly improves,
  mean area and vectorless power worsen.

## Verification

- Audit tests: `8 passed`, including source/candidate/dataset/scope/DC mutation
  failures and an end-to-end golden reproduction.
- Full repository tests: `266 passed, 1 skipped`.
- Ruff: PASS.
- Strict research-control validation: PASS with `0` errors and `0` warnings.

## Decision impact

The retrospective evidence ledger is now usable. `EXP-001` is deliberately
narrowed to a 36-point held-out 3B exact-topology transfer gate. Addressable
ROM, entropy decode, and full dataflow remain a later gate because they require
a different service and memory boundary.
