from __future__ import annotations

import pytest

from scripts.analyze_source_function_capacity import aggregate_capacity, parse_shape


def endpoint(projection: str, bpw: float) -> dict[str, object]:
    return {
        "model": "model",
        "layer": 0,
        "projection": projection,
        "codec": "exact",
        "crop_weight_count": 10,
        "crop_total_bits": int(bpw * 10),
        "crop_total_bpw": bpw,
        "source_weight_count": 100,
        "sampled_rate_shape_weighted_bits": bpw * 100,
    }


def test_parse_shape_is_strict() -> None:
    assert parse_shape("32x64") == (32, 64)
    with pytest.raises(ValueError, match="invalid"):
        parse_shape("32")


def test_aggregate_capacity_reports_non_ppa_upper_bound() -> None:
    rows = [endpoint(projection, 1.0) for projection in (
        "q_proj",
        "k_proj",
        "v_proj",
        "o_proj",
        "up_proj",
        "down_proj",
    )]

    aggregates = aggregate_capacity(rows)
    measured = next(
        row
        for row in aggregates
        if row["projection"] == "ALL" and row["basis"] == "measured_crop"
    )

    assert measured["total_bpw"] == pytest.approx(1.0)
    assert measured["payload_reduction_vs_1p58"] == pytest.approx(1.0 - 1.0 / 1.58)
    assert measured["illustrative_total_die_reduction_upper_bound"] == pytest.approx(
        0.58 * (1.0 - 1.0 / 1.58)
    )
    assert measured["local_ppa_claim"] is False
