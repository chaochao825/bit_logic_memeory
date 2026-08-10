from __future__ import annotations

import hashlib

import numpy as np
import pytest

from scripts import lossless_entropy_codecs
from scripts.run_source_function_allocator import (
    attach_selection_oracle_regret,
    average_ranks,
    decision_rows,
    load_raw_fisher,
    prediction_diagnostics,
    require_converged_candidate,
    spearman_rank_correlation,
    verify_lossless_stream,
)


def test_load_raw_fisher_replays_persisted_importance_floor(tmp_path) -> None:
    path = tmp_path / "signals.npz"
    np.savez(path, row_gradient_mean_square=np.asarray([0.0, 1.0]))

    selected = load_raw_fisher(path, np.asarray([0, 1], dtype=np.int64))

    assert np.allclose(selected, [5e-9, 1.0], rtol=0.0, atol=1e-18)


def test_require_converged_candidate_fails_closed() -> None:
    require_converged_candidate(
        {"fit_all_components_converged": "True"}, "model:layer:projection"
    )
    with pytest.raises(ValueError, match="did not converge"):
        require_converged_candidate(
            {"fit_all_components_converged": "False"},
            "model:layer:projection",
        )


def test_verify_lossless_stream_decodes_exact_source(tmp_path) -> None:
    weights = np.asarray([[1, 0, -1], [-1, 1, 0]], dtype=np.int8)
    encoded = lossless_entropy_codecs.encode(weights, "base3_raw")
    stream_path = tmp_path / "exact.blmec"
    stream_path.write_bytes(encoded.stream)
    row = {
        "stream_path": stream_path.name,
        "total_bytes": str(len(encoded.stream)),
        "stream_sha256": hashlib.sha256(encoded.stream).hexdigest(),
    }

    assert (
        verify_lossless_stream(
            row,
            lossless_path=tmp_path / "lossless_codec_results.csv",
            weights=weights,
        )
        == stream_path
    )


def test_verify_lossless_stream_rejects_wrong_source(tmp_path) -> None:
    weights = np.asarray([[1, 0, -1]], dtype=np.int8)
    encoded = lossless_entropy_codecs.encode(weights, "base3_raw")
    stream_path = tmp_path / "exact.blmec"
    stream_path.write_bytes(encoded.stream)
    row = {
        "stream_path": stream_path.name,
        "total_bytes": str(len(encoded.stream)),
        "stream_sha256": hashlib.sha256(encoded.stream).hexdigest(),
    }

    with pytest.raises(ValueError, match="does not reconstruct"):
        verify_lossless_stream(
            row,
            lossless_path=tmp_path / "lossless_codec_results.csv",
            weights=np.asarray([[1, 1, -1]], dtype=np.int8),
        )


def summary(scope: str, target: float, method: str, nmse: float) -> dict[str, object]:
    return {
        "scope": scope,
        "target_bpw": target,
        "method": method,
        "heldout_raw_fisher_nmse": nmse,
    }


def test_decision_requires_every_baseline_at_common_target() -> None:
    rows = [
        summary("cross_model", 1.0, "combined_source_function", 0.5),
        summary("cross_model", 1.0, "uniform_pq", 1.0),
        summary("cross_model", 1.0, "global_entropy_pq", 1.0),
        summary("cross_model", 1.0, "row_source_only", 1.0),
    ]
    decisions, outcome = decision_rows(
        rows,
        {
            "cross_model_min_relative_gain": 0.05,
            "cross_model_min_winning_targets": 1,
            "within_model_min_winning_targets": 1,
        },
    )

    assert decisions == []
    assert outcome == "NEGATIVE_TRANSFER"


def test_average_ranks_and_spearman_handle_ties() -> None:
    assert np.array_equal(average_ranks([3.0, 1.0, 1.0]), [3.0, 1.5, 1.5])
    assert spearman_rank_correlation([1.0, 2.0, 3.0], [2.0, 4.0, 8.0]) == 1.0
    assert spearman_rank_correlation([1.0, 2.0, 3.0], [8.0, 4.0, 2.0]) == -1.0


def test_prediction_diagnostics_rank_frozen_portfolios() -> None:
    rows = []
    for index, method in enumerate(("a", "b", "c"), start=1):
        rows.append(
            {
                "scope": "cross_model",
                "fold": "test",
                "target_bpw": 1.0,
                "method": method,
                "calibration_source_cost": float(index),
                "calibration_combined_cost": float(index),
                "selection_oracle_cost": float(index),
                "heldout_raw_fisher_error": float(index * 2),
            }
        )

    diagnostics = prediction_diagnostics(rows)

    assert len(diagnostics) == 1
    assert diagnostics[0]["source_cost_spearman"] == 1.0
    assert diagnostics[0]["calibration_source_function_spearman"] == 1.0
    assert diagnostics[0]["selection_split_spearman"] == 1.0


def test_prediction_diagnostics_marks_constant_rank_explicitly() -> None:
    rows = []
    for method in ("a", "b", "c"):
        rows.append(
            {
                "scope": "cross_model",
                "fold": "test",
                "target_bpw": 1.0,
                "method": method,
                "calibration_source_cost": 1.0,
                "calibration_combined_cost": 1.0,
                "selection_oracle_cost": 1.0,
                "heldout_raw_fisher_error": 2.0,
            }
        )

    diagnostics = prediction_diagnostics(rows)

    assert diagnostics[0]["status"] == "UNDEFINED_CONSTANT_RANK"
    assert np.isnan(diagnostics[0]["calibration_source_function_spearman"])


def test_prediction_diagnostics_marks_insufficient_methods() -> None:
    diagnostics = prediction_diagnostics(
        [
            {
                "scope": "cross_model",
                "fold": "test",
                "target_bpw": 0.5,
                "method": "uniform_pq",
                "calibration_source_cost": 1.0,
                "calibration_combined_cost": 1.0,
                "selection_oracle_cost": 1.0,
                "heldout_raw_fisher_error": 2.0,
            }
        ]
    )

    assert diagnostics[0]["status"] == "INSUFFICIENT_METHODS"
    assert np.isnan(diagnostics[0]["source_cost_spearman"])


def test_attach_selection_oracle_regret() -> None:
    rows = [
        {
            "scope": "cross_model",
            "fold": "test",
            "target_bpw": 1.0,
            "method": "selection_oracle",
            "heldout_raw_fisher_nmse": 0.5,
        },
        {
            "scope": "cross_model",
            "fold": "test",
            "target_bpw": 1.0,
            "method": "combined_source_function",
            "heldout_raw_fisher_nmse": 0.75,
        },
    ]

    enriched = attach_selection_oracle_regret(rows)

    assert enriched[0]["selection_oracle_regret_ratio"] == 0.0
    assert enriched[1]["selection_oracle_regret_ratio"] == 0.5
