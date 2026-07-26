import unittest

from scripts.summarize_synthesis_calibrated_v4_dc import (
    optimizer_classification,
    source_closure_matches,
)


class SummarizeSynthesisCalibratedV4DcTest(unittest.TestCase):
    def test_no_route_collapse(self) -> None:
        self.assertEqual(
            optimizer_classification(
                hardwired_blocks=0,
                residual_coefficients=0,
                generic_cell_delta=0,
                dc_cell_delta=0,
                area_delta_pct=0.0,
            ),
            "no_route_collapsed_to_direct",
        )

    def test_generic_absorption_can_diverge_after_mapping(self) -> None:
        self.assertEqual(
            optimizer_classification(
                hardwired_blocks=6,
                residual_coefficients=7,
                generic_cell_delta=0,
                dc_cell_delta=11,
                area_delta_pct=0.2,
            ),
            "generic_absorption_only_mapper_diverged",
        )

    def test_mapped_overhead(self) -> None:
        self.assertEqual(
            optimizer_classification(
                hardwired_blocks=39,
                residual_coefficients=47,
                generic_cell_delta=44,
                dc_cell_delta=3281,
                area_delta_pct=17.94,
            ),
            "exact_residual_mapped_overhead",
        )

    def test_source_closure_matches_remote_absolute_path(self) -> None:
        source = "synthesis_calibrated_vq_v4/q_proj/Generated.sv"
        self.assertTrue(
            source_closure_matches(
                source, f"/home/asic5/EDA_flow/rtl/src/{source}"
            )
        )
        self.assertTrue(source_closure_matches(source, source))
        self.assertFalse(
            source_closure_matches(source, "/tmp/other/q_proj/Generated.sv")
        )
        self.assertFalse(source_closure_matches("", "/tmp/Generated.sv"))


if __name__ == "__main__":
    unittest.main()
