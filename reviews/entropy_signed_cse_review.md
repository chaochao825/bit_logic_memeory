# Entropy/Signed-CSE Independent Review
Overall: PASS

## Major Issues
- None.

## Minor Issues
- Minor: `.gitignore:31`, `chisel_signed_cse/results/chisel_flow_status.csv:7`, `chisel_signed_cse/results/chisel_flow_status.csv:8`, `chisel_signed_cse/results/chisel_flow_status.csv:9` — the Chisel PASS rows cite `sbt_compile.log`, `sbt_test.log`, and `sbt_emit.log`, but `*.log` is globally ignored. Impact: a clean public checkout will not contain the raw log evidence referenced by the status CSV, weakening reproducibility/audit traceability. Recommended action: either commit sanitized Chisel logs via a narrow `.gitignore` exception or replace the log references with reproducible command lines plus recorded tool versions/checksums.

## Evidence Checked
- `scripts/run_signed_cse.py`: COPY/NEG and Signed CSE construction, consumed masks, reconstruction, matvec evaluators.
- `scripts/generate_signed_cse_rtl.py`: signed extension, negation, flat-port packing, testbench generation, static scan logic.
- `rtl/generated/ft_c00_l0_q_t16_h9eb2bc08_signed_cse.sv`: representative generated production RTL.
- `sim/generated/tb_ft_c00_l0_q_t16_h9eb2bc08.sv`: representative self-checking testbench and PASS logic.
- `chisel_signed_cse/src/main/scala/bitnet/HardwiredTernary.scala`, emitted Chisel RTL, and Chisel filelist.
- `results/*.csv` and `results/*.json` summaries for RTL equivalence, Signed CSE equivalence, synthesis, full-width/full-layer estimates, entropy/null model, and fault analysis.
- `docs/RESULTS.md`, `docs/FINAL_ANALYSIS.md`, `docs/SYNTHESIS_ANALYSIS.md`, `docs/REPRODUCIBILITY.md`, `README.md`.
- Hygiene scan for secrets/private paths and public artifact path redaction.

## Recommended Next Step
- Proceed with release after recording the finding disposition below.

## Finding Disposition
- Resolved before release: the Chisel flow now records replayable sbt commands,
  pinned sbt/Scala/Chisel versions, exit codes, and the local-only log policy in
  `chisel_flow_status.csv`; the public report no longer cites ignored log files.
