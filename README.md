# Bit Logic Memory

This repository evaluates a fixed-model implementation of ternary BitNet
weights. A weight matrix is compiled into combinational arithmetic topology
instead of being exposed as a runtime SRAM, ROM, register file, or weight port.

```text
W = +1  -> add the activation
W = -1  -> subtract the activation
W =  0  -> emit no contribution
```

The current flow uses real `BitNet-b1.58-2B-4T-bf16` checkpoint tensors and
compares three exact implementations:

1. **Direct hardwire**
   Every nonzero ternary coefficient becomes a signed activation term.
2. **Exact COPYNEG fusion**
   Equal or negated column segments inside a row tile share one base segment
   after an `x_i + x_j` or `x_i - x_j` activation pre-operation.
3. **Binary Signed CSE**
   Repeated signed activation pairs are shared across only the output rows
   where their two source weights match exactly.

There is no approximation, residual, runtime weight memory, or hardened
shared-decoder claim in this experiment.

## Current Verdict

| Question | Result |
|---|---|
| Ternary conversion is exactly `{-1,0,+1}` | PASS |
| Python reconstruction and matvec equivalence | PASS |
| Generated SystemVerilog equivalence | PASS, zero mismatch |
| Chisel compile, ChiselSim, and RTL emission | PASS |
| Chisel-emitted RTL under VCS | PASS, 1,776 comparisons |
| Standard-cell elaboration and mapping | PASS for the audited sweep |
| Broad exact COPYNEG opportunity | Negative beyond short row tiles |
| Binary Signed CSE structural opportunity | Positive |
| Mapped area/power benefit | Mixed to Negative so far |
| Mapped combinational delay benefit | Often Positive, case-dependent |

Functional validation does not imply physical PPA improvement. Reported DC
power is vectorless low-effort estimation, and full-layer values are explicitly
marked as first-order logic estimates rather than placed-and-routed results.

## When Reuse Is Legal

For row tile `[r0:r1)`, define:

```text
c_j = W[r0:r1, j]
```

An exact pair is reusable only when:

```text
COPY: c_j =  c_i
NEG:  c_j = -c_i
```

Then:

```text
COPY: W_i*x_i + W_j*x_j = W_i*(x_i + x_j)
NEG:  W_i*x_i + W_j*x_j = W_i*(x_i - x_j)
```

Each segment participates in at most one selected K=2 pair. The raw reuse
ratio is:

```text
reuse_ratio = 2 * selected_pair_count / total_column_segments
```

This metric counts all-zero segment pairs, which are legal but remove no
nonzero arithmetic. The more useful companion metric is:

```text
nonzero_weighted_reuse =
    eliminated_nonzero_weight_terms / direct_nonzero_weight_terms
```

Across 48 fixed representative crops, mean raw reuse is `26.97%` at tile 8,
while mean nonzero-weighted reuse is `9.76%`. At tile 16 the useful value falls
to `0.355%`, and it is effectively zero by tile 64/128. Shuffle-null analysis
therefore does not support a broad learned exact-segment codebook claim.

## Evidence Map

- [Current one-page summary](DLG_CIM_CURRENT_SUMMARY.md)
- [Theory and reuse definitions](docs/THEORY.md)
- [Method and experiment selection](docs/METHOD.md)
- [Current results](docs/RESULTS.md)
- [Final analysis and next experiment](docs/FINAL_ANALYSIS.md)
- [Standard-cell synthesis analysis](docs/SYNTHESIS_ANALYSIS.md)
- [Fault amplification analysis](docs/FAULT_ANALYSIS.md)
- [RTL arithmetic and interface contract](docs/RTL_CONTRACT.md)
- [Reproducibility commands](docs/REPRODUCIBILITY.md)
- [Mandatory independent review gates](docs/REVIEW_GATES.md)
- [Related work notes](docs/RELATED_WORK.md)
- [Chisel implementation](chisel_signed_cse/README.md)

Machine-readable artifacts are under [`results/`](results), generated mappings
under [`mapping/`](mapping), SystemVerilog under [`rtl/`](rtl), and
self-checking testbenches under [`sim/`](sim).

## Quick Checks

```bash
python -m unittest discover -s tests -p "test_*.py"
```

The full real-weight and EDA commands are documented in
[docs/REPRODUCIBILITY.md](docs/REPRODUCIBILITY.md). Model checkpoints, private
EDA libraries, credentials, build caches, logs, and archived netlists are not
published.

## Historical Context

The earlier shared-decoder logic-memory experiment remains available under
`results/legacy_shared_decoder/`. Its aggregate conclusion was Negative: no
non-raw aggregate configuration achieved total storage below `1.58 bpp`.
The current work therefore studies fixed-model arithmetic topology, not a
renewed compression-below-1.58 claim.

## License

No open-source license has been selected yet. Do not assume redistribution
rights beyond what the repository owner explicitly grants.
