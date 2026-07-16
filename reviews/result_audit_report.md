# Result Audit Report

| check | status | evidence | action |
| --- | --- | --- | --- |
| no_p_pa_claim | PASS | Reports state no PPA is claimed | none |
| all_equivalence_has_pass_fail | PASS | equiv_tests.csv has pass column | fix CSV generation |
| negative_reuse_reported_cleanly | PASS | reuse_opportunity=Positive | none |
| gate_proxy_not_ppa | PASS | gate_proxy note column | add no-PPA note |
| synthetic_fallback_marked | PASS | fallback_used=False | mark fallback |
| no_route_a_claim | PASS | Route A is not used in this flow | none |
| mapping_weight_only | PASS | mapping code only compares weight column segments | none |
| rtl_design_synth_subset | PASS | static design scan | inspect RTL |
| banned_claim_scan | PASS | no banned claim phrases found | none |