# RC-PATC Experiment Interface

This directory contains generated runner scaffolding, not authoritative experiment code or results.
The current paper is evidence-first: verified measurements remain in the repository-level `results/`
directories named by `../paper/brief/evidence-matrix.csv`.

The executable contract for unfinished work is:

- `../paper/notes/design/experiment-matrix.csv`: experiment IDs, baselines, metrics, and acceptance gates.
- `../paper/plan/router-decision.md`: fail-closed projection/layer selection policy.
- `../paper/issues/*.csv`: dependency and completion state.

`train.py`, `evaluate.py`, and `run_all.py` are generic placeholders and must not be cited as an
implementation of RC-PATC. Before running a closure experiment, replace the relevant placeholder with
the existing repository pipeline, preserve the frozen gate, and write machine-readable outputs to
`../paper/results/`. Never populate a paper result from a dry run or an unverified scaffold output.
