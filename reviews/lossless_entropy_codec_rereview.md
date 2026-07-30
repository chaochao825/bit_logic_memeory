# Lossless Entropy Codec V2 Independent Rereview

## Verdict

**PASS** for the stated V2 lossless-storage evidence boundary.

- Functional round-trip correctness: **PASS**.
- Stream-integrity and corruption rejection: **PASS**.
- Scientific/source-control correctness: **PASS** for the declared deterministic `64x3200` layer-0 Q/K/V crops and 39 real/null cases.
- Complete-rate accounting: **PASS** for all 546 rows.
- Exact-residual rebaseline: **PASS**, with `0/1365` candidates beating the strongest direct lossless stream on the same source.
- Evidence/claim discipline: **PASS**; no GPU-throughput, custom-hardware, full-model, or PPA conclusion is claimed.
- Release readiness: **PASS**, with one non-blocking remote source-snapshot issue recorded below.

The prior FAIL report, `reviews/lossless_entropy_codec_review.md`, remains intact as audit history. Its blocking stream-integrity finding is resolved by BLMEC-v2 and the regenerated V2 evidence.

## Major Issues

None.

## Minor Issues

1. **LOW - The server-210 runtime workspace is not a byte-identical snapshot of the current publication driver/tests.**

   The canonical local `scripts/run_lossless_entropy_comparison.py` has SHA-256 `28b06039950063d314e79ee1f481026763c2f3994dfd3268196974c53c858032`, while the copy in `remote210:/home/wangmeiqi/bit_logic_memory/work/vq_information_attribution_v1_runtime/scripts/run_lossless_entropy_comparison.py` has SHA-256 `eee71b21509572e83db5ec484e1f59532b103e097e2cd77737103d63cb89987b`. The remote copy still defaults to the V1 output directory at remote line 58 and retains older single-checksum report prose at remote lines 358-360; the current local driver defaults to V2 (`scripts/run_lossless_entropy_comparison.py:58`) and emits the corrected V2 report. The remote lossless-codec test file also differs by hash, although both local and remote focused suites pass.

   This does **not** invalidate the archived streams: the canonical codec implementation is byte-identical locally and remotely (`ceb351941f8b4498ddebe58caa3575f0395f54490b2e33db7248966629b31bf0`), the recorded command explicitly targets V2, the V2 CSV/manifest/protocol files match locally and remotely, and every archived stream independently decoded and rehashed correctly. It is nevertheless better reproducibility hygiene to archive the exact generating source snapshot or commit hash beside future stream manifests.

## Resolution Of Prior Findings

1. **PASS - BLMEC-v2 authenticates both source identity and encoded bytes.**

   V2 defines a source-digest-bearing canonical prefix and a separate 256-bit stream digest (`scripts/lossless_entropy_codecs.py:37-42`). Encoding computes `SHA256(prefix + payload)` and stores it between prefix and payload (`scripts/lossless_entropy_codecs.py:599-611`). Decoding requires exact container length and verifies that digest before codec dispatch (`scripts/lossless_entropy_codecs.py:614-639`), then verifies the decoded source matrix against the retained source digest (`scripts/lossless_entropy_codecs.py:1120-1145`). Mutations to magic, header fields, either digest, payload, or byte-padding therefore fail before acceptance unless an adversary deliberately recomputes an unkeyed digest.

2. **PASS - Adversarial tests now cover every available codec.**

   The focused test iterates `available_codecs()`, checks truncation, and flips bytes at magic, header/source-digest boundary, stream digest, payload, midpoint, and final byte (`tests/test_lossless_entropy_codecs.py:114-134`). Target-fitted global and per-row model charges are asserted separately (`tests/test_lossless_entropy_codecs.py:136-149`). The server environment, which includes optional Zstd, also passed this suite.

3. **PASS - V2 evidence is complete and externally replayable.**

   `results/lossless_entropy_boundaries_v2/lossless_codec_results.csv` contains 546/546 `PASS` and exact rows. Every row carries 512 checksum bits, full 64-hex source and stream SHA-256 values, codec/container versions through `protocol.json`, and an `external://remote210/...` stream path. `stream_manifest.csv` has exactly 546 unique source/codec keys, 546 unique stream hashes, and exact agreement with every CSV path, byte count, source hash, and stream hash.

4. **PASS - Stale local stream paths and V1 publication state are resolved.**

   No V1 result directory remains under `results/`. V1 is staged under ignored `trash/20260729-lossless-integrity-v1/`, while all V2 stream paths resolve through the declared external server-210 prefix. No stale local relative stream path remains in the V2 tables.

5. **PASS - The rANS model description now matches the executable format.**

   The documentation distinguishes the transmitted 23-bit row-composition rank from the deterministic 12-bit-precision normalized rANS frequency table (`docs/LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md:103-107`). The published V2 rates are Q `1.258086`, K `1.167188`, and V `1.183008` bpw (`docs/LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md:94-96`; `results/lossless_entropy_boundaries_v2/LOSSLESS_ENTROPY_CODEC_REPORT.md:15-17`).

6. **PASS - The exact-residual comparison was regenerated against V2.**

   All 1365 exact candidates map to the same 39 source keys as the direct table, reconstruct exactly, and reproduce the archived best-direct rate, delta, and win flag. No candidate wins (`results/lossless_entropy_boundaries_v2/EXACT_RESIDUAL_REBASELINE.md:5-18`; `docs/LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md:199-208`).

## Replayed Checks

1. **PASS - Input domain.** All regenerated inputs are non-empty rank-2 matrices with shape `64x3200` and values exactly `{-1,0,+1}`. The codec rejects rank-1 and non-ternary inputs.

2. **PASS - Accounting identities.** For all 546 rows,
   `total_bits = header_bits + checksum_bits + probability_model_bits + framing_bits + payload_bits + padding_bits = 8 * total_bytes`, and `total_bpw = total_bits / weight_count`. There were zero mismatches. Global target-fitted counts cost 35 bits; per-row counts cost `23 * 64 = 1472` bits. The executable encoder asserts the same closure (`scripts/lossless_entropy_codecs.py:642-679`).

3. **PASS - Manifest and physical archive.** All 546 files exist under `/home/wangmeiqi/bit_logic_memory/work/vq_information_attribution_v1_runtime/results/lossless_entropy_boundaries_v2/streams` on server 210. Their total size is 19,381,346 bytes. Every physical file matches the manifest size and full SHA-256, decodes exactly in `/home/wangmeiqi/zhuoziying/env/bitnet`, and reproduces its full source SHA-256.

4. **PASS - Independent corruption replay.** Across all 42 real-source streams, the review flipped every bit in each of the 92 header bytes, every bit at five payload locations (first, quarter, midpoint, three-quarter, final), and tested two truncations per stream. All 32,676 mutations/truncations were rejected; zero corrupted stream was accepted.

5. **PASS - Source provenance and null controls.** Frozen Q/K/V weights reproduce the protocol's full weight hashes and row-index hashes. Regenerating all 39 real/null sources yielded zero source-hash, source-model-bound, or null-invariant mismatches. Real sources are exact identities; matched-marginal controls preserve global counts; per-row shuffles preserve row counts; zero-mask/sign shuffles preserve row counts and every zero position (`scripts/vq_attribution.py:106-136`, `scripts/vq_attribution.py:208-258`).

6. **PASS - Codec mathematics and edge cases.** Composition rank/unrank, multiset rank/unrank, finite per-row type-class bounds, arithmetic formats, normalized rANS frequencies, and single-symbol rows passed the focused/property coverage. Generic compressor frame metadata remains included wholesale in payload bytes rather than treated as free metadata.

7. **PASS - Exact residual direct comparison.** Recomputing all 1365 joins produced the same 39 source keys, 1365 exact reconstructions, zero accounting discrepancies, and `0/1365` wins. Best real direct rates and exact-residual deltas were Q `1.2580859375/+0.1408984375`, K `1.1671875/+0.1639453125`, and V `1.1830078125/+0.1730078125` bpw.

8. **PASS - Interpretation and claims.** The chain-rule/context and shuffle conclusions remain framed as measurements on these tensor crops, with overlapping controls rather than additive causal components. Python timings are diagnostics only; row/rANS GPU routes and custom hardware are recommendations requiring separate implementation and measurement (`docs/LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md:138-194`, `docs/LOSSLESS_ENTROPY_CODEC_BOUNDARIES.md:233-242`). `CURRENT_METHODS_AND_RESULTS.md:338-370` and `RANDOM_TERNARY_PQVQ_ANALYSIS.md:220-244` use V2 rates, retain the crop boundary, report `0/1365`, and make no full-model or PPA claim.

## Commands And Evidence

- Local focused suite: `python -B -m pytest -q -p no:cacheprovider tests/test_lossless_entropy_codecs.py tests/test_run_lossless_entropy_comparison.py tests/test_compare_exact_residual_to_lossless.py` -> `11 passed in 0.22s`.
- Local full suite: `python -B -m pytest -q -p no:cacheprovider -rs` -> `212 passed, 1 skipped in 3.97s`. The only skip is unrelated: `networkx` is unavailable for one signed-CSE test.
- Server-210 focused suite in the declared BitNet environment -> `11 passed, 86 subtests passed in 0.24s`, including optional Zstd.
- Structured local replay -> 546 rows, 546 PASS, 546 exact, 39 source cases, 39 valid null audits, zero accounting/manifest/hash mismatches.
- Server-210 archive replay -> 546 manifest rows, 546 decoded files, 42 real streams, 32,676 rejected corruption/truncation probes, zero errors.
- Exact-residual replay -> 1365/1365 source-key matches and exact reconstructions, `0/1365` direct-codec wins.

## Residual Risks

- SHA-256 here provides strong accidental-corruption/tamper detection, not origin authentication against an adversary able to modify the stream and recompute both unkeyed digests. A signature or keyed MAC would be needed for that threat model.
- The empirical rates cover deterministic `64x3200` layer-0 Q/K/V crops and four null seeds, not complete layers or a full model.
- Python timing does not establish production CPU/GPU throughput, fused-kernel behavior, custom-hardware cost, or PPA.
- The remote runtime source-snapshot mismatch in Minor Issue 1 should be eliminated in the next archive even though the current V2 artifacts independently close.

## Recommended Next Step

Accept V2 as the corrected lossless-storage baseline and preserve both review reports. For the next experiment, archive the exact source commit/hash manifest beside the canonical streams, then benchmark a row or row-cluster rANS/tANS implementation on complete layers with measured decode throughput and memory traffic. Keep any GPU or hardware conclusion separate until executable kernel or synthesis evidence exists.

## Post-review Resolution

**RESOLVED.** A narrow server-210 replay confirmed that the five canonical local and remote files now have identical SHA-256 values: driver `28b06039950063d314e79ee1f481026763c2f3994dfd3268196974c53c858032`, comparison script `2091362a3dc0d853e285301e4d7846f4ee53cba544794bb8f6b61ad6e0c7afaa`, and tests `346175244a0365e0ed9b980f6590a1c4d4daf48728350064f9e073a543083985`, `e2abc468e888f9b57bb16c8370d8a4c729865ee2b2e13ad5be58560d71127f7f`, and `1d1af27e8dc6707b970acd40952d606fae8892df6b1d832449c73612e3f8d494`.

Using the exact interpreter `/home/wangmeiqi/zhuoziying/env/bitnet/bin/python` exposed all 14 codecs, including Zstandard 0.25.0, and the remote focused suite reported `11 passed, 134 subtests passed in 0.32s`. This closes Minor Issue 1; the overall verdict remains **PASS**. All preceding audit text is retained unchanged.
