# Hierarchical VQ V2 Summary

## 1. Commands

```bash
python scripts/audit_hierarchical_vq_v2.py
python -m unittest discover -s tests -p "test_*.py"
```

EDA results are reconstructed from the checked-in VCS/DC manifests with
`collect_hierarchical_vq_vcs.py` and `collect_hierarchical_vq_dc.py`.

## 2. Dataset and Layer

- Model: local BitNet `bitnet_b1_58-3B` checkpoint.
- Tensor: layer-0 `q_proj`.
- Fair sweep: 256 calibration and 256 held-out samples per method.
- Perplexity smoke: C4 and WikiText-2, 8 x 2,048-token sequences.
- RTL crop: 16 output rows, 8 input groups, vector dimension 8.

## 3. Key Results

- Task-aware NMSE wins: 38 / 48 approximate matched pairs.
- Median task/matched NMSE ratio: 0.760498.
- Full `q_proj` NMSE: 0.010079 task-aware versus 0.013210 matched.
- Joint `bpw < 1.58` and `NMSE < 1e-3`: 0 approximate rows.
- VCS: 3 / 3 runs PASS, 75 vectors and 2,400 comparisons.
- DC: 11 / 11 controlled runs pass with documented waivers.
- Python exact Hamming-0 hybrid maps identically to direct RTL.
- Approximate mapped area is mixed: roughly +2.2% to +2.35% at
  1.3-2.0 ns, and -1.69% at the 1.0 ns timing point.
- Chisel 2 ns controlled pair: -0.74% area and +2.12% QoR path length.

## 4. Pass/Fail

```text
Functional validation:          PASS
Task-aware quality trend:       POSITIVE
Joint quality/hardware result:  NEGATIVE
Mapped hardware result:         MIXED
Overall deployment decision:    NO-GO
```

No post-layout PPA or activity-based power improvement is claimed.

## 5. Next Experiment

Train codeword routing with an explicit task-distortion plus
frequency/selector/fallback hardware objective, then repeat full-layer quality
validation before extending the synthesis sweep.
