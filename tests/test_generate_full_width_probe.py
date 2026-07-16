import unittest

import numpy as np

from scripts.generate_full_width_probe import probe_vectors


class FullWidthProbeTest(unittest.TestCase):
    def test_probe_vectors_are_deterministic_and_bounded_int8(self):
        first = probe_vectors(64, 123)
        second = probe_vectors(64, 123)
        self.assertEqual([name for name, _ in first], [name for name, _ in second])
        self.assertEqual(len(first), 9)
        for (_, left), (_, right) in zip(first, second):
            self.assertTrue(np.array_equal(left, right))
            self.assertGreaterEqual(int(left.min(initial=0)), -128)
            self.assertLessEqual(int(left.max(initial=0)), 127)


if __name__ == "__main__":
    unittest.main()
