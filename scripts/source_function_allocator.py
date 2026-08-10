#!/usr/bin/env python3
"""Deterministic multiple-choice allocation for Source-Function experiments."""

from __future__ import annotations

from collections import defaultdict
from collections.abc import Callable, Mapping, Sequence
from dataclasses import dataclass


@dataclass(frozen=True)
class AllocationCandidate:
    endpoint: str
    option: str
    complete_bits: int
    uniform_bits: int
    source_cost: float
    sensitivity_cost: float
    combined_cost: float
    selection_cost: float

    def validated(self) -> "AllocationCandidate":
        if not self.endpoint or not self.option:
            raise ValueError("allocation candidate identity must be non-empty")
        if self.complete_bits <= 0 or self.uniform_bits <= 0:
            raise ValueError("allocation candidate rates must be positive")
        costs = (
            self.source_cost,
            self.sensitivity_cost,
            self.combined_cost,
            self.selection_cost,
        )
        if any(cost < 0.0 for cost in costs):
            raise ValueError("allocation candidate costs must be non-negative")
        return self


def group_candidates(
    candidates: Sequence[AllocationCandidate],
) -> dict[str, tuple[AllocationCandidate, ...]]:
    grouped: dict[str, list[AllocationCandidate]] = defaultdict(list)
    identities: set[tuple[str, str]] = set()
    for candidate in candidates:
        item = candidate.validated()
        identity = (item.endpoint, item.option)
        if identity in identities:
            raise ValueError(f"duplicate allocation candidate {identity}")
        identities.add(identity)
        grouped[item.endpoint].append(item)
    if not grouped:
        raise ValueError("candidate table must not be empty")
    return {
        endpoint: tuple(
            sorted(items, key=lambda item: (item.complete_bits, item.option))
        )
        for endpoint, items in sorted(grouped.items())
    }


def _rate(candidate: AllocationCandidate, rate_field: str) -> int:
    if rate_field == "complete_bits":
        return candidate.complete_bits
    if rate_field == "uniform_bits":
        return candidate.uniform_bits
    raise ValueError(f"unsupported rate field {rate_field!r}")


def _cost(candidate: AllocationCandidate, cost_field: str) -> float:
    if cost_field == "source_cost":
        return candidate.source_cost
    if cost_field == "sensitivity_cost":
        return candidate.sensitivity_cost
    if cost_field == "combined_cost":
        return candidate.combined_cost
    if cost_field == "selection_cost":
        return candidate.selection_cost
    raise ValueError(f"unsupported cost field {cost_field!r}")


def allocate_greedy(
    candidates: Sequence[AllocationCandidate],
    *,
    budget_bits: int,
    cost_field: str,
    rate_field: str = "complete_bits",
) -> dict[str, AllocationCandidate]:
    """Allocate candidates by deterministic best marginal cost reduction."""

    if budget_bits <= 0:
        raise ValueError("allocation budget must be positive")
    grouped = group_candidates(candidates)
    selected = {
        endpoint: min(
            items,
            key=lambda item: (
                _rate(item, rate_field),
                _cost(item, cost_field),
                item.option,
            ),
        )
        for endpoint, items in grouped.items()
    }
    total_bits = sum(_rate(item, rate_field) for item in selected.values())
    if total_bits > budget_bits:
        raise ValueError(
            f"minimum-rate allocation needs {total_bits} bits, budget is {budget_bits}"
        )

    while True:
        upgrades: list[
            tuple[float, float, int, str, str, AllocationCandidate]
        ] = []
        for endpoint, items in grouped.items():
            current = selected[endpoint]
            current_rate = _rate(current, rate_field)
            current_cost = _cost(current, cost_field)
            for candidate in items:
                candidate_rate = _rate(candidate, rate_field)
                delta_bits = candidate_rate - current_rate
                reduction = current_cost - _cost(candidate, cost_field)
                if (
                    delta_bits <= 0
                    or reduction <= 0.0
                    or total_bits + delta_bits > budget_bits
                ):
                    continue
                upgrades.append(
                    (
                        reduction / delta_bits,
                        reduction,
                        -delta_bits,
                        endpoint,
                        candidate.option,
                        candidate,
                    )
                )
        if not upgrades:
            break
        _, _, _, endpoint, _, winner = max(upgrades)
        total_bits += _rate(winner, rate_field) - _rate(
            selected[endpoint], rate_field
        )
        selected[endpoint] = winner
    return dict(sorted(selected.items()))


def allocate_common_option(
    candidates: Sequence[AllocationCandidate],
    *,
    budget_bits: int,
    rate_field: str,
    option_cost: Mapping[str, float],
    option_filter: Callable[[str], bool] | None = None,
) -> dict[str, AllocationCandidate]:
    """Choose one option shared by every endpoint using training-only costs."""

    if budget_bits <= 0:
        raise ValueError("allocation budget must be positive")
    grouped = group_candidates(candidates)
    common = set.intersection(
        *(set(item.option for item in items) for items in grouped.values())
    )
    if option_filter is not None:
        common = {option for option in common if option_filter(option)}
    if not common:
        raise ValueError("no common allocation option exists")
    lookup = {
        endpoint: {item.option: item for item in items}
        for endpoint, items in grouped.items()
    }
    feasible: list[tuple[float, int, str]] = []
    for option in sorted(common):
        if option not in option_cost:
            raise ValueError(f"training cost is missing common option {option}")
        bits = sum(
            _rate(lookup[endpoint][option], rate_field) for endpoint in lookup
        )
        if bits <= budget_bits:
            feasible.append((float(option_cost[option]), -bits, option))
    if not feasible:
        minimum = min(
            sum(_rate(lookup[endpoint][option], rate_field) for endpoint in lookup)
            for option in common
        )
        raise ValueError(
            f"no common option fits {budget_bits} bits; minimum is {minimum}"
        )
    _, _, selected_option = min(feasible)
    return {
        endpoint: lookup[endpoint][selected_option] for endpoint in sorted(lookup)
    }


def aggregate_rate(
    allocation: Mapping[str, AllocationCandidate], *, rate_field: str
) -> int:
    if not allocation:
        raise ValueError("allocation must not be empty")
    return sum(_rate(candidate, rate_field) for candidate in allocation.values())


def aggregate_cost(
    allocation: Mapping[str, AllocationCandidate], *, cost_field: str
) -> float:
    if not allocation:
        raise ValueError("allocation must not be empty")
    return sum(_cost(candidate, cost_field) for candidate in allocation.values())
