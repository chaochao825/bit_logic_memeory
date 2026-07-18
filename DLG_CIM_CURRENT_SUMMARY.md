# DLG-CIM Exact Hardwire and Signed CSE Summary

This retained filename summarizes the exact-hardwire/Signed-CSE stage. For the
cross-stage current status, see
[Current Methods and Results](CURRENT_METHODS_AND_RESULTS.md).

## 1. Commands Used

```bash
python scripts/run_entropy_reuse_analysis.py ...
python scripts/run_signed_cse.py ...
python scripts/generate_signed_cse_rtl.py ...
python scripts/run_chisel_signed_cse_flow.py ... --run-sbt
python scripts/run_fault_amplification.py ...
python scripts/generate_full_width_probe.py ...
python scripts/run_eda_sweep.py ...
python scripts/summarize_synthesis.py --repo-root .
python scripts/verify_mapping_artifacts.py
python -m unittest discover -s tests -p "test_*.py"
```

Complete public command lines are in
[docs/REPRODUCIBILITY.md](docs/REPRODUCIBILITY.md).

## 2. Data And Layers

- Model: `BitNet-b1.58-2B-4T-bf16`
- Layers: 0, 10, 20, 29
- Projections: q/k/v/o/up/down
- Entropy/null analysis: 24 tensors, 48 representative `256x512` crops
- Signed CSE analysis: 48 representative `32x128` crops
- RTL/DC crop study: 12 fixed `16x64` crops, tile 8 and tile 16
- Full-width scale probe: one real layer-0 q_proj row, shape `1x2560`

## 3. Key Results

- Mean exact nonzero-weighted COPYNEG reuse is `9.76%` at tile 8,
  `0.355%` at tile 16, and effectively zero by tile 64/128.
- Strict per-row shuffle-null median useful-reuse Z-score is `0.97` at tile
  8, so broad learned exact-segment redundancy is not supported.
- Signed CSE reduces the FA-equivalent structural proxy by `37.84%` to
  `42.61%`, depending on tile size.
- Standard-cell Signed CSE average changes:
  - tile 8: mapped area grows `5.56%`, delay improves `11.97%`, and
    vectorless power grows `11.45%`;
  - tile 16: mapped area grows `3.60%`, delay improves `9.83%`, and
    vectorless power grows `11.36%`.
- The real `1x2560` Direct row maps to `22,794` cells,
  `29,892.744` library area units, `1.704 ns`, and `7.120 mW`
  vectorless power.
- Linear replication to 2,560 output rows gives a first-order Direct estimate
  of `58,352,640` cells and `76,525,425.498` library area units. This is not
  full-layer placement or routed PPA.

## 4. Pass/Fail Summary

```text
Ternary and mapping correctness:    PASS
Python exact equivalence:           PASS
Generated SystemVerilog:            PASS
Chisel compile/test/emit:           PASS
VCS Chisel RTL validation:          PASS
Design Compiler health gate:        PASS, 54/54 crop rows + full-width probe
Broad exact COPYNEG opportunity:    Negative
Signed CSE structural opportunity:  Positive
Mapped delay opportunity:           Positive/Mixed
Mapped area and power opportunity:  Negative on average
Physical PPA claim:                 Not made
```

## 5. Next Recommended Experiment

Build a synthesis-calibrated adaptive selector that keeps Direct as the
fallback and accepts a COPYNEG or Signed CSE node only when predicted library
area, delay, fanout, and distance cost is positive. Re-run the same crop set
and full-width probe before attempting larger groups, pipelining, or physical
design.
