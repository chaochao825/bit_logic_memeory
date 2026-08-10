#!/usr/bin/env python3
"""Screen hierarchical VQ heads with synthesis-calibratable costs."""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
from dataclasses import asdict
from pathlib import Path
from typing import Mapping, Sequence

import numpy as np

if __package__:
    from . import hierarchical_vq
    from . import hierarchical_vq_experiment
    from . import vq_core
    from . import vq_experiment
else:
    import hierarchical_vq
    import hierarchical_vq_experiment
    import vq_core
    import vq_experiment


def sha256_array(array: np.ndarray) -> str:
    return hashlib.sha256(np.ascontiguousarray(array).tobytes()).hexdigest()


def write_csv(path: Path, rows: Sequence[Mapping[str, object]]) -> None:
    fields: list[str] = []
    seen = set()
    for row in rows:
        for field in row:
            if field not in seen:
                seen.add(field)
                fields.append(field)
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields)
        writer.writeheader()
        writer.writerows(rows)


def load_observed_configs(
    calibration_path: Path,
) -> dict[str, hierarchical_vq.HardwareCostConfig]:
    calibration = json.loads(calibration_path.read_text(encoding="utf-8"))
    observed = calibration["observed_met_timing"]
    features = calibration["structural_features"]
    direct_term = float(observed["direct_combinational_area_per_nonzero_term_um2"])
    saved_term_area = float(observed["proxy_terms_saved"]) * direct_term
    hybrid_delta = float(observed["hybrid_area_delta_um2"])
    route_count = int(features["hardwired_blocks"])
    fanout_square_sum = int(features["head_fanout_square_sum"])
    bundled_route = (
        (hybrid_delta + saved_term_area) / route_count if route_count else 0.0
    )
    fanout_coefficient = (
        (hybrid_delta + saved_term_area) / fanout_square_sum
        if fanout_square_sum
        else 0.0
    )
    residual_term = float(
        observed["exact_area_delta_per_residual_coefficient_um2"]
    )
    return {
        "terms_only": hierarchical_vq.HardwareCostConfig(),
        "observed_route_bundle": hierarchical_vq.HardwareCostConfig(
            direct_term_cost=direct_term,
            head_term_cost=direct_term,
            selector_cost=bundled_route,
            residual_term_cost=residual_term,
        ),
        "observed_fanout_attribution": hierarchical_vq.HardwareCostConfig(
            direct_term_cost=direct_term,
            head_term_cost=direct_term,
            residual_term_cost=residual_term,
            fanout_quadratic_cost=fanout_coefficient,
        ),
    }


def screen_plan(
    original: np.ndarray,
    plan: hierarchical_vq.HardwiredHybridPlan,
    layout: vq_core.BlockLayout,
    config_name: str,
    config: hierarchical_vq.HardwareCostConfig,
    *,
    exact_residual: bool,
) -> tuple[dict[str, object], list[dict[str, object]]]:
    pruned, decisions = hierarchical_vq.prune_plan_by_hardware_cost(
        original,
        plan,
        config,
        exact_residual=exact_residual,
        valid_dims=layout.valid_dims,
    )
    reconstructed = hierarchical_vq.reconstruct_hybrid_blocks(original, pruned)
    mismatch_count = int(np.count_nonzero(reconstructed != original))
    if exact_residual:
        residual = original.astype(np.int16) - reconstructed.astype(np.int16)
        if np.any((residual < -2) | (residual > 2)):
            raise AssertionError("exact residual coefficient is outside [-2, 2]")
        exact_reconstructed = reconstructed.astype(np.int16) + residual
        exact_match = bool(np.array_equal(exact_reconstructed, original))
    else:
        residual = np.zeros_like(original, dtype=np.int16)
        exact_match = mismatch_count == 0

    direct_terms = 0
    for group, width in enumerate(layout.valid_dims):
        direct_terms += int(np.count_nonzero(original[:, group, : int(width)]))
    direct_cost = direct_terms * config.direct_term_cost
    original_fallback_terms = 0
    for group, width in enumerate(layout.valid_dims):
        mask = plan.route_kind[:, group] == hierarchical_vq.ROUTE_FALLBACK
        original_fallback_terms += int(
            np.count_nonzero(original[mask, group, : int(width)])
        )
    predicted_cost = original_fallback_terms * config.direct_term_cost
    for decision in decisions:
        predicted_cost += float(
            decision["shared_cost"]
            if decision["decision"] == "KEEP_SHARED"
            else decision["direct_cost"]
        )
    pre_proxy = hierarchical_vq.hybrid_gate_proxy(
        original, plan, valid_dims=layout.valid_dims
    )
    post_proxy = hierarchical_vq.hybrid_gate_proxy(
        original, pruned, valid_dims=layout.valid_dims
    )
    kept_heads = sum(decision["decision"] == "KEEP_SHARED" for decision in decisions)
    accepted_routes = int(
        np.count_nonzero(pruned.route_kind != hierarchical_vq.ROUTE_FALLBACK)
    )
    summary = {
        "config": config_name,
        "representation": "exact_residual" if exact_residual else "approximate",
        "rows": original.shape[0],
        "groups": original.shape[1],
        "vector_dim": original.shape[2],
        "weight_count": int(layout.rows * layout.cols),
        "pre_head_count": int(
            plan.global_head_codebook.shape[0]
            + sum(book.shape[0] for book in plan.local_head_codebooks)
        ),
        "post_head_count": kept_heads,
        "pre_shared_routes": int(
            np.count_nonzero(plan.route_kind != hierarchical_vq.ROUTE_FALLBACK)
        ),
        "post_shared_routes": accepted_routes,
        "post_shared_fraction": accepted_routes / float(plan.route_kind.size),
        "direct_nonzero_terms": direct_terms,
        "pre_proxy_terms": int(pre_proxy["hybrid_proxy_terms"]),
        "post_proxy_terms": int(post_proxy["hybrid_proxy_terms"]),
        "post_term_reduction": float(post_proxy["term_reduction"]),
        "approx_weight_mismatch_count": mismatch_count,
        "approx_ternary_accuracy": 1.0 - mismatch_count / float(layout.rows * layout.cols),
        "exact_reconstruction_pass": exact_match,
        "exact_residual_coefficient_count": int(np.count_nonzero(residual)),
        "predicted_cost": predicted_cost,
        "direct_predicted_cost": direct_cost,
        "predicted_cost_delta_pct": (
            100.0 * (predicted_cost - direct_cost) / direct_cost
            if direct_cost
            else 0.0
        ),
        "cost_model_scope": "screening_only_not_ppa",
        "adaptive_decision": (
            "USE_HYBRID" if accepted_routes else "FALLBACK_ALL_DIRECT"
        ),
    }
    tagged_decisions = [
        {
            "config": config_name,
            "representation": summary["representation"],
            **decision,
        }
        for decision in decisions
    ]
    return summary, tagged_decisions


def parse_case(value: str) -> tuple[str, Path, Path]:
    parts = value.split("=", 2)
    if len(parts) != 3 or not all(parts):
        raise argparse.ArgumentTypeError(
            "case must be NAME=HYBRID_ARTIFACT=WEIGHT_ARTIFACT"
        )
    return parts[0], Path(parts[1]), Path(parts[2])


def render_report(
    summaries: Sequence[Mapping[str, object]],
    configs: Mapping[str, hierarchical_vq.HardwareCostConfig],
) -> str:
    lines = [
        "# Hardware-Aware Adaptive Pruning Report",
        "",
        "## Scope",
        "",
        "This experiment makes an all-routes-per-head adaptive decision. Rejected",
        "heads use exact direct hardwired fallback. Cost values are screening proxies;",
        "the observed configurations come from one SCC28 16x128 q_proj synthesis",
        "case and are not transferable PPA predictors.",
        "",
        "## Configurations",
        "",
    ]
    for name, config in configs.items():
        lines.append(f"- `{name}`: `{json.dumps(asdict(config), sort_keys=True)}`")
    lines.extend(
        [
            "",
            "## Results",
            "",
            "| Case | Cost model | Representation | Heads kept | Routes kept | Predicted delta | Decision |",
            "|---|---|---|---:|---:|---:|---|",
        ]
    )
    for row in summaries:
        lines.append(
            f"| {row['case']} | {row['config']} | {row['representation']} | "
            f"{row['post_head_count']}/{row['pre_head_count']} | "
            f"{row['post_shared_routes']}/{row['pre_shared_routes']} | "
            f"{float(row['predicted_cost_delta_pct']):.3f}% | "
            f"{row['adaptive_decision']} |"
        )
    lines.extend(
        [
            "",
            "## Interpretation",
            "",
            "`terms_only` is an optimistic structural upper bound. The two observed",
            "models deliberately bracket the confounded mapped overhead by assigning it",
            "either to each route or to quadratic head fanout. Agreement between them is",
            "stronger screening evidence than either attribution alone. A multi-shape,",
            "multi-projection synthesis sweep is required before coefficient fitting.",
            "",
        ]
    )
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--case", action="append", type=parse_case, required=True)
    parser.add_argument("--calibration", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()

    configs = load_observed_configs(args.calibration)
    summaries: list[dict[str, object]] = []
    decisions: list[dict[str, object]] = []
    provenance: list[dict[str, object]] = []
    for case_name, artifact_path, weight_path in args.case:
        plan, metadata = hierarchical_vq_experiment.load_hybrid_artifact(artifact_path)
        weights, _, weight_metadata = vq_experiment.load_weight_artifact(weight_path)
        blocks, layout = vq_core.blockify_rows(weights, int(metadata["vector_dim"]))
        if blocks.shape[:2] != plan.route_kind.shape:
            raise ValueError(
                f"{case_name}: plan {plan.route_kind.shape} and weights "
                f"{blocks.shape[:2]} do not match"
            )
        provenance.append(
            {
                "case": case_name,
                "artifact": str(artifact_path),
                "weight_artifact": str(weight_path),
                "weight_sha256": sha256_array(weights),
                "weight_region_sha256_16": weight_metadata.get(
                    "region_sha256_16", ""
                ),
                "route_sha256": sha256_array(plan.route_kind),
                "ternary_values": sorted(int(value) for value in np.unique(weights)),
            }
        )
        for config_name, config in configs.items():
            for exact_residual in (False, True):
                summary, head_rows = screen_plan(
                    blocks,
                    plan,
                    layout,
                    config_name,
                    config,
                    exact_residual=exact_residual,
                )
                summary["case"] = case_name
                summaries.append(summary)
                decisions.extend(
                    {"case": case_name, **row} for row in head_rows
                )

    args.output.mkdir(parents=True, exist_ok=True)
    write_csv(args.output / "adaptive_pruning_summary.csv", summaries)
    write_csv(args.output / "adaptive_head_decisions.csv", decisions)
    protocol = {
        "protocol_version": 1,
        "selection_uses_heldout": False,
        "cost_model_scope": "screening_only_not_ppa",
        "calibration": str(args.calibration),
        "configurations": {
            name: asdict(config) for name, config in configs.items()
        },
        "provenance": provenance,
    }
    (args.output / "adaptive_pruning_protocol.json").write_text(
        json.dumps(protocol, indent=2, sort_keys=True) + "\n",
        encoding="utf-8",
    )
    (args.output / "hardware_aware_pruning_report.md").write_text(
        render_report(summaries, configs), encoding="utf-8"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
