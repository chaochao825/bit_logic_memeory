# GitHub Evidence Manifest

Updated: 2026-08-10

This document defines what the Git repository publishes and what remains a
regenerable or externally hosted payload. Exclusion from Git is not a deletion:
all local artifacts remain in the working workspace.

## Published

| Class | Examples | Purpose |
|---|---|---|
| Source and tests | `scripts/`, `tests/`, Chisel/RTL sources | Reproduce algorithms, codecs, audits, and hardware generation. |
| Frozen configuration | `configs/`, `.research-control/experiments/protocols/` | Preserve candidate sets, seeds, splits, gates, and claim boundaries. |
| Compact result evidence | CSV, JSON, JSONL, Markdown, SHA-256 files under `results/` | Preserve accepted values, negative results, manifests, and run history. |
| Reviews | `reviews/` | Preserve independent findings and their resolutions. |
| Research decisions | `.research-control/`, `RESEARCH_HISTORY_LEDGER.md` | Preserve accepted, refuted, parked, and planned directions. |
| Historical paper source | `paper/rc_patc/` except build products | Preserve the superseded RC-PATC paper direction as research history. |

## Intentionally Not Published

| Class | Patterns | Reason and retained evidence |
|---|---|---|
| Model and dataset payloads | `*.safetensors`, `*.bin`, `*.pt`, `*.pth`, `*.ckpt` | Large external inputs; source names, ranges, shapes, and hashes are in manifests. |
| Executable experiment streams | `*.etpq`, `*.ctxpq`, `*.rcpidx`, `*.rcetpq`, `*.blmec` | Regenerable binary payloads with repeated copies across reviewed/superseded runs; file sizes and SHA-256 values remain in artifact manifests. |
| Intermediate arrays | `*.npz` | Regenerable partitions and null-control intermediates; accepted scalar/table outputs are in CSV/JSON. |
| Generated archives | `*.tar.gz` | Convenience copies of files already represented individually or by manifests. |
| EDA and language build products | `target/`, `build/`, generated verification trees, waveforms, logs | Tool-generated and often environment-specific; source, Tcl, summaries, and selected reviewed reports are versioned. |
| Paper build products | `paper/rc_patc/paper/build/`, `paper/rc_patc/paper/main.pdf` | Generated from `main.tex`; excluded to avoid duplicate binary history. |
| Trash | `trash/` | Local safety staging, never published. |

## Result Directory Policy

The compact records of superseded runs are retained when they explain why a
later result is authoritative. In particular:

- `entropy_constrained_task_pq_v1_20260730` preserves the compact evidence from
  the failed first ETPQ review. Its executable bytes and rate accounting were
  valid, but its centroid/local-optimum claim and convergence evidence were
  not. V2 is the authoritative corrected release;
- `row_conditioned_index_prior_v1_*` records the progression from standalone
  index coding to integrated and reviewed full streams;
- `context_prior_multilayer_v1_crop*` records the synchronized-maxT review
  correction; only `crop_syncmaxt_final` is authoritative;
- `sfct_frontier_v1/v2/v3` records the invalid initial audit and the fail-closed
  identity repair; only V3 / `EXP-002` is authoritative;
- Source-Function has a 71-entry authoritative remote manifest. The GitHub
  workspace contains and rechecks 54 entries; the other 17 are 14 max-30/
  max-80 failed-fit logs or protocol snapshots and three task-signal manifests
  retained on server 210. Their identities remain in the published manifest,
  and the immutable retry policy is documented in
  `docs/SOURCE_FUNCTION_TRANSFER_PROTOCOL.md`;
- the locally retained allocator preflight failure is documented under
  `results/source_function_transfer_v1/failed_attempts/`.

## Integrity Contract

The primary accepted result directories contain source and representation
digests, physical byte counts, and artifact manifests. A Git checkout can audit
the compact evidence and regenerate omitted payloads when the external model
and dataset inputs are available. GitHub alone is not represented as a complete
binary experiment archive.

No credential, model weight, dataset sample, private SSH key, or EDA license
payload is intended to be committed.

Immutable executed configs and compact result records may retain absolute
workstation/server paths and account names as provenance. They are not runtime
configuration defaults and contain no passwords, keys, or tokens. Rewriting
them would alter executed protocol snapshots and, in some cases, recorded
hashes; new runs should prefer repository-relative or `external://` identities.
