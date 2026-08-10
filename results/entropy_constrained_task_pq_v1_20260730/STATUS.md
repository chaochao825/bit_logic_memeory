# Entropy-Constrained Task-PQ V1 Status

**FAILED INDEPENDENT REVIEW / SUPERSEDED**

The V1 executable streams, complete byte accounting, round trips, split
discipline, and reported measured rates passed independent replay. The release
nevertheless failed because the documented exact-centroid/local-optimum claim
did not match the two-pass coordinate updater, and 8 of 13 unique selected fits
had at least one unconverged component.

The authoritative V2 release exhaustively evaluates all `3^4 = 81` ternary
centroids for the published four-trit subproblem, records convergence, rejects
nonconverged fits, and passes independent rereview. Use
[`entropy_constrained_task_pq_v2_20260730`](../entropy_constrained_task_pq_v2_20260730/)
for scientific claims. V1 remains only as failure provenance; see the
[initial review](../../reviews/entropy_task_pq_review.md) and
[V2 rereview](../../reviews/entropy_task_pq_rereview.md).
