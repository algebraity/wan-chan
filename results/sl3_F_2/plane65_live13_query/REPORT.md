# Restricted plane65 thirteen-live cases

The certified tensor-rank interval remains18–19. These queries test necessary
local restrictions of a hypothetical18-term decomposition with exactly13
first-family terms live on a plane65 centralizer. The
[coverage argument](../../../proofs/sl3_F_2/plane65_live13_query/README.md)
and its preceding live13/weight8 premises still await Lean composition.
No new packet or global lower bound is admitted.

The [encoder](../../../code/sl3_F_2/plane65_live13_query.py) has288 free bits for
the two opposite factor families. It imposes all128 actual coefficients of
the two contraction matrices, both opposite plane-live floors13, and their
three point-weight floors8. It sorts terms within equal first-restriction
blocks. Exactly six multiplicity profiles cover a first-family live13 count:
the permutations of3,5,5 and4,4,5. One-plane transport to all eight planes
also needs formal coverage.

The [actual D19 control](control/status.json) passed all13,352 clauses and128
restricted coefficients in0.052 seconds, from2026-10-13 21:17:36.031042 to
21:17:36.089925 UTC. It used4,337 variables and304 fixed raw bits.

| Case | Profile | Started UTC, 2026-10-13 | Variables | Clauses | Checkpoint state |
|---|---|---|---:|---:|---|
| [0](case_0/status.json) | 3,5,5 | 21:17:42.785222 | 4,062 | 12,232 | UNKNOWN_TIMEOUT |
| [1](case_1/status.json) | 4,4,5 | 21:17:42.269637 | 4,062 | 12,232 | UNKNOWN_TIMEOUT |
| [2](case_2/status.json) | 4,5,4 | 21:17:42.053296 | 3,998 | 11,976 | UNKNOWN_TIMEOUT |
| [3](case_3/status.json) | 5,3,5 | 21:17:41.015878 | 4,062 | 12,232 | UNKNOWN_TIMEOUT |
| [4](case_4/status.json) | 5,4,4 | 21:17:42.067496 | 3,998 | 11,976 | UNKNOWN_TIMEOUT |
| [5](case_5/status.json) | 5,5,3 | 21:17:42.412507 | 3,934 | 11,720 | UNKNOWN_TIMEOUT |

Each case has its own300-second limit and streams its LRAT proof through an
independent checker in RAM. The
[driver](../../../code/sl3_F_2/run_plane65_live13_query.py) records exact formula,
source and tool hashes, start/stop times and process identities. Every positive
model must pass all clauses and the independent128-coefficient and support
checks. Such a model remains a local relaxation, not a bracket decomposition.
Every negative result requires completed LRAT verification and its matching
universal Lean coverage before use as a rank premise.

All six cases reached their original300-second limits between21:22:41.049514
and21:22:42.807175 UTC. Their solver and checker processes are absent. All six
proof streams ended incomplete, so these runs establish neither feasibility
nor a local exclusion. The actual19 control remains the only positive result.
Further work is on analytic kernel and color restrictions before another run.

An explicit local model was subsequently constructed and independently passed
the complete basic query with288 fixed raw bits:4,062 variables and12,520
clauses, elapsed0.052 seconds from21:30:56.185043 to21:30:56.244089 UTC. The
[candidate](constructed_relaxation/candidate.json) and
[verification](constructed_relaxation/verification.json) satisfy all128 actual
restricted coefficients and support bounds. They are not a full bracket
decomposition. Thus these basic local conditions cannot force a live14 floor.
