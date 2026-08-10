# Ternary BitNet Lossless Entropy Codec Comparison

## 1. Executive Summary

- Every reported `PASS` stream was encoded, decoded, checksum-verified, and compared bit-exactly with its source matrix.
- Rates include payload, transmitted probability models, row/framing fields, byte padding, container header, source SHA-256, and encoded-stream SHA-256.
- Generic compressor frame metadata and probability tables are opaque but included wholesale in their compressed payload bytes.
- Probability model and entropy engine are reported separately: arithmetic and rANS should be rate-near-equivalent under the same static model, while their deployment behavior differs.
- Row-cluster rANS transmits cluster assignments and shared histograms; no target-fitted table or assignment is treated as free.
- These are weight-storage results. They do not establish hardwired RTL area, power, or timing benefits.

## 2. Best Complete Streams

| Projection | Best codec | Complete bpw | Previous-style base3+zlib | Per-row enumerative bound | Gap to bound |
|---|---|---:|---:|---:|---:|
| k_proj | `per_row_enumerative` | 1.167188 | 1.311641 | 1.162075 | +0.005112 |
| q_proj | `per_row_enumerative` | 1.258086 | 1.384922 | 1.252729 | +0.005357 |
| v_proj | `per_row_enumerative` | 1.183008 | 1.332969 | 1.178021 | +0.004987 |

The per-row enumerative bound is conditional on explicitly transmitting each row's ternary counts. It is a model-class benchmark, not a universal Kolmogorov lower bound for one fixed tensor.

### Row-cluster rANS model-granularity sweep

Each row remains an independent rANS stream. The sweep changes only the number of shared fitted histograms and charges cluster IDs, histogram fields, row lengths, states, padding, and integrity metadata.

| Projection | K=2 | K=4 | K=8 | K=16 | Per-row rANS | Best cluster minus per-row |
|---|---:|---:|---:|---:|---:|---:|
| k_proj | 1.257852 | 1.198242 | 1.186211 | 1.185273 | 1.187930 | -0.002656 |
| q_proj | 1.360000 | 1.288281 | 1.276680 | 1.275625 | 1.278633 | -0.003008 |
| v_proj | 1.279141 | 1.214258 | 1.201758 | 1.201055 | 1.204141 | -0.003086 |

## 3. Real-Weight Codec Matrix

| Projection | Codec | Model | Engine | Complete bpw | Model bpw | Payload bpw | Encode s | Decode s |
|---|---|---|---|---:|---:|---:|---:|---:|
| k_proj | `per_row_enumerative` | exact per-row type class | enumerative | 1.167188 | 0.007188 | 1.155039 | 0.3828 | 0.3737 |
| k_proj | `per_row_arithmetic` | exact per-row histogram | arithmetic | 1.180781 | 0.007188 | 1.158555 | 0.2611 | 0.4055 |
| k_proj | `row_cluster_rans_k16` | sixteen shared row-histogram clusters | byte rANS | 1.185273 | 0.002056 | 1.167773 | 0.7875 | 0.0719 |
| k_proj | `row_cluster_rans_k8` | eight shared row-histogram clusters | byte rANS | 1.186211 | 0.001104 | 1.170195 | 0.7984 | 0.0713 |
| k_proj | `per_row_rans` | quantized per-row histogram | byte rANS | 1.187930 | 0.007188 | 1.166836 | 0.0631 | 0.0741 |
| k_proj | `zero_sign_arithmetic_o0` | adaptive zero-mask/sign order-0 | arithmetic | 1.188047 | 0.000000 | 1.162427 | 1.4787 | 1.5938 |
| k_proj | `zero_sign_arithmetic_o1` | adaptive zero-mask/sign order-1 | arithmetic | 1.190703 | 0.000000 | 1.164697 | 1.5024 | 1.6167 |
| k_proj | `zero_sign_arithmetic_o2` | adaptive zero-mask/sign order-2 | arithmetic | 1.194375 | 0.000000 | 1.168594 | 1.4839 | 1.6032 |
| k_proj | `row_cluster_rans_k4` | four shared row-histogram clusters | byte rANS | 1.198242 | 0.000591 | 1.183164 | 0.7983 | 0.0712 |
| k_proj | `row_cluster_rans_k2` | two shared row-histogram clusters | byte rANS | 1.257852 | 0.000317 | 1.243359 | 0.8105 | 0.0715 |
| k_proj | `base3_lzma` | byte/dictionary context | range coder | 1.269531 | 0.000000 | 1.265937 | 0.0995 | 0.0362 |
| k_proj | `base3_zstd` | byte/dictionary context | Zstd | 1.296836 | 0.000000 | 1.293242 | 0.0694 | 0.0349 |
| k_proj | `base3_zlib` | byte/LZ context | DEFLATE | 1.311641 | 0.000000 | 1.308047 | 0.0680 | 0.0350 |
| k_proj | `base3_bz2` | byte/block context | BWT+Huffman | 1.329375 | 0.000000 | 1.325781 | 0.0681 | 0.0367 |
| k_proj | `global_rans` | quantized global ternary histogram | byte rANS | 1.493516 | 0.000171 | 1.489727 | 0.0606 | 0.0715 |
| k_proj | `global_arithmetic` | global ternary histogram | arithmetic | 1.493750 | 0.000171 | 1.489614 | 0.3026 | 0.4484 |
| k_proj | `global_huffman` | global ternary histogram | Huffman | 1.494023 | 0.000171 | 1.489902 | 0.1213 | 0.1479 |
| k_proj | `base3_raw` | fixed radix-3 packing | packing | 1.603594 | 0.000000 | 1.600000 | 0.0640 | 0.0348 |
| q_proj | `per_row_enumerative` | exact per-row type class | enumerative | 1.258086 | 0.007188 | 1.245718 | 0.4192 | 0.3982 |
| q_proj | `per_row_arithmetic` | exact per-row histogram | arithmetic | 1.271289 | 0.007188 | 1.249287 | 0.2748 | 0.4612 |
| q_proj | `row_cluster_rans_k16` | sixteen shared row-histogram clusters | byte rANS | 1.275625 | 0.002051 | 1.258125 | 0.8012 | 0.0846 |
| q_proj | `row_cluster_rans_k8` | eight shared row-histogram clusters | byte rANS | 1.276680 | 0.001089 | 1.260703 | 0.8214 | 0.0778 |
| q_proj | `per_row_rans` | quantized per-row histogram | byte rANS | 1.278633 | 0.007188 | 1.257539 | 0.0696 | 0.0808 |
| q_proj | `zero_sign_arithmetic_o0` | adaptive zero-mask/sign order-0 | arithmetic | 1.278945 | 0.000000 | 1.253228 | 1.5643 | 1.6805 |
| q_proj | `zero_sign_arithmetic_o1` | adaptive zero-mask/sign order-1 | arithmetic | 1.281367 | 0.000000 | 1.255605 | 1.5749 | 1.7001 |
| q_proj | `zero_sign_arithmetic_o2` | adaptive zero-mask/sign order-2 | arithmetic | 1.285430 | 0.000000 | 1.259697 | 1.5909 | 1.6840 |
| q_proj | `row_cluster_rans_k4` | four shared row-histogram clusters | byte rANS | 1.288281 | 0.000591 | 1.273164 | 0.8827 | 0.0784 |
| q_proj | `base3_lzma` | byte/dictionary context | range coder | 1.358906 | 0.000000 | 1.355312 | 0.1022 | 0.0362 |
| q_proj | `row_cluster_rans_k2` | two shared row-histogram clusters | byte rANS | 1.360000 | 0.000322 | 1.345469 | 0.8043 | 0.0785 |
| q_proj | `base3_zstd` | byte/dictionary context | Zstd | 1.370117 | 0.000000 | 1.366523 | 0.0689 | 0.0351 |
| q_proj | `base3_zlib` | byte/LZ context | DEFLATE | 1.384922 | 0.000000 | 1.381328 | 0.0671 | 0.0352 |
| q_proj | `base3_bz2` | byte/block context | BWT+Huffman | 1.396484 | 0.000000 | 1.392891 | 0.0684 | 0.0370 |
| q_proj | `global_rans` | quantized global ternary histogram | byte rANS | 1.520469 | 0.000171 | 1.516680 | 0.0663 | 0.0774 |
| q_proj | `global_arithmetic` | global ternary histogram | arithmetic | 1.520664 | 0.000171 | 1.516548 | 0.3168 | 0.4485 |
| q_proj | `global_huffman` | global ternary histogram | Huffman | 1.521523 | 0.000171 | 1.517417 | 0.1298 | 0.1507 |
| q_proj | `base3_raw` | fixed radix-3 packing | packing | 1.603594 | 0.000000 | 1.600000 | 0.0645 | 0.0350 |
| v_proj | `per_row_enumerative` | exact per-row type class | enumerative | 1.183008 | 0.007188 | 1.170986 | 0.3837 | 0.3621 |
| v_proj | `per_row_arithmetic` | exact per-row histogram | arithmetic | 1.196758 | 0.007188 | 1.174634 | 0.2907 | 0.3915 |
| v_proj | `row_cluster_rans_k16` | sixteen shared row-histogram clusters | byte rANS | 1.201055 | 0.002061 | 1.183477 | 0.8759 | 0.0718 |
| v_proj | `row_cluster_rans_k8` | eight shared row-histogram clusters | byte rANS | 1.201758 | 0.001108 | 1.185742 | 0.8012 | 0.0712 |
| v_proj | `per_row_rans` | quantized per-row histogram | byte rANS | 1.204141 | 0.007188 | 1.183047 | 0.0634 | 0.0739 |
| v_proj | `zero_sign_arithmetic_o0` | adaptive zero-mask/sign order-0 | arithmetic | 1.204453 | 0.000000 | 1.178589 | 1.4386 | 1.6240 |
| v_proj | `zero_sign_arithmetic_o1` | adaptive zero-mask/sign order-1 | arithmetic | 1.206992 | 0.000000 | 1.180937 | 1.5317 | 1.5461 |
| v_proj | `zero_sign_arithmetic_o2` | adaptive zero-mask/sign order-2 | arithmetic | 1.210898 | 0.000000 | 1.185088 | 1.4177 | 1.5727 |
| v_proj | `row_cluster_rans_k4` | four shared row-histogram clusters | byte rANS | 1.214258 | 0.000601 | 1.199180 | 0.7908 | 0.0710 |
| v_proj | `base3_lzma` | byte/dictionary context | range coder | 1.270312 | 0.000000 | 1.266719 | 0.1007 | 0.0364 |
| v_proj | `row_cluster_rans_k2` | two shared row-histogram clusters | byte rANS | 1.279141 | 0.000322 | 1.264609 | 0.7949 | 0.0712 |
| v_proj | `base3_zstd` | byte/dictionary context | Zstd | 1.327422 | 0.000000 | 1.323828 | 0.0687 | 0.0350 |
| v_proj | `base3_zlib` | byte/LZ context | DEFLATE | 1.332969 | 0.000000 | 1.329375 | 0.0674 | 0.0352 |
| v_proj | `base3_bz2` | byte/block context | BWT+Huffman | 1.386562 | 0.000000 | 1.382969 | 0.0689 | 0.0371 |
| v_proj | `global_rans` | quantized global ternary histogram | byte rANS | 1.398438 | 0.000171 | 1.394648 | 0.0607 | 0.0708 |
| v_proj | `global_arithmetic` | global ternary histogram | arithmetic | 1.398633 | 0.000171 | 1.394517 | 0.2750 | 0.4575 |
| v_proj | `global_huffman` | global ternary histogram | Huffman | 1.419414 | 0.000171 | 1.415308 | 0.1193 | 0.1420 |
| v_proj | `base3_raw` | fixed radix-3 packing | packing | 1.603594 | 0.000000 | 1.600000 | 0.0640 | 0.0350 |

Runtime is Python-reference timing and must not be used as a GPU throughput claim.

## 4. Source-Model Boundaries

| Projection | Global H | Per-row H | Per-row type class | Count model | Complete enumerative bound | Zero/sign chain error |
|---|---:|---:|---:|---:|---:|---:|
| k_proj | 1.489608 | 1.158199 | 1.154888 | 0.007188 | 1.162075 | -5.821e-11 |
| q_proj | 1.516542 | 1.248981 | 1.245541 | 0.007188 | 1.252729 | 5.821e-11 |
| v_proj | 1.394510 | 1.174320 | 1.170833 | 0.007188 | 1.178021 | 5.821e-11 |

`H(W) = H(nonzero-mask) + P(nonzero) H(sign | nonzero)` holds to numerical precision. Therefore zero/sign factorization alone cannot beat the same ideal probability model; gains require better contexts, cheaper implementation, or both.

### Universal context diagnostics

KT code length includes universal-model redundancy and does not transmit a fitted target probability table.

| Projection | Ternary KT o0 | Ternary KT o1 | Ternary KT o2 | Zero/sign KT o0 | Zero/sign KT o1 | Zero/sign KT o2 |
|---|---:|---:|---:|---:|---:|---:|
| k_proj | 1.161842 | 1.166313 | 1.175700 | 1.161730 | 1.164153 | 1.168110 |
| q_proj | 1.252621 | 1.257151 | 1.266987 | 1.252570 | 1.255050 | 1.259230 |
| v_proj | 1.177959 | 1.182409 | 1.192119 | 1.177906 | 1.180364 | 1.184572 |

Orders 1 and 2 are worse than order 0 after universal-model redundancy, and executable context-arithmetic rates are invariant to the shuffles within sampling noise. A richer CTW/PPM model is therefore deprioritized for this tensor ordering: it is unlikely to close the remaining gap and is less GPU-friendly.

## 5. Null-Control Diagnostics

The table reports `real bpw - mean(null bpw)`. A negative value means the real ordering is easier to code than that null under the selected complete codec.

| Projection | Codec | Matched-marginal iid | Per-row shuffle | Zero-mask/sign shuffle |
|---|---|---:|---:|---:|
| k_proj | `per_row_enumerative` | -0.330625 | +0.000000 | +0.000000 |
| k_proj | `per_row_arithmetic` | -0.330859 | +0.000088 | +0.000000 |
| k_proj | `per_row_rans` | -0.331064 | +0.000000 | +0.000000 |
| k_proj | `row_cluster_rans_k2` | -0.254883 | +0.000000 | +0.000000 |
| k_proj | `row_cluster_rans_k4` | -0.314951 | +0.000000 | +0.000000 |
| k_proj | `row_cluster_rans_k8` | -0.327783 | +0.000000 | +0.000000 |
| k_proj | `row_cluster_rans_k16` | -0.330137 | -0.000010 | -0.000010 |
| k_proj | `zero_sign_arithmetic_o0` | -0.330938 | +0.000039 | +0.000020 |
| k_proj | `zero_sign_arithmetic_o1` | -0.331436 | +0.000186 | +0.000098 |
| k_proj | `zero_sign_arithmetic_o2` | -0.332344 | +0.000010 | +0.000049 |
| k_proj | `base3_zlib` | -0.193955 | -0.002051 | -0.000742 |
| q_proj | `per_row_enumerative` | -0.266670 | +0.000000 | +0.000000 |
| q_proj | `per_row_arithmetic` | -0.267295 | -0.000176 | -0.000098 |
| q_proj | `per_row_rans` | -0.267275 | +0.000000 | +0.000000 |
| q_proj | `row_cluster_rans_k2` | -0.179619 | +0.000000 | +0.000000 |
| q_proj | `row_cluster_rans_k4` | -0.251777 | +0.000000 | +0.000000 |
| q_proj | `row_cluster_rans_k8` | -0.264209 | +0.000000 | +0.000000 |
| q_proj | `row_cluster_rans_k16` | -0.266709 | +0.000000 | +0.000000 |
| q_proj | `zero_sign_arithmetic_o0` | -0.267148 | -0.000020 | -0.000039 |
| q_proj | `zero_sign_arithmetic_o1` | -0.267549 | -0.000039 | -0.000078 |
| q_proj | `zero_sign_arithmetic_o2` | -0.268086 | -0.000039 | -0.000107 |
| q_proj | `base3_zlib` | -0.147227 | -0.000166 | -0.000156 |
| v_proj | `per_row_enumerative` | -0.219785 | +0.000000 | +0.000000 |
| v_proj | `per_row_arithmetic` | -0.219844 | -0.000068 | -0.000049 |
| v_proj | `per_row_rans` | -0.219775 | +0.000000 | +0.000000 |
| v_proj | `row_cluster_rans_k2` | -0.138437 | +0.000000 | +0.000000 |
| v_proj | `row_cluster_rans_k4` | -0.203789 | +0.000000 | +0.000000 |
| v_proj | `row_cluster_rans_k8` | -0.217129 | +0.000000 | +0.000000 |
| v_proj | `row_cluster_rans_k16` | -0.219287 | +0.000000 | +0.000000 |
| v_proj | `zero_sign_arithmetic_o0` | -0.219561 | +0.000088 | +0.000059 |
| v_proj | `zero_sign_arithmetic_o1` | -0.219824 | +0.000293 | +0.000020 |
| v_proj | `zero_sign_arithmetic_o2` | -0.220410 | +0.000088 | -0.000088 |
| v_proj | `base3_zlib` | -0.090020 | -0.000938 | -0.001289 |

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
