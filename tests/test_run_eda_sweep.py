import unittest
from pathlib import Path
from tempfile import TemporaryDirectory

from scripts.run_eda_sweep import (
    add_direct_deltas,
    classify_intentional_constant_outputs,
    classify_intentional_pruned_inputs,
    classify_netlist_feedthrough_assigns,
    parse_area,
    parse_log_health,
    parse_power,
    parse_qor,
    parse_setup,
)


class RunEdaSweepTest(unittest.TestCase):
    def test_report_parsers(self):
        qor = """
Levels of Logic:          39.000000
Critical Path Length:      1.817217
Critical Path Slack:       3.182783
Leaf Cell Count:               6088
Buf/Inv Cell Count:            2557
Buf Cell Count:                 308
Inv Cell Count:                2249
Cell Area:              7291.494073
Total Number of Nets:          9603
Nets With Violations:             0
Overall Compile Wall Clock Time: 43.214115
"""
        area = """
Number of ports:                         1024
Number of nets:                          9603
Number of cells:                         6088
Number of combinational cells:           6088
Number of sequential cells:                 0
Number of macros/black boxes:               0
Number of buf/inv:                       2557
Buf/Inv area:                      966.545977
"""
        setup = """
  data arrival time                               2.494671
  slack (MET)                                     3.505329
"""
        power = """
ft_example      1.062    1.504   14.581    2.580 100.0
"""
        self.assertEqual(parse_qor(qor)["leaf_cell_count"], 6088)
        self.assertEqual(parse_qor(qor)["inverter_cell_count"], 2249)
        self.assertAlmostEqual(parse_qor(qor)["critical_path_ns"], 1.817217)
        self.assertEqual(parse_area(area)["black_box_count"], 0)
        self.assertAlmostEqual(parse_setup(setup)["max_data_arrival_ns"], 2.494671)
        self.assertAlmostEqual(parse_power(power, "ft_example")["total_power_mw"], 2.58)

    def test_warning_classification_and_deltas(self):
        health = parse_log_health(
            "Warning: Creating virtual clock. (UID-348)\n"
            "Warning: signed conversion. (VER-318)\n"
        )
        self.assertEqual(health["warning_ids"], "UID-348,VER-318")
        self.assertEqual(health["unexpected_warning_ids"], "VER-318")

        rows = [
            {
                "case_index": "0",
                "tile_m": "16",
                "clock_period_ns": "5.0",
                "compile_mode": "compile_ultra",
                "method": "direct",
                "total_cell_area": 100.0,
                "leaf_cell_count": 100,
                "critical_path_ns": 2.0,
                "total_power_mw": 1.0,
            },
            {
                "case_index": "0",
                "tile_m": "16",
                "clock_period_ns": "5.0",
                "compile_mode": "compile_ultra",
                "method": "signed_cse",
                "total_cell_area": 90.0,
                "leaf_cell_count": 80,
                "critical_path_ns": 2.2,
                "total_power_mw": 0.8,
            },
        ]
        add_direct_deltas(rows)
        self.assertAlmostEqual(rows[1]["area_reduction_pct_vs_direct"], 10.0)
        self.assertAlmostEqual(rows[1]["cell_reduction_pct_vs_direct"], 20.0)
        self.assertAlmostEqual(rows[1]["delay_reduction_pct_vs_direct"], -10.0)
        self.assertAlmostEqual(rows[1]["power_reduction_pct_vs_direct"], 20.0)

    def test_intentional_zero_lane_pruning_classification(self):
        with TemporaryDirectory() as directory:
            root = Path(directory)
            rtl = root / "rtl" / "example.sv"
            rtl.parent.mkdir(parents=True)
            rtl.write_text(
                "wire signed [XW-1:0] x_2 = "
                "$signed(i_x_flat[2*XW +: XW]);\n",
                encoding="utf-8",
            )
            warnings = "\n".join(
                "Warning: In design 'top', "
                f"port 'i_x_flat[{bit}]' is not connected to any nets. (LINT-28)"
                for bit in range(16, 24)
            )
            result = classify_intentional_pruned_inputs(
                warnings,
                {
                    "x_width": "8",
                    "shape_n": "4",
                    "rtl_file": "rtl/example.sv",
                },
                root,
            )
            self.assertTrue(result["lint28_expected"])
            self.assertEqual(result["intentional_pruned_input_lane_count"], 1)
            self.assertEqual(result["intentional_pruned_input_lanes"], "2")

            partial = classify_intentional_pruned_inputs(
                warnings.splitlines()[0],
                {
                    "x_width": "8",
                    "shape_n": "4",
                    "rtl_file": "rtl/example.sv",
                },
                root,
            )
            self.assertFalse(partial["lint28_expected"])
            self.assertEqual(partial["lint28_classification"], "partial_input_lane")

    def test_intentional_zero_output_lane_classification(self):
        with TemporaryDirectory() as directory:
            root = Path(directory)
            rtl = root / "rtl" / "example.sv"
            rtl.parent.mkdir(parents=True)
            rtl.write_text(
                "wire signed [ACCW-1:0] d_sum_r2_zero = '0;\n"
                "assign o_y_flat[2*ACCW +: ACCW] = "
                "$unsigned(d_sum_r2_zero);\n",
                encoding="utf-8",
            )
            lint52 = "\n".join(
                "Warning: In design 'top', output port "
                f"'o_y_flat[{bit}]' is connected directly to 'logic 0'. "
                "(LINT-52)"
                for bit in range(64, 96)
            )
            lint31 = "\n".join(
                "Warning: In design 'top', output port 'o_y_flat[95]' "
                f"is connected directly to output port 'o_y_flat[{bit}]'. "
                "(LINT-31)"
                for bit in range(64, 95)
            )
            result = classify_intentional_constant_outputs(
                lint31 + "\n" + lint52,
                {
                    "acc_width": "32",
                    "shape_m": "4",
                    "rtl_file": "rtl/example.sv",
                },
                root,
            )
            self.assertTrue(result["constant_output_expected"])
            self.assertEqual(result["intentional_constant_output_lane_count"], 1)
            self.assertEqual(result["intentional_constant_output_lanes"], "2")

            partial = classify_intentional_constant_outputs(
                lint52.splitlines()[0],
                {
                    "acc_width": "32",
                    "shape_m": "4",
                    "rtl_file": "rtl/example.sv",
                },
                root,
            )
            self.assertFalse(partial["constant_output_expected"])
            self.assertEqual(
                partial["constant_output_classification"],
                "partial_output_lane",
            )

    def test_vo4_requires_pure_wire_feedthrough(self):
        with TemporaryDirectory() as directory:
            netlist = Path(directory) / "top.v"
            netlist.write_text(
                "assign \\DP_OP_1/n3  = i_x_flat[25];\n",
                encoding="utf-8",
            )
            result = classify_netlist_feedthrough_assigns(
                "Warning: Verilog assign statements are written out. (VO-4)\n",
                netlist,
            )
            self.assertTrue(result["vo4_expected"])
            self.assertEqual(result["netlist_assign_count"], 1)
            self.assertEqual(
                result["vo4_classification"],
                "pure_wire_feedthrough_assignments",
            )

            netlist.write_text(
                "assign o_y = a + b;\n",
                encoding="utf-8",
            )
            rejected = classify_netlist_feedthrough_assigns(
                "Warning: Verilog assign statements are written out. (VO-4)\n",
                netlist,
            )
            self.assertFalse(rejected["vo4_expected"])
            self.assertEqual(
                rejected["vo4_classification"],
                "non_feedthrough_assignment",
            )


if __name__ == "__main__":
    unittest.main()
