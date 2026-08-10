# Ternary BitNet Lossless Entropy Codec Comparison

## 1. Executive Summary

- Every reported `PASS` stream was encoded, decoded, checksum-verified, and compared bit-exactly with its source matrix.
- Rates include payload, transmitted probability models, row/framing fields, byte padding, container header, source SHA-256, and encoded-stream SHA-256.
- Generic compressor frame metadata and probability tables are opaque but included wholesale in their compressed payload bytes.
- Probability model and entropy engine are reported separately: arithmetic and rANS should be rate-near-equivalent under the same static model, while their deployment behavior differs.
- Row-cluster rANS transmits cluster assignments and shared histograms; no target-fitted table or assignment is treated as free.
- These are weight-storage results. They do not establish hardwired RTL area, power, or timing benefits.

## 2. Best Complete Streams

| Projection | Best codec | Complete bpw | Best base3+generic | Per-row enumerative bound | Gap to bound |
|---|---|---:|---:|---:|---:|
| k_proj | `per_row_enumerative` | 1.248009 | `base3_zstd` 1.334073 | 1.246381 | +0.001628 |
| q_proj | `per_row_enumerative` | 1.283430 | `base3_zstd` 1.371164 | 1.281796 | +0.001634 |
| v_proj | `per_row_enumerative` | 1.260454 | `base3_zstd` 1.337610 | 1.258833 | +0.001621 |

The per-row enumerative bound is conditional on explicitly transmitting each row's ternary counts. It is a model-class benchmark, not a universal Kolmogorov lower bound for one fixed tensor.

## 3. Real-Weight Codec Matrix

| Projection | Codec | Model | Engine | Complete bpw | Model bpw | Payload bpw | Encode s | Decode s |
|---|---|---|---|---:|---:|---:|---:|---:|
| k_proj | `per_row_enumerative` | exact per-row type class | enumerative | 1.248009 | 0.007188 | 1.239348 | 20.2360 | 19.9149 |
| k_proj | `row_cluster_rans_k16` | sixteen shared row-histogram clusters | byte rANS | 1.264202 | 0.000059 | 1.252813 | 3.0549 | 3.5961 |
| k_proj | `per_row_rans` | quantized per-row histogram | byte rANS | 1.268962 | 0.007188 | 1.251390 | 3.1899 | 3.7480 |
| k_proj | `base3_zstd` | byte/dictionary context | Zstd | 1.334073 | 0.000000 | 1.334001 | 3.4852 | 1.7641 |
| k_proj | `global_rans` | quantized global ternary histogram | byte rANS | 1.533656 | 0.000004 | 1.533580 | 3.0554 | 3.6331 |
| k_proj | `base3_raw` | fixed radix-3 packing | packing | 1.600072 | 0.000000 | 1.600000 | 3.1293 | 1.7998 |
| q_proj | `per_row_enumerative` | exact per-row type class | enumerative | 1.283430 | 0.007188 | 1.274764 | 20.6364 | 20.2618 |
| q_proj | `row_cluster_rans_k16` | sixteen shared row-histogram clusters | byte rANS | 1.299523 | 0.000059 | 1.288133 | 3.0498 | 3.5832 |
| q_proj | `per_row_rans` | quantized per-row histogram | byte rANS | 1.304384 | 0.007188 | 1.286812 | 3.3166 | 3.8602 |
| q_proj | `base3_zstd` | byte/dictionary context | Zstd | 1.371164 | 0.000000 | 1.371092 | 3.4328 | 1.7609 |
| q_proj | `global_rans` | quantized global ternary histogram | byte rANS | 1.529642 | 0.000004 | 1.529566 | 3.4051 | 3.9469 |
| q_proj | `base3_raw` | fixed radix-3 packing | packing | 1.600072 | 0.000000 | 1.600000 | 3.1825 | 1.7586 |
| v_proj | `per_row_enumerative` | exact per-row type class | enumerative | 1.260454 | 0.007188 | 1.251801 | 19.5884 | 19.3108 |
| v_proj | `row_cluster_rans_k16` | sixteen shared row-histogram clusters | byte rANS | 1.276494 | 0.000059 | 1.265105 | 3.0600 | 3.5708 |
| v_proj | `per_row_rans` | quantized per-row histogram | byte rANS | 1.281495 | 0.007188 | 1.263923 | 3.2109 | 3.7400 |
| v_proj | `base3_zstd` | byte/dictionary context | Zstd | 1.337610 | 0.000000 | 1.337538 | 3.4226 | 1.7591 |
| v_proj | `global_rans` | quantized global ternary histogram | byte rANS | 1.451405 | 0.000004 | 1.451329 | 3.0628 | 3.6256 |
| v_proj | `base3_raw` | fixed radix-3 packing | packing | 1.600072 | 0.000000 | 1.600000 | 3.1182 | 1.7596 |

Runtime is Python-reference timing and must not be used as a GPU throughput claim.

## 4. Source-Model Boundaries

| Projection | Global H | Per-row H | Per-row type class | Count model | Complete enumerative bound | Zero/sign chain error |
|---|---:|---:|---:|---:|---:|---:|
| k_proj | 1.533577 | 1.242648 | 1.239193 | 0.007188 | 1.246381 | 0.000e+00 |
| q_proj | 1.529563 | 1.278104 | 1.274608 | 0.007188 | 1.281796 | 1.863e-09 |
| v_proj | 1.451326 | 1.255192 | 1.251645 | 0.007188 | 1.258833 | 0.000e+00 |

`H(W) = H(nonzero-mask) + P(nonzero) H(sign | nonzero)` holds to numerical precision. Therefore zero/sign factorization alone cannot beat the same ideal probability model; gains require better contexts, cheaper implementation, or both.

### Universal context diagnostics

KT code length includes universal-model redundancy and does not transmit a fitted target probability table.

| Projection | Ternary KT o0 | Ternary KT o1 | Ternary KT o2 | Zero/sign KT o0 | Zero/sign KT o1 | Zero/sign KT o2 |
|---|---:|---:|---:|---:|---:|---:|
| k_proj | 1.246288 | 1.250841 | 1.260736 | 1.246254 | 1.248751 | 1.252883 |
| q_proj | 1.281743 | 1.286353 | 1.296468 | 1.281724 | 1.284238 | 1.288457 |
| v_proj | 1.258831 | 1.263472 | 1.273598 | 1.258815 | 1.261347 | 1.265667 |

Orders 1 and 2 are worse than order 0 after universal-model redundancy. Executable shuffle invariance is claimed only when the corresponding null sources are present in this run; a focused real-only run leaves that attribution to the frozen null-control experiment.

## 5. Null-Control Diagnostics

The table reports `real bpw - mean(null bpw)`. A negative value means the real ordering is easier to code than that null under the selected complete codec.

| Projection | Codec | Matched-marginal iid | Per-row shuffle | Zero-mask/sign shuffle |
|---|---|---:|---:|---:|
| k_proj | `per_row_enumerative` | +nan | +nan | +nan |
| k_proj | `per_row_rans` | +nan | +nan | +nan |
| k_proj | `row_cluster_rans_k16` | +nan | +nan | +nan |
| q_proj | `per_row_enumerative` | +nan | +nan | +nan |
| q_proj | `per_row_rans` | +nan | +nan | +nan |
| q_proj | `row_cluster_rans_k16` | +nan | +nan | +nan |
| v_proj | `per_row_enumerative` | +nan | +nan | +nan |
| v_proj | `per_row_rans` | +nan | +nan | +nan |
| v_proj | `row_cluster_rans_k16` | +nan | +nan | +nan |

Interpretation rules:

- Per-row enumerative/arithmetic/rANS remaining unchanged after per-row shuffle means their gain comes from row histograms, not column order.
- A context codec must beat its per-row-shuffle distribution before claiming horizontal dependency.
- Zero-mask/sign shuffle preserves zero positions and row counts; a real advantage against it isolates sign-order structure more narrowly.

## 6. GPU and Hardware Triage

| Priority | Route | Why | Main limitation |
|---:|---|---|---|
| 1 | Per-row or row-cluster rANS/tANS | Independent streams map to warps; table decode; rate approaches arithmetic under the same model | Per-row state and table metadata; normalized frequencies |
| 2 | Fixed short-block ternary table code | Coalesced fixed-size access and direct fused unpack-to-GEMM | Integer/block redundancy above entropy bound |
| 3 | Zero-mask + packed sign bitplanes | Simple binary operations, predictable memory access, useful for sparse corrections | Factorization alone gives no information-theoretic gain |
| 4 | Zstd/GDeflate/ANS through GPU libraries | Mature batched GPU decompression baseline | Generic byte model may miss ternary row statistics; fusion/random access costs |
| 5 | Arithmetic/range coding | Strong CPU/reference rate | Serial dependency and carry/renormalization make fused GPU decode harder |
| 6 | Enumerative/CTW-style rich contexts | Near-bound diagnostics or specialized hardware candidates | Rank/unrank or adaptive tree state is serial and control-heavy |

Promising custom-hardware tags: multi-lane tANS/rANS fused with ternary MAC, row-cluster frequency-table decoders, short-block enumerative lookup, and bitmap/sign sparse-correction decode. These require synthesis and throughput experiments before any PPA claim.

## 7. Consequences for VQ/PQ

- Every exact VQ/PQ residual stream must now compare against the best complete direct entropy stream in this report, not only base3+zlib.
- Approximate VQ/PQ indices should be entropy-coded and charged for index probability tables, codebooks, padding, and headers.
- Entropy-constrained assignment should optimize a task distortion plus an estimated `-log2 p(index)` rate term; sparse corrections must include positions, values, row pointers, and alignment.
- There is no single universally best codec. The best measured stream is conditional on this tensor crop, model class, framing policy, and decoder constraints.

## 8. Files

- `lossless_codec_results.csv`: complete executable-stream accounting and round-trip status.
- `source_model_bounds.csv`: entropy, type-class, KT/context diagnostics.
- `source_control_audit.csv`: preservation checks for all null sources.
- `stream_manifest.csv`: external canonical-stream paths, full SHA-256 values, and byte sizes.
- `protocol.json`: provenance and claim limits.
