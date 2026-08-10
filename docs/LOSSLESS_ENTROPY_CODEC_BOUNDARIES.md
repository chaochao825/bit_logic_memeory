# Lossless Entropy Boundaries for Ternary BitNet Weights

## Scope

This study asks how far a fixed ternary BitNet tensor can be compressed without
changing any weight. It is separate from both lossy VQ/PQ rate-distortion and
fixed-model hardwired RTL.

Every executable stream is charged as

```text
total bits =
    entropy payload
  + transmitted probability model
  + row/chunk framing
  + byte padding
  + container header
  + source SHA-256
  + encoded-stream SHA-256.
```

The decoder reconstructs the original `int8` matrix and verifies its shape and
digest. A target-fitted histogram is never free: it is transmitted in the
stream. Adaptive models use a deterministic reset known to both encoder and
decoder.

## Tested Model Classes

| Level | Probability model | Entropy engine | Purpose |
|---|---|---|---|
| L0 | Fixed radix 3 | Five trits per byte | Packing baseline |
| L1 | Generic byte/LZ model | zlib, Zstd, bzip2, LZMA | Engineering storage baselines |
| L2 | Global ternary histogram | Huffman, arithmetic, byte rANS | Marginal-distribution attribution |
| L3 | 2/4/8/16 shared row-histogram clusters | Independent-row byte rANS | Model-granularity/decode-table sweep |
| L4 | Exact per-row ternary histogram | Arithmetic, byte rANS | Row-heterogeneity attribution |
| L5 | Exact per-row type class | Enumerative rank/unrank | Near-optimal row-exchangeable stream |
| L6 | Adaptive zero mask and nonzero sign | Order-0/1/2 arithmetic | Chain-rule and horizontal-context test |
| L7 | Universal finite-order model | KT order-0/1/2 code length | Context-model boundary diagnostic |

Enumerative coding stores the lexicographic rank inside a type class, following
the construction of [Cover (1973)](https://isl.stanford.edu/~cover/papers/transIT/0073cove.pdf).
Arithmetic coding and ANS are entropy engines: under the same probability model
their rates should be close, with differences caused by finite precision,
termination, chunk state, and framing. ANS follows the family introduced by
[Duda](https://arxiv.org/abs/0902.0271). CTW can mix finite-order contexts
universally, but it is retained as a research boundary rather than an
executable deployment candidate because the measured KT/context and shuffle
controls give no evidence that additional horizontal state pays for itself
([Willems, Shtarkov, and Tjalkens](https://doi.org/10.1109/18.382012)).

## Information-Theoretic Boundaries

For a ternary alphabet, fixed equiprobable coding requires

```text
log2(3) = 1.5849625 bits/weight.
```

For counts `c_-`, `c_0`, and `c_+` in a sequence of length `n`, the relevant
finite-sequence boundaries are:

```text
global iid plug-in length    = n H(c / n)
type-class rank length       = log2(n! / (c_-! c_0! c_+!))
row-count metadata space     = log2 C(n + 2, 2).
```

The type-class length is smaller than `nH` by a finite-block term, but the
counts must also be known. For `n=3200`, a row's ternary composition needs only
23 bits in the executable format, or `0.0071875 bpw` across 64 equal-width
rows. This low metadata cost is why row heterogeneity is directly useful.

Zero/sign factorization obeys the chain rule:

```text
H(W) = H(nonzero_mask) + P(nonzero) H(sign | nonzero).
```

It therefore does not create an information-theoretic gain by itself. It can
still simplify a binary decoder or expose a better conditional model.

There is no universal codec that is shortest for every fixed tensor. A more
expressive target-specific model can always fit the tensor more closely, but
its description and decoder complexity must be charged. The useful question is
therefore the best complete rate inside a declared model and deployment class.

## Measured Complete Rates

The experiment uses the same deterministic 64-row, 3200-column layer-0 Q/K/V
crops as the VQ/PQ information-attribution study. All `702/702` codec streams
round-trip exactly; all `39/39` real/null sources pass their preservation audit.

| Projection | Global entropy | Per-row entropy | Complete row-enumerative bound | Executable enumerative | Cluster rANS K=8 | Cluster rANS K=16 | Per-row rANS | base3+zlib |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| q_proj | 1.516542 | 1.248981 | 1.252729 | **1.258086** | 1.276680 | 1.275625 | 1.278633 | 1.384922 |
| k_proj | 1.489608 | 1.158199 | 1.162075 | **1.167188** | 1.186211 | 1.185273 | 1.187930 | 1.311641 |
| v_proj | 1.394510 | 1.174320 | 1.178021 | **1.183008** | 1.201758 | 1.201055 | 1.204141 | 1.332969 |

The executable enumerative stream is only `0.0050-0.0054 bpw` above its
complete row-type-class bound. Most of that remaining gap is the common
dual-integrity digests, container, and byte alignment, not an undiscovered
large coding gain.

The 16-table row-cluster rANS reference is `0.0175-0.0181 bpw` above
enumerative and `0.0027-0.0031 bpw` below exact per-row rANS. Sharing tables
saves row-model metadata, cluster IDs cost four bits per row, and the aggregate
cluster histogram introduces model mismatch. In these crops the metadata
saving is slightly larger than the mismatch cost. Both formats still pay a
32-bit length and four-byte rANS state per row, byte termination, and 12-bit
frequency normalization. These are format choices, not new source entropy.

## What The Nulls Say

Three exact controls are used in addition to the real tensor:

- `matched_marginal_iid`: globally permutes all trits while preserving exact
  global counts.
- `per_row_shuffle`: independently permutes every row while preserving every
  row's ternary counts.
- `zero_mask_sign_shuffle`: preserves every zero position and permutes only
  nonzero signs inside each row.

Per-row enumerative/rANS and all row-cluster rANS rates are invariant, up to
byte quantization, to per-row and zero-mask/sign shuffles. Their advantage over the matched-global null is
`0.220-0.331 bpw`, so the dominant lossless information source is row-level
ternary-distribution heterogeneity.

Executable order-1/order-2 zero/sign context arithmetic changes by at most a
few `1e-4 bpw` against the shuffles. Universal KT order 1 and 2 are worse than
order 0 after model redundancy:

| Projection | Ternary KT o0 | o1 | o2 | Zero/sign KT o0 | o1 | o2 |
|---|---:|---:|---:|---:|---:|---:|
| q_proj | 1.252621 | 1.257151 | 1.266987 | 1.252570 | 1.255050 | 1.259230 |
| k_proj | 1.161842 | 1.166313 | 1.175700 | 1.161730 | 1.164153 | 1.168110 |
| v_proj | 1.177959 | 1.182409 | 1.192119 | 1.177906 | 1.180364 | 1.184572 |

This is a principled reason not to launch a large CTW/PPM search on the current
column order. Richer sequential context is both unsupported by the controls and
less suitable for parallel GPU decode.

## Which Codec Is Best?

### Best measured storage rate

Per-row enumerative is the best complete stream for the real Q/K/V crops and is
already near the declared row-exchangeable limit. A materially lower exact rate
would require a different, paid-for model such as cross-row clustering,
position-dependent distributions, transforms, or a learned model. The shuffle
and KT results say that simple horizontal Markov context is not that model.

### Best GPU-oriented route

The measured 16-table row-cluster rANS stream is the leading deployment-rate
candidate, with exact per-row rANS as the simpler attribution reference. Rows or
short row chunks provide independent streams, and table-based symbol decode can
be assigned to warps. NVIDIA nvCOMP exposes GPU ANS in batched and experimental
device APIs, including warp cooperative execution
([nvCOMP Device API](https://docs.nvidia.com/cuda/nvcomp/device_api.html)).
The current Python rANS streams are research formats, not nvCOMP-compatible, so
GPU throughput still requires a dedicated implementation and benchmark.

Parallel rANS is not free: independent partitions add state and boundary
metadata. Recoil explicitly studies this overhead and decoder-adaptive
parallelism on CPUs and GPUs
([Recoil](https://arxiv.org/abs/2306.12141)). The next targeted experiment should
therefore sweep:

```text
model granularity: exact row -> clustered rows -> fixed layer table
stream granularity: row -> 2/4/8-row chunk -> fixed byte tile
frequency precision: 8/10/12/14 bits
decoder lanes: 1/2/4 interleaved rANS states per warp
```

The acceptance objective is not rate alone:

```text
min complete_bpw
subject to decode_GB/s, random-access granularity,
           fused-decode feasibility, and bounded scratch/table memory.
```

### Custom-hardware candidates

The following are tagged as promising but unvalidated:

1. Multi-lane tANS/rANS with a small row-cluster table, fused into ternary
   unpack/add/sub selection.
2. Short-block enumerative decode implemented with bounded lookup and
   combinational recurrences rather than full-row big integers.
3. Nonzero bitmap plus packed sign planes for sparse corrections and direct
   dual-rail generation.
4. Fixed-size ternary block codes with constant-time random access when a small
   rate penalty is preferable to variable-length routing.

None of these has a synthesis, PPA, or end-to-end throughput result yet.

## Consequences For VQ/PQ

The strongest direct lossless baseline changes from base3+zlib to the best
complete entropy stream on the same source. Rebaselining all existing exact
VQ/PQ residual candidates gives:

```text
0 / 1365 candidates beat best-direct lossless.
```

On real weights, even the closest exact candidates remain above best direct by
`0.1409`, `0.1639`, and `0.1730 bpw` for Q, K, and V. Exact VQ/PQ residual is
therefore not the lossless route.

Approximate VQ/PQ is a different question. Entropy-constrained VQ optimizes
distortion jointly with code length rather than treating every index as
`log2(K)` bits; this foundation predates modern LLM quantization
([Chou, Lookabaugh, and Gray](https://web.stanford.edu/class/ee398a/handouts/papers/Chou%20-%20EC%20VQ.pdf)).
Modern weight codecs likewise combine learned transforms, entropy-constrained
quantization, and downstream-aware distortion, as in
[NWC](https://arxiv.org/abs/2510.11234), while additive multi-codebook methods
such as [AQLM](https://arxiv.org/abs/2401.06118) focus on the lossy inference
trade-off.

The follow-up entropy-task-PQ V2 now entropy-codes indices in complete
executable streams and uses the objective family

```text
D_task + lambda_index * [-log2 p(index)]
       + lambda_sparse * R_complete(sparse correction)
       + lambda_codebook * R(codebooks).
```

Sparse correction must count positions, values, row pointers, alignment, and
headers. Lossless residuals compare to row-enumerative/rANS; approximate points
compare at equal complete rate and require held-out PPL/downstream validation.
V2 explicitly optimizes the occupancy proxy `-log2 p(index)` during fitting,
then encodes and charges the actual rANS stream and sweeps physical
sparse/codebook choices on the measured frontier; joint optimization of all
three physical rate terms remains future work. The next gate is preregistered
full-model quality for selection-chosen points, not another blind codec
expansion.

## Limitations

- Results cover layer-0 Q/K/V deterministic 64-row crops, not all layers or a
  full model bitstream.
- Python encode/decode timings are correctness diagnostics, not CPU or GPU
  performance measurements.
- Zstd/LZMA settings are engineering baselines, not exhaustive tuning.
- No CTW executable stream was built because the preregistered shuffle and KT
  diagnostics reject finite-order context as a promising deployment direction.
- The storage result does not imply hardwired RTL area, power, or timing.

## Evidence

- [Complete codec report](../results/lossless_entropy_boundaries_v3/LOSSLESS_ENTROPY_CODEC_REPORT.md)
- [Executable-stream accounting](../results/lossless_entropy_boundaries_v3/lossless_codec_results.csv)
- [Model boundaries](../results/lossless_entropy_boundaries_v3/source_model_bounds.csv)
- [Null-source audit](../results/lossless_entropy_boundaries_v3/source_control_audit.csv)
- [External stream manifest](../results/lossless_entropy_boundaries_v3/stream_manifest.csv)
- [Exact residual rebaseline](../results/lossless_entropy_boundaries_v3/EXACT_RESIDUAL_REBASELINE.md)
- [Independent V3 review and resolution](../reviews/lossless_entropy_codec_v3_review.md)
- [Independent V2 rereview](../reviews/lossless_entropy_codec_rereview.md)
- [Codec implementation](../scripts/lossless_entropy_codecs.py)
- [Experiment driver](../scripts/run_lossless_entropy_comparison.py)
