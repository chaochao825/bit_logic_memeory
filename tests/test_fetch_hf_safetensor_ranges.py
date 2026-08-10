from __future__ import annotations

import sys
import struct
import unittest
from pathlib import Path
from unittest import mock

import numpy as np


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import fetch_hf_safetensor_ranges as ranges


class FetchHfSafetensorRangesTests(unittest.TestCase):
    def test_fetch_range_rejects_wrong_content_range(self) -> None:
        class Response:
            status = 206
            headers = {"Content-Range": "bytes 1-2/10"}

            def __enter__(self) -> "Response":
                return self

            def __exit__(self, *args: object) -> None:
                return None

            def read(self, _: int) -> bytes:
                return b"ab"

        with mock.patch.object(ranges.urllib.request, "urlopen", return_value=Response()):
            with self.assertRaisesRegex(ValueError, "different byte range"):
                ranges._fetch_range("https://example.invalid/shard", 0, 2, retries=1)

    def test_fetch_header_rejects_remote_size_change(self) -> None:
        raw_header = b'{"x":1}'
        with mock.patch.object(
            ranges,
            "_fetch_range",
            side_effect=[
                (struct.pack("<Q", len(raw_header)), 100),
                (raw_header, 101),
            ],
        ):
            with self.assertRaisesRegex(ValueError, "object size changed"):
                ranges.fetch_header("https://example.invalid/shard")

    def test_decode_float16_and_bfloat16(self) -> None:
        float16 = np.asarray([[1.5, -2.0], [0.0, 3.25]], dtype="<f2")
        np.testing.assert_array_equal(
            ranges.decode_tensor_payload(float16.tobytes(), "F16", (2, 2)),
            float16,
        )
        float32 = np.asarray([1.0, -2.5, 0.0], dtype=np.float32)
        bfloat16 = (float32.view(np.uint32) >> 16).astype("<u2")
        np.testing.assert_array_equal(
            ranges.decode_tensor_payload(bfloat16.tobytes(), "BF16", (3,)),
            float32,
        )

    def test_decode_rejects_wrong_shape_or_dtype(self) -> None:
        with self.assertRaisesRegex(ValueError, "length"):
            ranges.decode_tensor_payload(b"\x00\x00", "F32", (1,))
        with self.assertRaisesRegex(ValueError, "unsupported"):
            ranges.decode_tensor_payload(b"\x00", "F8", (1,))


if __name__ == "__main__":
    unittest.main()
