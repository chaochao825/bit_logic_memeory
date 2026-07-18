# Bit Logic Memory

This repository studies fixed-model ternary BitNet arithmetic. The current
main line uses ternary vector quantization (VQ) so that repeated weight blocks
are represented by indices into a small fixed codebook:

```text
W_hat[r, g] = C[I[r, g]]
C in {-1, 0, +1}^{K x d}
```

The matrix-vector product is evaluated without reconstructing scalar weights:

```text
p[g, k] = dot(C[k], x[g])
y[r] = sum_g p[g, I[r, g]]
```

Each codebook dot product is compiled into hardwired add/subtract/skip
arithmetic. Signed common-subexpression elimination (CSE) shares exact
`x_i + x_j` and `x_i - x_j` terms across codewords. Runtime data contains VQ
indices, not scalar ternary weights.

For a single cross-stage view of the direct hardwired, pair-fusion, Signed
CSE, VQ, hierarchical VQ, and streaming side experiments, see
[Current Methods and Results](CURRENT_METHODS_AND_RESULTS.md). It records the
metric definitions and claim boundaries used below.

## Research Progression

| Stage | Functional result | Scientific or hardware result |
|---|---|---|
| Shared decoder + residual | Audited | Negative at aggregate `1.58 bpw` gate |
| Direct hardwire + K=2 COPY/NEG | PASS | Small-tile local reuse only; broad reuse Negative |
| Exact Signed CSE | PASS | Structural Positive; mapped QoR Mixed |
| Hardwired ternary VQ | PASS | High-reuse amortization Conditional Positive; quality NO-GO |
| Hierarchical VQ V2 | PASS | Task-aware trend Positive; joint result Negative |
| Streaming hybrid state V0 | Component checks PASS | Separate side study; Mixed/Negative |

## Hierarchical VQ V2

A later mainline stage adds a task-aware hierarchy:

```text
global ternary codebook
+ group-cluster-local codebooks
+ frequency-ranked hardwired head
+ exact direct fallback
```

Against an activation-matched control, task-aware training wins held-out NMSE
on 38 of 48 approximate pairs and reduces the median NMSE by 23.95%. The
scientific result is still a joint Negative: no approximate row reaches both
`description_bpw < 1.58` and `output_nmse < 1e-3`.

Python and Chisel/CIRCT fixed-model RTL both pass independent VCS
testbenches. All 11 controlled Design Compiler rows are
`PASS_WITH_WAIVER`; 10 carry the documented minimum-capacitance waiver.
Mapped area/latency results are Mixed and remain pre-layout estimates.

## Current Verdict

The implementation and RTL flow are functionally validated, but the present
VQ models do not pass the joint model-quality gate.

| Question | Result |
|---|---|
| Ternary extraction and artifact hashing | PASS |
| Complete rate accounting | PASS |
| Configurations below `1.2 bit/weight` | 2,218 / 2,400 |
| Joint `bpw < 1.2` and output `NMSE < 1e-3` | 0 / 2,400 |
| Selected single-projection model-level perplexity gate | FAIL |
| Python-generated RTL mapping reconstruction | PASS |
| Python + Chisel VCS validation | PASS, 34,304 comparisons |
| Yosys generic mapping | PASS, 7 / 7 designs |
| Design Compiler codebook engines | PASS, 9 / 9 |
| Design Compiler scalar comparison rows | WARN, 5 / 5 (`LINT-1`) |
| Integrated VQ tile area break-even | Conditional Positive at high reuse |
| V2 fair task-aware NMSE wins | 38 / 48 approximate pairs |
| V2 joint `bpw < 1.58`, `NMSE < 1e-3` | 0 / 48 |
| V2 Python + Chisel VCS | PASS, 3 / 3 runs |
| V2 controlled Design Compiler runs | `PASS_WITH_WAIVER`, 11 / 11 |
| Overall VQ + hardwired codebook GO | NO-GO |

The best evaluated point below `1.2 bpw` is activation-aware `d=8, K=64`
with 10% exact escape correction:

```text
practical_bpw = 1.120673
output_nmse   = 0.028842
output_cosine = 0.992473
```

It is much better than weight-MSE VQ, but still far from the `1e-3` output
NMSE gate. The no-escape version reaches `0.917934 bpw` with output NMSE
`0.047732`.

## Streaming Hybrid State V0

The `exp/streaming-hybrid-state-v0` branch also contains a separate causal
video-state probe. It compares simple/Fourier predictors, raw and residual
multi-bit PQ, threshold/tree/MLP/DLGN controllers, and their open-loop
combination on the same 30-clip frozen-hidden corpus.

Its scientific result is intentionally split:

| Component | Result |
|---|---|
| Fourier predictor versus EMA | Negative |
| Residual VQ | Mixed |
| Hardened DLGN controller | Negative |
| Combined bounded-state representation | Mixed |
| Conditional visual compute | Negative |
| End-to-end Video-LLM quality | Unvalidated |

The strongest observation is that raw PQ4 reaches cosine `0.9835/0.9887`,
well above scalar INT4 at `0.9038/0.9368`. No learned policy reduces the true
encoder-required rate below 30%, because both innovation and refresh need the
current hidden state.

## Hardware Result

For the real layer-0 `q_proj`, `d=16, K=64` codebook, the width-aware
hardwired VQ tile is compared with a runtime 2-bit ternary arithmetic baseline
under the same 2 ns Design Compiler constraint:

| Reused rows `R` | Scalar area | VQ area | VQ area change | Scalar delay | VQ delay |
|---:|---:|---:|---:|---:|---:|
| 8 | 3,613.93 | 8,605.93 | +138.13% | 1.568 ns | 1.412 ns |
| 32 | 14,157.99 | 17,192.57 | +21.43% | 1.779 ns | 1.680 ns |
| 64 | 28,274.78 | 27,982.71 | -1.03% | 1.979 ns | 1.832 ns |
| 128 | 66,755.18 | 50,329.06 | -24.61% | 1.982 ns | 1.991 ns |

This is a synthesis-stage arithmetic-boundary comparison, not post-layout
PPA. Reported power is vectorless low-effort estimation. The hardware-positive
`d=16` codebook is also highly lossy (`output NMSE = 0.80536`), so it is not an
overall positive model result.

## Implementations

- Python VQ training: weight MSE, activation-aware, and product VQ.
- Task-aware hierarchical VQ: global/local codebooks, Fisher-style row
  importance, frequency-aware heads, and exact direct fallback.
- Practical rate accounting: indices, entropy, codebook, metadata, palettes,
  escape bitmap, and exact escape payload.
- Python RTL generation: direct, Signed CSE, width-aware Signed CSE,
  selectors, integrated VQ tiles, scalar baselines, and testbenches.
- Chisel 7.11 implementation: elaboration-time codebook and CSE constants,
  CIRCT-emitted synthesizable SystemVerilog, and an independent VCS testbench.
- EDA automation: explicit source closures, automatic top selection,
  per-connection environment initialization, archived logs/reports, strict
  warning classification, and malformed-payload recovery.

Hardwired VQ production RTL has no scalar weight SRAM/ROM or runtime scalar
weight port, and no file I/O, `initial`, dynamic array, DPI, or
simulation-only shortcut. The separately labeled scalar comparison module
does expose runtime 2-bit ternary coefficients by design.

## Evidence Map

- [VQ theory and rate accounting](docs/VQ_THEORY.md)
- [Hardwired architecture and synthesis boundary](docs/VQ_HARDWARE_ARCHITECTURE.md)
- [Final VQ analysis](docs/VQ_FINAL_ANALYSIS.md)
- [Hierarchical VQ V2 method and results](docs/HIERARCHICAL_VQ_V2_RESULTS.md)
- [Hierarchical VQ V2 review](reports/HIERARCHICAL_VQ_V2_REVIEW.md)
- [Reproducibility commands](docs/REPRODUCIBILITY.md)
- [Mandatory review gates](docs/REVIEW_GATES.md)
- [One-page current summary](VQ_HARDWIRED_CODEBOOK_SUMMARY.md)
- [Chisel implementation](chisel_vq_codebook/README.md)
- [Chisel hierarchical VQ implementation](chisel_hierarchical_vq/README.md)
- [One-page V2 summary](HIERARCHICAL_VQ_V2_SUMMARY.md)
- [Streaming hybrid-state analysis](docs/STREAMING_HYBRID_STATE_V0_ANALYSIS.md)
- [Streaming related-work positioning](docs/STREAMING_HYBRID_STATE_RELATED_WORK.md)
- [Streaming one-page summary](STREAMING_HYBRID_STATE_V0_SUMMARY.md)

Machine-readable results are under [`results/`](results), codebook mappings
under [`mapping/vq_codebook/`](mapping/vq_codebook), generated SystemVerilog
under [`rtl/`](rtl), and self-checking testbenches under [`sim/`](sim).

## Quick Check

```bash
python -m unittest discover -s tests -p "test_*.py"
python -m unittest discover -s streaming_hybrid_state/tests -p "test_*.py"
```

The current regressions discover 123 tests (110 in the hardware/VQ suite and
13 streaming-state tests). All 123 pass in the release verification
environment; environments without the optional dependency may report 122
passes and one environment-dependent skip.
Original model checkpoints, training `.npz` payloads, activations, private EDA
libraries, credentials, build caches, simulator logs, and archived netlists
are not published. Generated Chisel/SystemVerilog intentionally contains the
selected fixed ternary codebooks and weight crops needed to audit the hardware;
their redistribution remains subject to the upstream model terms.

## Historical Context

Earlier experiments remain in the repository:

- shared-decoder logic-memory compression was aggregate Negative: no non-raw
  aggregate row fell below the `1.58 bpp` reference;
- exact whole-matrix COPY/NEG reuse was weak beyond short row tiles;
- whole-matrix Signed CSE reduced structural terms but had mixed mapped PPA.

Those results motivated the current codebook-centric direction. They are not
combined with the VQ results to make a stronger claim.

## License

No open-source license has been selected. Do not assume redistribution rights
beyond what the repository owner explicitly grants.
