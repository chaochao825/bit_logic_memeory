# SFCT Frontier Audit

## Status

`PASS`: deterministic source/function/circuit evidence reconciliation.
This is a retrospective audit, not a new confirmatory hardware result.

## Source and Function Frontier

| Projection | zero trits | dual-rail zero bits | H(marginal) | exact enum | row-cluster | ETPQ | quality |
|---|---:|---:|---:|---:|---:|---:|---|
| `q_proj` | 46.74% | 73.37% | 1.529563 | 1.283430 | 1.299523 | 1.037651 | FAIL |
| `k_proj` | 46.23% | 73.12% | 1.533577 | 1.248009 | 1.264202 | 1.085555 | FAIL |
| `v_proj` | 54.33% | 77.16% | 1.451326 | 1.260454 | 1.276494 | 1.093246 | PASS |

The aggregate exact enumerative and row-cluster rates are `1.263964` and `1.280073 bpw`. The aggregate ETPQ rate is not an accepted joint operating point because its quality gate is `FAIL`.

All three dual-rail zero-bit ratios lie inside TOM's published 65%-95% evaluation range. This makes TOM-style logic ROM a relevant baseline; it does not transfer TOM's density numbers to this process or prove a local area gain.

## Circuit Bound Ladder

| Projection | direct nonzero terms | illustrative generic description-count crossing |
|---|---:|---:|
| `q_proj` | 5,454,222 | 451,518 |
| `k_proj` | 5,505,810 | 451,518 |
| `v_proj` | 4,676,957 | 451,518 |

The description-count crossing uses fan-in-two mathematical-integer add/sub gates, ordered operands, signed output selection, free fanout, and no constants, overflow, registers, or physical wire cost. Its cumulative syntax bound covers all circuit sizes up to the reported gate count. It is a family-level lower-bound context for almost-all ternary matrices in this restricted grammar. It is explicitly **not** a lower bound for these BitNet instances, and the direct term count is not a mapped gate count. Their gap identifies uncertainty; it is not an available compression factor.

## Existing Mapped Evidence

The table below is independently source-closed case by case, but it belongs to the separate BitNet-b1.58-2B-4T crop corpus. It is not source-matched to the 3B full-projection rows above.

| tile | method | cases | area gain | delay gain | area-positive rate |
|---:|---|---:|---:|---:|---:|
| 8 | `copyneg` | 6 | +0.87% | +4.20% | 33.3% |
| 8 | `signed_cse` | 6 | -5.56% | +11.97% | 0.0% |
| 16 | `copyneg` | 12 | -0.04% | -0.11% | 0.0% |
| 16 | `signed_cse` | 12 | -3.60% | +9.83% | 8.3% |

This pre-layout DC corpus explains the route decision: exact CSE often reduces path depth while increasing area and vectorless power. Source term reduction therefore cannot select hardware without synthesis.

## Decision Impact

1. Exact source coding is close to its declared row-exchangeable bound.
2. Functional compression remains projection-specific; V is the only current layer-0 passing route.
3. Direct hardwire and TOM-style logic ROM are implementation baselines, not zero-bpw codecs.
4. The next bounded gate is a source-matched transfer test of Direct, COPYNEG, and Signed CSE on untouched 3B tiles. Addressable ROM, entropy decode, and full dataflow require a later separately scheduled boundary.

## Claim Limits

No full-layer PPA, routed-area, energy, Taalas transistor, universal circuit lower-bound, or cross-domain compiler advantage is claimed.
