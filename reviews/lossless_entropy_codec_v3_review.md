# Lossless Entropy Codec V3 Independent Review

## Verdict

**PASS** for the declared V3 lossless-storage scope.

- Clustered-rANS functional correctness and determinism: **PASS**.
- Complete physical-stream accounting: **PASS**.
- Source provenance and real/null controls: **PASS**.
- Saved-stream manifest, integrity, and decode closure: **PASS**.
- Reported rates and exact-residual rebaseline: **PASS**.
- Evidence and claim boundaries: **PASS**.
- Release readiness: **PASS**, with one low-severity parser/test-hardening item.

V3 demonstrates executable, bit-exact row-cluster rANS streams on deterministic `64x3200` layer-0 Q/K/V crops. It does not demonstrate full-model compression, GPU throughput, or hardware PPA.

## Major Issues

None.

## Minor Issues

1. **LOW - Unused cluster-assignment padding is not checked for canonical zero bits, and checked-in tests do not exercise malformed inner payloads with a recomputed container digest.**

   `_unpack_fixed_width` reads only the declared assignment bits and ignores unused bits in the final byte (`scripts/lossless_entropy_codecs.py:690-703`); `_decode_row_cluster_rans` validates assignment byte length, ID range, and nonempty clusters but not those unused bits (`scripts/lossless_entropy_codecs.py:1164-1178`). An independently rehashed K=4 stream with two nonzero unused assignment-padding bits decoded to the original source. This does not affect the canonical encoder, which emits zero padding, and an ordinary bit mutation is rejected by the encoded-stream SHA-256 before codec dispatch (`scripts/lossless_entropy_codecs.py:721-746`). It does mean the decoder accepts a noncanonical alias if a party deliberately mutates padding and recomputes the unkeyed digest.

   Existing corruption coverage mutates/truncates the outer stream without recomputing its digest (`tests/test_lossless_entropy_codecs.py:116-136`), while the row-cluster-specific test covers deterministic encoding, round-trip, and nonzero accounting only (`tests/test_lossless_entropy_codecs.py:153-166`). Independent review probes with valid recomputed digests confirmed that nine substantive malformed cases are rejected: truncated model header, cluster-count mismatch, ID-width mismatch, assignment-length mismatch, empty cluster, invalid composition rank, oversized row length, truncated row stream, and trailing payload. Add explicit inner-parser tests and require unused assignment bits to be zero for strict canonical decoding.

## Audit Checklist

### 1. Clustered-rANS Format And Round-Trip

**PASS.** The four codecs have distinct physical codec IDs (`scripts/lossless_entropy_codecs.py:56-59`) and use a deterministic agglomerative row-histogram clustering rule. Merge selection is ordered by exact plug-in length increase and stable row-index tie breakers (`scripts/lossless_entropy_codecs.py:626-672`).

Each stream physically contains:

- a six-byte cluster header containing cluster count, ID width, and assignment-byte count;
- packed per-row cluster IDs;
- one transmitted ternary-composition rank for every fitted cluster histogram;
- one 32-bit byte length for every row;
- every row's complete rANS byte stream, including its four-byte initial state and renormalization bytes;
- the common shape/codec header, source SHA-256, encoded-stream SHA-256, and all byte padding.

The encoder layout and accounting are at `scripts/lossless_entropy_codecs.py:1109-1151`; the decoder independently derives cluster sizes, reconstructs each histogram, bounds every row record, rejects trailing bytes, and reconstructs the matrix at `scripts/lossless_entropy_codecs.py:1155-1207`. The outer decoder then validates ternary rank/shape and source digest (`scripts/lossless_entropy_codecs.py:1333-1360`).

All 12 saved real clustered streams decoded exactly and re-encoded byte-for-byte identically. Independent edge cases covered one row, rows fewer than requested K, homogeneous/single-symbol rows, and assignment-padding shapes: 12/12 codec/case combinations passed.

### 2. Target-Fitted Model Accounting

**PASS.** No fitted histogram or assignment is free. Cluster histogram composition ranks are charged in `probability_model_bits`; packed assignment IDs, the six-byte model header, and 32-bit row lengths are charged in `framing_bits`; complete row rANS records including states are charged in `payload_bits`; composition and assignment byte fill is charged in `padding_bits` (`scripts/lossless_entropy_codecs.py:1120-1151`).

The generic accounting assertion requires:

```text
total_bits = header_bits + checksum_bits + probability_model_bits
           + framing_bits + payload_bits + padding_bits
           = 8 * physical_stream_bytes
```

and fails closed on any discrepancy (`scripts/lossless_entropy_codecs.py:749-785`). Field-by-field parsing of all 12 saved clustered streams reproduced every archived model, framing, payload, and padding value exactly. All 156 clustered rows in the full CSV also satisfy the complete accounting identity.

### 3. V3 Tables, Source Controls, And Saved Streams

**PASS.** `results/lossless_entropy_boundaries_v3/lossless_codec_results.csv` contains 702 unique rows: 39 source cases times 18 codecs. All 702 have `status=PASS`, `exact_roundtrip=True`, balanced accounting, full source/stream SHA-256 values, and exact `total_bpw = total_bits / weight_count`.

All 39 sources were independently regenerated on server 210 from the frozen layer-0 artifacts. Their matrices are rank-2 `int8`, shape `64x3200`, and exactly ternary. All 39 full source hashes, source-audit fields, and source-model bounds match the V3 artifacts with zero errors. The real sources preserve exact identity; matched-marginal sources preserve global counts; per-row shuffles preserve every row histogram; zero-mask/sign shuffles preserve row counts and zero locations.

`stream_manifest.csv` contains 54 unique real-stream keys and 54 unique stream SHA-256 values. Every referenced local and server-210 file exists and matches its recorded byte count and digest. Using `/home/wangmeiqi/zhuoziying/env/bitnet/bin/python` with Zstandard 0.25.0 decoded all 54/54 streams and reproduced every full source SHA-256.

### 4. Identical Source Cases Across Codecs

**PASS.** Every one of the 18 codecs covers exactly the same 39 `(projection, source_kind, source_seed)` keys, and every codec row for a key carries the same full source digest. The four K sweeps therefore see exactly the same Q/K/V real and null matrices as every baseline. As a cross-version check, all 546 pre-V3 codec rows remain byte/hash/rate-identical to V2; V3 adds only the 156 clustered rows.

### 5. Rates And Exact-Residual Rebaseline

**PASS.** Recomputed real K=16 complete rates are:

| Projection | K=16 bpw | Per-row rANS bpw | K=16 minus per-row |
|---|---:|---:|---:|
| Q | `1.275625` | `1.2786328125` | `-0.0030078125` |
| K | `1.1852734375` | `1.1879296875` | `-0.00265625` |
| V | `1.2010546875` | `1.204140625` | `-0.0030859375` |

These values agree with `results/lossless_entropy_boundaries_v3/LOSSLESS_ENTROPY_CODEC_REPORT.md:22-30`, `docs/LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md:89-110`, and `CURRENT_METHODS_AND_RESULTS.md:338-368`. K=16 is still `0.0175-0.0181 bpw` above the better per-row enumerative storage stream.

The 1365-row exact-residual table was independently joined against the best direct codec for each of the same 39 source keys. All candidates report exact reconstruction, all archived best-direct codecs/rates/deltas recompute, and `0/1365` beats best direct (`results/lossless_entropy_boundaries_v3/EXACT_RESIDUAL_REBASELINE.md:3-18`).

### 6. Claim Boundaries

**PASS.** The protocol separates exact storage, lossy rate-distortion, and hardware implementation (`docs/UNIFIED_ENTROPY_RATE_DISTORTION_PROTOCOL.md:3-20`) and requires target-fitted cluster IDs/histograms and independent-stream metadata to be paid (`docs/UNIFIED_ENTROPY_RATE_DISTORTION_PROTOCOL.md:22-36`, `docs/UNIFIED_ENTROPY_RATE_DISTORTION_PROTOCOL.md:75-92`).

The result documentation correctly distinguishes:

- per-row enumerative as the best measured storage stream;
- K=16 clustered rANS as a deployment-rate hypothesis with independent row streams;
- reported encode/decode times as Python reference diagnostics;
- GPU execution as unimplemented and unbenchmarked;
- custom hardware and PPA as unmeasured.

These limits are explicit in `docs/LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md:142-175`, `docs/LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md:183-197`, and `docs/LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md:236-245`. No full-layer, full-model, GPU-throughput, area, power, timing, or PPA claim is made.

### 7. Malformed And Truncated Streams

**PASS with the minor hardening issue above.** The decoder rejects malformed model headers, assignment lengths, empty clusters, invalid composition ranks, truncated row headers/data, rANS trailing data, and complete-payload trailing bytes (`scripts/lossless_entropy_codecs.py:1155-1207`). Generic digest/truncation tests cover every available codec, and homogeneous-row tests exercise zero-frequency/single-symbol behavior (`tests/test_lossless_entropy_codecs.py:51-70`, `tests/test_lossless_entropy_codecs.py:116-136`). Nine independently rehashed malformed cluster probes all failed as intended. Strict validation of unused assignment-padding bits remains absent.

## Commands And Evidence

- Focused local tests: `python -B -m pytest -q -p no:cacheprovider tests/test_lossless_entropy_codecs.py tests/test_run_lossless_entropy_comparison.py tests/test_compare_exact_residual_to_lossless.py` -> `12 passed in 0.24s`.
- Focused server-210 tests with all 18 codecs, including Zstd -> `12 passed, 176 subtests passed in 0.30s`.
- Full local suite: `python -B -m pytest -q -p no:cacheprovider -rs` -> `213 passed, 1 skipped in 4.77s`; the unrelated skip is one signed-CSE test without `networkx`.
- Structured artifact replay -> 702 rows, 39 sources, 18 codecs, 702 PASS/exact, zero accounting/key/hash errors.
- Cluster physical-format replay -> 12 streams parsed, 12 deterministic byte matches, zero field/accounting errors.
- Saved-stream replay -> 54 manifest rows, 54 physical files, 54 exact decodes, zero byte/hash/source errors.
- Frozen-source replay -> 39 sources regenerated, 39 source hashes and audits matched, zero invariant/bound errors.
- V2 continuity check -> 546/546 overlapping rows retained identical source hashes, stream hashes, rates, and accounting.
- Exact-residual replay -> 1365/1365 joins and exact reconstructions, `0/1365` wins.
- Inner-parser probe -> 9/9 rehashed malformed payloads rejected; nonzero unused assignment padding accepted as documented in Minor Issue 1.

## Residual Risks

- Results cover deterministic layer-0 `64x3200` Q/K/V crops, not complete layers or a full model.
- The clustering heuristic and K sweep are evidence for this crop and format, not a universal optimal row partition.
- Python reference timing does not predict production CPU/GPU decode throughput, fused-kernel behavior, or memory traffic.
- SHA-256 detects accidental corruption but is not origin authentication against an adversary able to recompute unkeyed digests.
- No custom decoder synthesis or PPA result exists.

## Recommended Next Step

Accept V3 as the current exact-storage and row-cluster-rANS baseline. Before extending the format, require zero unused assignment-padding bits and add valid-digest malformed-payload unit tests for every inner cluster boundary. Then benchmark fixed K=16 and nearby row/chunk granularities with an executable GPU rANS/tANS implementation, reporting complete storage rate, decode throughput, memory traffic, and random-access behavior separately from any later hardware PPA study.

## Post-review Resolution - 2026-07-30

**P3 padding finding: RESOLVED.** **Unresolved items in this narrow rereview: None.**

The decoder now computes the unused width of the final fixed-width byte and rejects any nonzero padding bits (`scripts/lossless_entropy_codecs.py:690-698`). The new adversarial test mutates assignment padding, recomputes the encoded-stream SHA-256 so the inner parser is reached, and requires the specific nonzero-padding rejection (`tests/test_lossless_entropy_codecs.py:170-189`). Independent replay of the original finding now fails closed with `fixed-width payload has nonzero padding bits`.

The patch does not change canonical V3 evidence: all 12 saved row-cluster streams decode and re-encode byte-for-byte identically to their manifests, and K16 remains Q=`1.275625`, K=`1.1852734375`, V=`1.2010546875` bpw. Local focused tests report `13 passed`; the full local suite reports `214 passed, 1 skipped` (the same unrelated missing-`networkx` signed-CSE test); server-210 focused tests in the declared BitNet environment report `13 passed, 176 subtests passed`. The V3 verdict remains **PASS** with the sole minor issue closed.
