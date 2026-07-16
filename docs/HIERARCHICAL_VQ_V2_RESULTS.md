# Hierarchical Ternary VQ V2 Results

## Executive Summary

V2 implements and validates:

```text
task-aware hierarchical ternary codebooks
  + frequency-ranked hardwired heads
  + exact direct fallback
  + Python and Chisel RTL
```

The software-to-RTL flow is functional. The task-aware objective improves
held-out output distortion against an activation-matched uniform-row baseline,
but no approximate sweep point passes the declared joint quality/rate gate.

| Verdict | Result |
|---|---|
| Functional validation | PASS |
| Task-aware quality trend | Positive |
| Joint quality and description-rate result | Negative |
| Mapped hardware result | Mixed |
| Overall V2 deployment decision | NO-GO |

The result is useful as a measured research direction, not as a claim that the
current codec is ready to replace a BitNet layer.

## Scope

The evaluated tensor is layer-0 `q_proj` from the local
`bitnet_b1_58-3B` checkpoint. The fair sweep uses the same:

- 256 calibration samples and 256 held-out samples;
- random seeds and restart count;
- global/local codebook grid;
- hardwired-head limits and Hamming thresholds;
- activation second moments.

The only intended difference is row importance:

```text
task-aware:        normalized LM-loss-gradient squared magnitude
matched baseline: uniform row importance with identical activations
```

This is a Fisher-style task proxy, not end-to-end quantization-aware training.

## Method

For each row block and input group, the hierarchy selects either a global
ternary codeword or a codeword from a small group-cluster-local codebook:

```text
W_vq[r,g] = C_global[i] or C_local[q(g)][j]
```

Candidate head entries are ranked by frequency and estimated direct-term
reuse. A block is routed to a hardwired codeword only when its ternary Hamming
error is below the configured threshold. Every other block uses the exact
original ternary vector:

```text
W_hybrid[r,g] =
    selected global/local codeword, if admitted
    original ternary block,         otherwise
```

At Hamming threshold zero, the representation is bit-exact. At nonzero
thresholds it intentionally explores quality versus hardwired coverage.

The generated fixed-model RTL has no runtime scalar weight memory or scalar
weight input. Ternary dot products are elaborated as balanced signed
add/subtract trees, and blocks are processed one input group per accepted
cycle.

## Fair Sweep

There are 72 task-aware rows and 72 activation-matched rows. Forty-eight pairs
have nonzero Hamming thresholds and therefore exercise approximate routing.

| Metric | Result |
|---|---:|
| Task-aware NMSE wins | 38 / 48 |
| Task-aware joint-score wins | 30 / 48 |
| Median task / matched NMSE ratio | 0.760498 |
| Median NMSE reduction | 23.95% |
| Approximate rows below 1.2 bpw | 0 / 48 |
| Approximate rows below 1.58 bpw and NMSE below `1e-3` | 0 / 48 |

The best task-aware quality point below 1.58 bpw is:

```text
d=16, global_k=32, local_k=4, clusters=2
head_limit=32, max_hamming_fraction=0.125
description_bpw  = 1.520983
output_nmse      = 0.00656995
hardwired_fraction = 0.130605
term_reduction   = 0.011504
```

The lowest-rate approximate task-aware point is:

```text
description_bpw  = 1.286140
output_nmse      = 0.0528338
hardwired_fraction = 0.458281
term_reduction   = 0.342115
```

The first point has better quality but almost no structural term reduction.
The second has meaningful structural reduction but unacceptable output error.
This is the central quality-hardware conflict.

## Full q_proj Check

The matched full-tensor configuration uses `d=16`, `global_k=32`,
`local_k=4`, two local clusters, a 16-entry hardwired head, and Hamming
threshold 0.125.

| Method | Description bpw | Output NMSE | Hardwired fraction |
|---|---:|---:|---:|
| Task-aware | 1.476458 | 0.0100788 | 0.162658 |
| Activation-matched | 1.480840 | 0.0132096 | 0.171211 |

The task-aware NMSE is 23.70% lower. The absolute error remains above the
declared `1e-3` quality gate.

## Perplexity Smoke Check

Only layer-0 `q_proj` is replaced. Each dataset uses 8 sequences of length
2,048, so this check is deliberately limited.

| Dataset | Original | Task-aware | Relative change | Matched | Relative change |
|---|---:|---:|---:|---:|---:|
| C4 | 40.726816 | 40.721837 | -0.0122% | 40.728939 | +0.0052% |
| WikiText-2 | 36.149074 | 36.182096 | +0.0913% | 36.134914 | -0.0392% |

All changes are below 0.1%, but the two datasets do not show a consistent
winner. These values do not override the held-out output-NMSE gate.

## RTL Validation

Two independent generators are retained:

- Python emits asynchronous active-low reset SystemVerilog.
- Chisel 7.11 emits synchronous active-low reset SystemVerilog through CIRCT.

Chisel constants include the original blocks, global/local heads, routes, and
fallbacks at elaboration time. CIRCT emission uses
`disallowLocalVariables,disallowPackedArrays`, the lowering options recommended
for Yosys-oriented Verilog generation in the
[CIRCT documentation](https://circt.llvm.org/docs/VerilogGeneration/).

| Generator | Representation | VCS tests | Comparisons | Result |
|---|---|---:|---:|---|
| Python | exact, Hamming 0 | 25 | 800 | PASS |
| Python | approximate, Hamming 0.125 | 25 | 800 | PASS |
| Chisel/CIRCT | approximate, Hamming 0.125 | 25 | 800 | PASS |

Each testbench compares direct RTL and hierarchical RTL against independently
computed Python references. The validated crop is 16 output rows by 8 input
groups with vector dimension 8. This is simulation evidence, not exhaustive
formal equivalence.

The Chisel output also passes local Verilator lint, Yosys
`read_verilog/proc/opt/check/stat`, and Icarus simulation.

## Design Compiler Results

All 11 controlled SCC28 TT 0.8 V, 25 C `compile_ultra` runs meet their clock
constraints. There are no DC errors, black boxes, `VER-318`, or unconstrained
endpoint findings.

### Python RTL

The exact Hamming-0 hybrid maps identically to direct RTL at 2 ns:

```text
area delta = 0.0%
QoR critical-path delta = 0.0%
```

For the approximate Hamming-0.125 design:

| Clock | Direct area | Hybrid area | Area delta | Direct QoR path | Hybrid QoR path | Path delta |
|---:|---:|---:|---:|---:|---:|---:|
| 2.0 ns | 5329.30 | 5454.54 | +2.35% | 1.9239 ns | 1.9364 ns | +0.65% |
| 1.6 ns | 5338.87 | 5457.44 | +2.22% | 1.5475 ns | 1.5281 ns | -1.25% |
| 1.3 ns | 5368.99 | 5494.23 | +2.33% | 1.2659 ns | 1.2639 ns | -0.16% |
| 1.0 ns | 6894.97 | 6778.42 | -1.69% | 0.9613 ns | 0.9730 ns | +1.22% |

`report_qor` critical-path length is the table's delay metric. The CSV also
retains `clock_period_minus_setup_wns_ns`; it must not be silently substituted
for the QoR path length.

The 1 ns area crossover is a timing-driven mapping result for this small crop,
not evidence of broad area improvement.

### Chisel RTL

At 2 ns, comparing modules emitted from the same Chisel project and reset
contract:

| Metric | Direct | Hybrid | Delta |
|---|---:|---:|---:|
| Total cell area | 5648.58 | 5607.00 | -0.74% |
| Combinational area | 4618.91 | 4509.29 | -2.37% |
| Noncombinational area | 1029.67 | 1097.71 | +6.61% |
| QoR critical path | 1.9020 ns | 1.9424 ns | +2.12% |
| Logic levels | 29 | 29 | 0 |

Python and Chisel absolute areas are not compared as a generator-quality
result because their reset styles differ.

### Automatic Optimization Evidence

The synthesis logs show that DC performs useful fixed-model simplification:

- exact direct and exact-hybrid RTL become identical mapped designs;
- all-zero output logic is removed and reported as the expected `LINT-52`;
- front-end `LINT-1` temporary cells disappear from final `check_design`;
- constant routes and unused arithmetic are propagated away;
- timing-driven remapping changes area/path trade-offs as the clock tightens.

These are synthesis optimizations of the fixed topology. They do not establish
post-layout area, power, or timing.

## Review Result

The generated review report passes all artifact, equivalence, RTL, and
synthesis health checks. Its only major scientific issue is the intended
negative result: the current hierarchy does not align model quality and
hardware benefit.

Power numbers are vectorless low-effort estimates and are intentionally
excluded from positive claims.

## Reproduction

```bash
python scripts/collect_hierarchical_vq_vcs.py \
  --manifest results/hierarchical_vq_v2/vcs_run_manifest.json \
  --archive-root <downloaded-eda-archive> \
  --output results/hierarchical_vq_v2/rtl_validation.csv

python scripts/collect_hierarchical_vq_dc.py \
  --manifest results/hierarchical_vq_v2/dc_run_manifest.json \
  --archive-root <downloaded-eda-archive> \
  --output results/hierarchical_vq_v2/dc_synthesis_sweep.csv \
  --comparisons results/hierarchical_vq_v2/dc_synthesis_comparisons.csv

python scripts/audit_hierarchical_vq_v2.py
python -m unittest discover -s tests -p "test_*.py"
```

## Next Experiment

The next version should jointly optimize:

```text
task distortion
+ hardwired entry frequency
+ selector/routing cost
+ direct fallback cost
```

The immediate target is not a larger codebook sweep. It is a trainable
hardware-aware routing objective that preserves the measured task-aware trend
while moving the quality and mapped-hardware optima toward the same point.
