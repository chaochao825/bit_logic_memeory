# Frozen Submission-Closure Protocol

This contract applies to the planned cross-layer and cross-model experiments. It must be
materialized as a machine-readable manifest before any new candidate is fit. Gate values may not
be changed after seeing selection or final results.

## Checkpoints

- Development checkpoint: `1bitLLM/bitnet_b1_58-3B`.
- Generalization checkpoint: `microsoft/bitnet-b1.58-2B-4T`, using the released packed native-
  ternary weights.
- Record repository revision, file list, tensor shapes, tokenizer revision, and SHA-256 digests
  before source fitting. Any source mismatch fails closed.

## Language-Model Splits

Use WikiText-2 test and C4 validation with the checkpoint tokenizer and non-overlapping contiguous
2,048-token blocks.

- The eight sequences used by the current layer-0 screen are development-only.
- Selection: 32 new blocks per corpus, disjoint from development.
- Final: 64 further blocks per corpus, disjoint from development and selection.
- Freeze dataset revisions, document order, token offsets, and block hashes before fitting.
- Candidate generation and beam search may inspect selection only. Evaluate the chosen assignment
  once on final.

## Untouched Downstream Suite

Use the public task definitions, shots, and metrics reported for BitNet b1.58 2B4T:

- ARC-Challenge: 0-shot normalized accuracy.
- ARC-Easy: 0-shot normalized accuracy.
- OpenBookQA: 0-shot normalized accuracy.
- BoolQ: 0-shot accuracy.
- HellaSwag: 0-shot normalized accuracy.
- PIQA: 0-shot normalized accuracy.
- WinoGrande: 0-shot accuracy.

Record evaluation-harness commit, task configuration, prompt hashes, and per-example outputs.
Do not use these task results for candidate search.

## Acceptance Gates

A cross-layer RC-PATC assignment is positive only when all conditions hold:

1. The unified physical container is at least 5% smaller than the all-exact unified baseline.
2. Relative PPL increase is at most 1% on each final corpus.
3. Macro-average downstream accuracy loss is at most 1.0 percentage point.
4. No individual downstream task loses more than 2.0 percentage points.
5. Every exact stream, selected lossy stream, mode map, and container digest round-trips.
6. All codebooks, probability tables, labels, states, framing, padding, digests, and mode metadata
   are included in the byte count.

The same gates apply to the second checkpoint without retuning. Failure is a bounded negative result,
not permission to weaken the gate. Runtime and PPA remain separate claims with separate experiments.

## Exact-Attribution Boundary

Current exact-codec shuffle and higher-order evidence uses deterministic `64x3200` Q/K/V crops.
Full-projection exact attribution requires EXP-15. Until that experiment runs, only the contextual
PQ-index attribution may be described as full-matrix evidence.
