# Attention-Adaptive Full-Matrix Audit

**Audit verdict: PASS**

## Checks

- `protocol_snapshot_exact`: **PASS**
- `all_28_endpoint_details_present`: **PASS**
- `no_fallback`: **PASS**
- `ternary_counts_complete`: **PASS**
- `dispatch_matches_protocol`: **PASS**
- `all_real_streams_roundtrip`: **PASS**
- `real_rate_accounting_exact`: **PASS**
- `endpoint_csv_matches_details`: **PASS**
- `control_count_exact`: **PASS**
- `all_control_streams_roundtrip_and_provenance`: **PASS**
- `control_aggregates_recomputed`: **PASS**
- `published_gate_metrics_recomputed`: **PASS**
- `published_gate_checks_recomputed`: **PASS**
- `gate_failure_and_ecvq_closure_correct`: **PASS**
- `benchmark_summary_recomputed`: **PASS**
- `sequential_decode_benchmark_recomputed`: **PASS**
- `no_conditional_ecvq_artifact`: **PASS**
- `remote_endpoint_bundle_sha256`: **PASS**

## Recomputed Decision

- Confirmation q/k/v gain: `0.113227604 bpw`
- Confirmation all-projection gain: `0.028072960 bpw`
- Matched-marginal q95 margin: `0.116999466 bpw`
- Per-row-shuffle q95 margin: `0.004256178 bpw`
- Frozen full gate: **FAIL**
- Conditional ECVQ was correctly not run.

## Runtime Boundary

- Complete bytes saved: `1529901` (`2.136%`)
- Sequential global decode medians: `26.789293 s`
- Sequential adaptive decode medians: `31.195902 s`
- Sequential adaptive overhead: `4.406609 s`
- Sequential I/O break-even: `0.347183 MB/s`
- Adaptive-slower endpoints: `12/12`
- No inference-compute acceleration is supported by this experiment.

The matched-marginal control is an empirical-count-conditional iid null implemented as a uniform permutation of all trits. The per-row shuffle preserves every row histogram. Under the frozen codebooks and current rate metric, its near-real gain shows that row composition alone is sufficient to retain almost all of the observed contextual-rate benefit; this is not a general statement about distortion or task quality.

## Audit Scope

- Type: `local metadata and aggregate recomputation`
- Verified here: protocol digest, endpoint/control cardinality, serialized accounting, gate equations, aggregate rates, and benchmark arithmetic.
- Limitation: checkpoint tensors and remote CTXPQ payloads are not present in this compact local bundle, so their serialized round-trip and provenance booleans are trusted by this script.
