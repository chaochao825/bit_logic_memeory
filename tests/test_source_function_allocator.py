from __future__ import annotations

import pytest

from scripts.source_function_allocator import (
    AllocationCandidate,
    aggregate_rate,
    allocate_common_option,
    allocate_greedy,
    group_candidates,
)


def candidate(
    endpoint: str,
    option: str,
    bits: int,
    source: float,
    sensitivity: float | None = None,
    combined: float | None = None,
) -> AllocationCandidate:
    return AllocationCandidate(
        endpoint=endpoint,
        option=option,
        complete_bits=bits,
        uniform_bits=bits + 5,
        source_cost=source,
        sensitivity_cost=source if sensitivity is None else sensitivity,
        combined_cost=source if combined is None else combined,
        selection_cost=source,
    )


def test_group_candidates_rejects_duplicate_identity() -> None:
    item = candidate("a", "low", 10, 2.0)
    with pytest.raises(ValueError, match="duplicate"):
        group_candidates([item, item])


def test_greedy_allocation_uses_best_marginal_upgrade() -> None:
    rows = [
        candidate("a", "low", 10, 10.0),
        candidate("a", "high", 20, 0.0),
        candidate("b", "low", 10, 10.0),
        candidate("b", "high", 15, 6.0),
    ]
    allocation = allocate_greedy(
        rows, budget_bits=30, cost_field="source_cost"
    )
    assert allocation["a"].option == "high"
    assert allocation["b"].option == "low"
    assert aggregate_rate(allocation, rate_field="complete_bits") == 30


def test_greedy_allocation_rejects_infeasible_minimum() -> None:
    rows = [candidate("a", "low", 10, 1.0), candidate("b", "low", 10, 1.0)]
    with pytest.raises(ValueError, match="minimum-rate"):
        allocate_greedy(rows, budget_bits=19, cost_field="source_cost")


def test_common_option_uses_training_cost_and_test_budget() -> None:
    rows = [
        candidate("a", "k4", 10, 4.0),
        candidate("a", "k8", 15, 2.0),
        candidate("b", "k4", 12, 4.0),
        candidate("b", "k8", 16, 2.0),
    ]
    allocation = allocate_common_option(
        rows,
        budget_bits=31,
        rate_field="complete_bits",
        option_cost={"k4": 5.0, "k8": 1.0},
    )
    assert {item.option for item in allocation.values()} == {"k8"}


def test_common_option_filter_is_fail_closed() -> None:
    rows = [candidate("a", "k4", 10, 1.0), candidate("b", "k4", 10, 1.0)]
    with pytest.raises(ValueError, match="no common"):
        allocate_common_option(
            rows,
            budget_bits=20,
            rate_field="complete_bits",
            option_cost={"k4": 1.0},
            option_filter=lambda option: option == "exact",
        )
