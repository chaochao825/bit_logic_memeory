# Fixed-Model Hardwired System Boundary

## Compared Boundary

The traffic column assumes one complete Q/K/V weight representation is consumed per declared layer invocation from the compared runtime-weight boundary. Cache residency or reuse across tokens must be modeled separately.

| Representation | QKV runtime bytes | bpw | Exact | Quality gate |
|---|---:|---:|---|---|
| `nominal_raw_1p58` | 6,067,200 | 1.580000 | True | not_required_exact |
| `per_row_enumerative` | 4,853,622 | 1.263964 | True | not_required_exact |
| `row_cluster_rans_k16` | 4,915,481 | 1.280073 | True | not_required_exact |
| `entropy_task_pq_c0` | 4,117,059 | 1.072151 | False | FAIL |
| `direct_hardwired_topology` | 0 | not_applicable | True | not_required_exact |

## Interpretation

- Exact row-cluster rANS reduces the nominal runtime stream by 18.98% under this boundary.
- ETPQ reduces it by 32.14%, but the joint QKV PPL gate fails; only V-only passes.
- Direct hardwiring sets scalar-weight stream traffic to zero by moving weights into circuit topology. `bpw` is therefore not applicable, not zero.
- The full `3200x3200` topology has not been synthesized, placed, or routed. Its logic, wire, congestion, activation fanout, and power cost remain unknown.

## Existing Hardware Evidence

The separate 2,560-wide direct-row probe mapped to 22,794 cells, 29,892.744 library area units, and a 1.704 ns combinational path. Signed CSE usually improved sampled delay but increased mean mapped area and vectorless power. Those results define risk; they are not a full-layer estimate for this 3B checkpoint.

## Decision

Hardwired compute remains functionally valid but system benefit is unresolved. The next valid gate is a tiled mapped comparison against row-cluster decode plus the same accumulator boundary, including weight-memory traffic and activation distribution.
