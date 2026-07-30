# Full-Projection Entropy-Task-PQ PPL Report

## Scope

This is a preregistered layer-0 Q/K/V substitution test. Candidate hyperparameters were frozen before PPL evaluation. It is not a full-model quantization result and makes no throughput or PPA claim.

## Results

| Scenario | Dataset | Complete bpw | Perplexity | Relative increase | Gate |
|---|---|---:|---:|---:|---|
| baseline | wikitext2_test | n/a | 36.115310 | 0.0000% | PASS |
| baseline | c4_validation | n/a | 40.742372 | 0.0000% | PASS |
| q_only | wikitext2_test | 1.037651 | 37.732863 | 4.4789% | FAIL |
| q_only | c4_validation | 1.037651 | 41.935591 | 2.9287% | FAIL |
| k_only | wikitext2_test | 1.085555 | 37.022118 | 2.5109% | FAIL |
| k_only | c4_validation | 1.085555 | 41.396608 | 1.6058% | FAIL |
| v_only | wikitext2_test | 1.093246 | 36.327358 | 0.5871% | PASS |
| v_only | c4_validation | 1.093246 | 40.853789 | 0.2735% | PASS |
| qkv_joint | wikitext2_test | 1.072151 | 39.207300 | 8.5614% | FAIL |
| qkv_joint | c4_validation | 1.072151 | 42.906374 | 5.3114% | FAIL |

## Decision

- Technical integrity gate: PASS
- Frozen quality gate: FAIL
- A failed quality gate is a Negative transfer result; it does not authorize retuning on these evaluation sequences.
