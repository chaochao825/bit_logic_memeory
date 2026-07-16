import unittest

import numpy as np

from scripts.generate_signed_cse_rtl import (
    artifact_stem,
    generate_direct_module,
    generate_testbench,
    sv_literal,
)


class GenerateSignedCseRtlTest(unittest.TestCase):
    def test_sv_literal_uses_concrete_width(self):
        self.assertEqual(sv_literal(7, 32), "32'sd7")
        self.assertEqual(sv_literal(-9, 16), "-16'sd9")

    def test_artifact_stem_is_short_stable_and_identifying(self):
        stem = artifact_stem(3, 20, "down_proj", 16, "1234567890abcdef")
        self.assertEqual(stem, "c03_l20_dn_t16_h12345678")
        self.assertLess(len(stem), 40)

    def test_flat_ports_use_explicit_lane_signedness_casts(self):
        weight = np.array([[1, -1]], dtype=np.int8)
        text, _ = generate_direct_module(
            "direct_example",
            weight,
            x_width=8,
            acc_width=32,
            weight_hash="0123456789abcdef",
        )

        self.assertIn("input  logic [15:0] i_x_flat", text)
        self.assertIn("output logic [31:0] o_y_flat", text)
        self.assertIn("sx_x = $signed(", text)
        self.assertIn("neg_acc = $signed(~value)", text)
        self.assertIn("= $unsigned(d_sum_r0_", text)

    def test_testbench_is_compatible_with_legacy_vcs_literal_grammar(self):
        weight = np.array([[1, -1]], dtype=np.int8)
        vectors = [("directed", np.array([3, -2], dtype=np.int8))]
        text = generate_testbench(
            "tb_example",
            "direct_example",
            "copyneg_example",
            "cse_example",
            weight,
            vectors,
            x_width=8,
            acc_width=32,
        )

        self.assertIn("expected_y = 32'sd5;", text)
        self.assertNotIn("ACCW'sd", text)
        self.assertIn('$display("SIM_SUMMARY PASS");', text)
        self.assertIn('$display("SIM_SUMMARY FAIL");', text)


if __name__ == "__main__":
    unittest.main()
