# Ternary VQ Theory and Accounting

## Problem

For a fixed ternary BitNet matrix

```text
W in {-1, 0, +1}^{M x N}
```

split each row into length-`d` blocks and approximate every block with a
ternary codeword:

```text
W_hat[r, g] = C[I[r, g]]
C in {-1, 0, +1}^{K x d}
```

The runtime matrix-vector product can then be evaluated without reconstructing
the scalar weights:

```text
p[g, k] = dot(C[k], x[g])
y[r] = sum_g p[g, I[r, g]]
```

The codebook dot products are fixed-model arithmetic. Only the indices remain
runtime data.

## Rate Accounting

For `G = ceil(N / d)` blocks per row, the fixed-width index contribution is

```text
R_index_fixed = ceil(log2(K)) / d
```

bits per original weight. The codebook contribution is amortized over the
represented matrix:

```text
R_codebook = K * d * codeword_storage_bits / (M * N)
```

The ideal entropy lower bound for the index stream is

```text
H(I) = -sum_k p_k * log2(p_k)
R_index_entropy = H(I) / d
```

The experiment reports fixed index rate, ideal entropy rate, local-palette
rate, codebook payload, metadata, escape bitmap, and raw escape payload
separately. `practical_bpw` is the complete decodable accounting model used
for rate comparisons. It is not replaced by `H(I)`.

The ternary codebook and exact escape payload are charged at `log2(3)` bits
per trit, matching the raw ternary reference and assuming efficient packed
base-3 storage over a sufficiently long stream. The repository does not
implement a serialized bitstream codec, so `practical_bpw` is an accounting
result rather than a measured file size.

The raw ternary reference is

```text
log2(3) = 1.5849625007 bit/weight
```

and the hardware-first target explored here is below `1.2 bit/weight`.

## Distortion Objectives

Weight-MSE training minimizes

```text
sum_b ||w_b - c_I(b)||_2^2
```

where `b` indexes weight blocks. Activation-aware training instead minimizes a
quadratic proxy for layer-output error:

```text
E_x[||(W - W_hat)x||_2^2]
```

With a diagonal activation covariance estimate, block assignment becomes

```text
sum_j sigma_j^2 * (w_j - c_j)^2
```

The implementation records the calibration dataset identity, calibration hash,
sample count, and covariance mode. This prevents a weight-MSE result from being
reported as activation-aware.

## Escape Correction

An optional escape set stores selected blocks exactly:

```text
W_hat[b] = W[b]             if escape[b] = 1
W_hat[b] = C[I[b]]          otherwise
```

The practical rate includes the escape bitmap and exact ternary payload.
Escape correction improves reconstruction but does not make the codebook
arithmetic exact for non-escaped blocks.

An escape-enabled row is not allowed to inherit no-escape perplexity or
integrated hardware evidence. Such a row requires its own model evaluation
and a hardware escape/fallback path whose storage, selection, and arithmetic
costs are included.

## Evaluation Gates

A VQ configuration is interesting only when all relevant gates are reported:

1. `practical_bpw`, not only fixed index width or entropy.
2. Weight MSE, exact-weight fraction, and layer-output NMSE.
3. End-to-end perplexity on held-out text.
4. Codebook arithmetic area and delay after standard-cell mapping.
5. Selector cost at a stated codebook reuse factor.

Low rate alone is not a positive result. In the current sweep, 2,218 evaluated
rows are below `1.2 bit/weight`, but none simultaneously has output NMSE below
`1e-3`. Single-projection perplexity tests also show material degradation, so
the present VQ models do not pass the model-quality gate.

## Reproducibility Identity

Every published artifact is tied to:

- model checkpoint identifier;
- layer index and projection;
- source tensor hash;
- codebook hash;
- index hash;
- calibration hash when applicable;
- vector dimension, requested `K`, active `K`, seed, and escape fraction.

Hardware manifests additionally record the generated RTL hash and Signed-CSE
mapping hash. These hashes are the contract between software training,
generated arithmetic, simulation, and synthesis.
