# Remote Execution Notes

## Workspace Fallback

The requested `/home/bit_logic_memory` directory could not be created on server 210:

```text
mkdir: cannot create directory '/home/bit_logic_memory': Permission denied
```

The SSH account owns `/home/wangmeiqi` but not `/home`, and non-interactive sudo was unavailable. The run therefore used:

```text
/home/wangmeiqi/bit_logic_memory
```

The checkpoint and conda environment remained the requested existing artifacts. No source fallback was used.

## Recovered Probe Failures

The first full `layer0_q_proj` probe stopped because the audit asserted that control indices must remain numerically identical after stream canonicalization. Canonicalization may reorder or remove unused code IDs without changing reconstruction. The corrected check verifies reconstruction identity and proves that every canonical codeword comes from the frozen real-trained codebook.

The failed artifacts were moved to:

```text
/home/wangmeiqi/bit_logic_memory/trash/20260805-174347-attention-adaptive-canonical-fix
```

The second probe completed control encoding but stopped while serializing an obsolete held-out metric name. The runner was corrected to use `heldout_net_gain_bits/bpw`, matching the current scorer contract, and a regression test was added.

Those artifacts were moved to:

```text
/home/wangmeiqi/bit_logic_memory/trash/20260805-174754-attention-adaptive-score-key-fix
```

The third probe passed, and the same endpoint result was reused by the 16-worker complete run. No failed artifact was deleted.

## Final Environment

```text
Python       3.10.19
NumPy        1.26.4
PyTorch      2.2.2+cpu
safetensors  0.7.0
```

`RUN_COMMAND.txt` records the command that first created the immutable result directory. The complete probe, resume, merge, and post-gate benchmark provenance is documented in `RUN_HISTORY.md`; future runner invocations append machine-readable records to `RUN_HISTORY.jsonl`. Machine metadata is stored in `runtime_environment.json`.
