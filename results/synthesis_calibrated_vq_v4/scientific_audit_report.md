# Synthesis-Calibrated VQ V4 Scientific Audit

**Overall: PASS**

## Checks

- Ternary source artifacts: {'artifacts': 6, 'projections': ['down_proj', 'k_proj', 'o_proj', 'q_proj', 'up_proj', 'v_proj'], 'hash_resolved_mirrors': 5}
- Three-way task-signal split: {'artifacts': 6, 'calibration_samples': 256, 'selection_samples': 128, 'final_test_samples': 128, 'sequence_groups': [4, 2, 2]}
- Candidate/final-test policy: {'sparse_candidate_rows': 42, 'low_rank_candidate_rows': 66, 'total_correction_candidate_rows': 108, 'predeclared_base_final_test_reports': 6, 'correction_candidate_final_test_evaluations': 1, 'selected_correction_projection': 'k_proj'}
- Strict metadata replay: {'status': 'PASS', 'projection_count': 6}
- Complete codec roundtrip: {'projection_files': 6, 'files_with_exact_stream': 6}
- RTL and synthesis evidence: {'generic_validation_rows': 42, 'dc_rows': 10}
- Publication path portability: checked after structured freeze.

## Claim boundary

The audit establishes deterministic crop provenance, strict sequence-disjoint calibration/selection/final-test usage, complete codec accounting, bit-exact RTL validation, and report health for the measured synthesis crops. It does not establish full-model quality, full-layer PPA, routed timing, or global compression below the direct lossless baseline.
