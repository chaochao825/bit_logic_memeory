# Shared-Node Fault Amplification

## Fault Model

The experiment injects one additive arithmetic error `e_g` at exactly one
node output while leaving every other node unchanged. The default error is one
least-significant arithmetic unit. For a node whose value is consumed by `F`
output rows with coefficient `+1` or `-1`,

```text
A_g = ||dy / de_g||_2^2 = F
R_out = E[||y_fault - y||_2^2] / E[||y||_2^2]
      = F * e_g^2 / E[||y||_2^2]
```

This is an arithmetic-node fault model, not a transistor reliability or FIT
model. It isolates common-mode propagation from signal-bit significance.

## Coverage

- Representative real BitNet crops: 12
- Tile sizes: 8, 16, 32
- Node classes:
  - COPYNEG activation pre-adder
  - Signed CSE shared expression
  - row adder-tree node
  - ordinary non-shared term
- Numerical injection rows: 3756
- Numerical injection validation: PASS

## Results

- Maximum shared-node amplification `A_g`: 11
- Mean Signed CSE shared-node `A_g` across case/tile summaries: 3.27365
- Maximum normalized shared-node `R_out`: 3.787662e-06
- The configured mapping bounds expression fanout at
  `16`, so common-mode amplification is explicitly bounded but
  is greater than the single-output value of `1` whenever a node is shared.

## Interpretation

Signed CSE converts independent arithmetic terms into common-mode fault
domains. A unit fault in an ordinary term or row-tree node affects one output;
a unit fault in a shared node affects every consumer row. The normalized output
error remains small for the tested activation energy, but the relative
amplification is exactly the fanout. Therefore any area/timing benefit must be
judged together with fanout, physical duplication, and fault-containment
requirements.

Detailed results are in `results/fault_amplification.csv`; sampled numerical
injections are in `results/fault_injection_validation.csv`.
