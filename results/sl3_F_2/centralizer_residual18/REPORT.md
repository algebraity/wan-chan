# Full arbitrary centralizer completion query

This query tests exactly13 terms live on a flag centralizer in an18-term
decomposition. It leaves the centralizer algorithm free and enforces the
entire five-term completion through its forced symmetric residual. The
current certified interval remains18–19. A negative query needs its universal
coverage and exact encoder formalized before it can strengthen any rank bound.

The [positive control](control/status.json) fixes348 free bits in a synthetic
18-term target preserving the actual centralizer restriction and actual flag
contraction. It passed every clause and all512 target coefficients in0.204
seconds, from2026-10-13 20:38:41.384539 to20:38:41.599003 UTC. The control
formula had35,834 variables and107,279 clauses. It is not an18-term
decomposition of the actual bracket.

The [actual query](actual/status.json) began at20:38:57.043090 UTC with
35,834 variables and106,931 clauses and a1,800-second limit. The solver and
independent LRAT checker streamed proofs through RAM. It reached its limit
at21:08:57.103955 UTC as UNKNOWN_TIMEOUT, elapsed1,800.051 seconds. The checker
correctly reports an incomplete proof, and the solver and checker processes
are absent. This provides no negative theorem. Its audit records exact formula/source/tool hashes,
counts, process IDs and timestamps.

An [ordered query](ordered/status.json) began at21:06:01.009165 UTC with
35,854 variables and107,019 clauses and its own1,800-second limit. It orders
the five added first-factor columns, using only their simultaneous term
permutation symmetry. Its [synthetic control](ordered_control/status.json)
passed all107,367 clauses and512 target coefficients in0.204 seconds, from
21:04:05.751858 to21:04:05.966193 UTC. The ordered query reached its own limit
at21:36:01.069424 UTC as UNKNOWN_TIMEOUT, elapsed1,800.050 seconds. It gives no
exclusion; its universal reduction and encoder semantics still await Lean.

The [full argument and specification](../../../proofs/sl3_F_2/centralizer_residual18/README.md)
derive the common difference between the opposite factors, the even-weight
five-term rowspace, and its residual-rank profile. The
[independent semantic review](../../../proofs/sl3_F_2/centralizer_residual18/INDEPENDENT_REVIEW.md)
checks actual matrix coefficients, both contractions and synthetic controls.
The [encoder](../../../code/sl3_F_2/centralizer13_completion.py) adds32 sum and
contraction equations and84 upper-off-diagonal residual equations to the
compatibleC13 query. The
[driver](../../../code/sl3_F_2/run_centralizer13_completion.py) checks every SAT
clause and all512 trace coefficients, then verifies any actual-target
solution on all512 bracket coefficients before retaining a decomposition.

The main research priority is now an analytic exclusion of rank18, as
requested by the user. This query could supply a stronger flag-centralizer
capacity premise after a verified refutation and complete Lean coverage proof.
