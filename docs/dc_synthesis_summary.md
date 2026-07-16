# Design Compiler Synthesis Summary

The current controlled result is the 5 ns, multi-crop sweep documented in
[SYNTHESIS_ANALYSIS.md](SYNTHESIS_ANALYSIS.md). It supersedes the earlier 3 ns
single-crop comparison as the primary synthesis evidence.

| tile | method | cases | area delta | delay delta | power delta |
|---:|---|---:|---:|---:|---:|
| 8 | COPYNEG | 6 | +0.87% | +4.20% | -0.06% |
| 8 | Signed CSE | 6 | -5.56% | +11.97% | -11.45% |
| 16 | COPYNEG | 12 | -0.04% | -0.11% | -0.02% |
| 16 | Signed CSE | 12 | -3.60% | +9.83% | -11.36% |

Positive delta means improvement relative to Direct. Power is Design Compiler
vectorless low-effort estimation, not signoff power.

All 54 rows pass the strict health gate with no black boxes, no sequential
cells, no effective `check_design` warnings, and no timing or constraint
violations at the configured 5 ns point.

The current result is not an aggregate PPA win. Signed CSE usually shortens the
mapped critical path, but its extra shared-expression logic, buffering, and
inversion increase average cell area and estimated power.
