# Theory: Fixed Ternary Logic Reuse

## 1. Problem Boundary

For a fixed BitNet layer,

```text
W in {-1, 0, +1}^{M x N}
y = W x
```

this project compiles `x -> W x` directly into arithmetic logic. It does not
first synthesize an address-to-weight ROM and it does not read a runtime weight
object.

```text
+1 -> add x
-1 -> subtract x
 0 -> emit no term
```

Dual-rail `pos/neg` is a useful logical description:

```text
+1 -> pos=1, neg=0
 0 -> pos=0, neg=0
-1 -> pos=0, neg=1
```

The generated datapath normally does not materialize those rails. It uses the
known coefficient to emit a direct connection, two's-complement negation, or
no contribution.

## 2. Entropy And Collision Probability

Let:

```text
p- = P(W=-1)
p0 = P(W=0)
p+ = P(W=+1)
```

The per-weight Shannon entropy is:

```text
H1 = -sum_v p_v log2(p_v)
```

Exact segment collisions are governed more directly by collision entropy:

```text
H2 = -log2(p-^2 + p0^2 + p+^2)
```

For independent ternary entries, two length-`t` column segments match with:

```text
P_copy(t) = (p-^2 + p0^2 + p+^2)^t = 2^(-t H2)
```

They are exact negatives with:

```text
P_neg(t) = (2 p- p+ + p0^2)^t
```

COPY and NEG overlap only when both segments are all zero:

```text
P_overlap(t) = p0^(2t)
P_copy_or_neg = P_copy + P_neg - P_overlap
```

For `N` columns, the expected number of unordered candidate pairs is:

```text
E[C] = N(N-1)/2 * P_copy_or_neg
```

This predicts candidate collisions, not the number of disjoint pairs that can
be implemented simultaneously.

## 3. When Exact Reuse Is Legal

For row tile `[r0:r1)`, column segment `j` is:

```text
c_j = W[r0:r1, j]
```

An exact K=2 pair is legal only when:

```text
COPY: c_j =  c_i
NEG:  c_j = -c_i
```

The arithmetic transformation is:

```text
COPY: W_i x_i + W_j x_j = W_i (x_i + x_j)
NEG:  W_i x_i + W_j x_j = W_i (x_i - x_j)
```

Each column segment may participate in at most one selected pair within a row
tile. The maximum disjoint pairing for a signed equivalence class containing
`k` segments is `floor(k/2)`.

The raw segment reuse ratio is:

```text
reuse_ratio =
    matched_column_segments / total_column_segments
  = 2 * selected_pair_count / total_column_segments
```

This answers how many segments enter exact pairs. It does not measure useful
arithmetic removal when all-zero segments dominate. Therefore the analysis
also reports:

```text
nonzero_weighted_reuse =
    eliminated_nonzero_terms / direct_nonzero_terms
```

The distinction matters in the measured data. Mean raw reuse remains around
3.7% at tile 64/128 because of zero-segment collisions, while mean
nonzero-weighted reuse falls to `2.8e-5` at tile 64 and zero at tile 128.

## 4. Shuffle Null Models

Each representative crop is compared against four deterministic null models:

1. `global_entry_shuffle`
   Preserves global ternary counts.
2. `row_order_shuffle`
   Preserves complete rows but changes which adjacent rows share a tile.
3. `zero_mask_sign_shuffle`
   Preserves every zero location and shuffles signs over nonzero positions.
4. `per_row_trit_shuffle`
   Preserves each row's positive, zero, and negative counts while destroying
   cross-column motifs.

For statistic `C`:

```text
Excess = (C_real - mean(C_null)) / mean(C_null)
Z = (C_real - mean(C_null)) / std(C_null)
```

The experiment uses 24 real tensors, two fixed-seed representative crops per
tensor, five tile sizes, four null models, and eight repeats per null.

Measured interpretation:

- Tile 8 has substantial collision opportunity, but much of it is explained
  by the ternary marginals and local zero/sign structure.
- Against the strict per-row trit-preserving null, tile-8 median
  nonzero-weighted `Z` is about `0.97`; only 18/48 crop rows exceed `Z=2`.
- Tile 16 has very little useful exact-pair reuse: mean nonzero-weighted reuse
  is `0.00355`.
- Tile 32 and above have effectively no useful exact COPY/NEG opportunity.

The data therefore does not support a broad claim that training creates a
large exact column-segment codebook. There are local exceptions, especially at
short tiles, but the dominant aggregate behavior is collision-driven and
tile-sensitive.

## 5. Hardware-Aware Pair Selection

Counting pairs is not an area model. A candidate pair receives:

```text
G =
    removed accumulator-width work
  - pre-add/sub creation cost
  - lambda_depth * depth penalty
  - lambda_distance * column distance
  - lambda_fanout * fanout penalty
```

The implementation uses maximum-weight matching over positive-gain exact
COPY/NEG edges. Defaults are:

```text
XW = 8
ACCW = 32
max_fanout = 16
max_column_distance = 64
```

This cost is a search proxy. Only library-mapped synthesis can establish
standard-cell area, power, or timing.

## 6. Signed Common Subexpression Elimination

Exact COPY/NEG requires complete column segments to match. Signed CSE relaxes
that structural condition while preserving exact arithmetic:

```text
z = x_i + x_j
z = x_i - x_j
```

A shared `z` may serve only the output rows where the corresponding two
weights match its signed pattern. Other rows retain direct terms. In the first
implementation:

- expressions contain exactly two activation terms;
- each `(row, column)` weight term is consumed at most once;
- fanout and column distance are bounded;
- uncovered nonzero weights always use the Direct fallback;
- no approximation or residual is used.

Across 48 representative 32x128 crops, the FA-equivalent structural proxy
reports mean reductions of 37.8%, 40.6%, and 42.6% for tile 8, 16, and 32.
This is only a topology proxy; standard-cell synthesis determines whether the
sharing survives mapping profitably.

## 7. Fault Amplification

For an additive error `e_g` at one arithmetic node:

```text
A_g = ||dy/de_g||_2^2
R_out = E[||y_fault-y||_2^2] / E[||y||_2^2]
```

With unit coefficients, `A_g` equals the number of output rows consuming the
node. An ordinary term or row-tree node has `A_g=1`. A shared node has
`A_g=fanout`.

The measured maximum is `A_g=11` under a configured fanout limit of 16.
Sharing therefore introduces bounded but real common-mode fault domains.

## 8. Claim Gates

The method is considered broadly positive only if all of the following hold:

1. Real useful reuse exceeds strict shuffle nulls across representative data.
2. All reconstructed weights and arithmetic outputs are bit-exact.
3. Standard-cell area or power improves consistently, not only structurally.
4. Timing does not degrade materially.
5. Results hold across layers, projections, crops, and more than one tile.
6. Shared-node fault amplification is acceptable for the target reliability
   requirements.

Functional equivalence alone is not a PPA claim.

## 9. Related Work

- [Unrolling Ternary Neural Networks](https://arxiv.org/abs/1909.04509)
- [LogicNets](https://arxiv.org/abs/2004.03021)
- [Common Subexpression-based Compression and Multiplication of Sparse Constant Matrices](https://arxiv.org/abs/2303.16106)
- [TOM: A Ternary Read-only Memory Accelerator](https://arxiv.org/abs/2602.20662)
