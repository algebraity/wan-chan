# Centralizer-based 13+5 constructive ansatz

The fixed 13-term centralizer decomposition could not be extended by the
specified five terms. The actual target CNF was refuted in 0.103 seconds,
with independently verified LRAT streamed through RAM. This eliminates only
the specified constructive ansatz; the certified rank interval remains 17–19.

The [actual run](actual/status.json) started at
2026-10-13 20:02:43.300424 UTC and stopped at 20:02:43.409893 UTC. It had
142 raw factor bits, 2,983 variables and 10,115 clauses. Solver exit 20,
checker exit 0 and `VERIFIED` establish the conditional refutation. Formula,
source, solver and checker hashes are recorded in the linked audit. No proof
history persists on disk.

The [positive control](control/status.json) uses a deterministic target
generated from the same ansatz, fixing all 142 raw bits. It passed every
clause and all 512 target coefficients in 0.052 seconds, from
20:02:33.854536 to 20:02:33.913734 UTC, with 2,983 variables and 10,257 clauses.
It is a circuit control, not a decomposition of the actual bracket.

The [specification](../../../proofs/sl3_F_2/centralizer_glue18/README.md)
describes the exact fixed restrictions. The
[encoder](../../../code/sl3_F_2/centralizer_glue18.py) checks all 196 concise
centralizer coefficients and all 256 lifted restriction coefficients before
building the remaining equations. The
[driver](../../../code/sl3_F_2/run_centralizer_glue18.py) verifies every SAT
clause and coefficient, and converts a positive actual-target solution back
to the bracket output convention. This encoding has no separate Lean
completeness theorem and is used solely as a constructive search.

All [256 coefficient-preserving centralizer variants](../../../proofs/sl3_F_2/centralizer_glue18/variants.json)
also failed the specified five-term extension, with independently checked
RAM-LRAT proofs and no timeouts. The [batch audit](variants/verification.json)
ran from 2026-10-13 20:08:23.290348 through 20:08:46.286400 UTC. Each solve
took 0.079–0.223 seconds; formulas ranged from 2,879 to 3,219 variables and
9,699 to 11,059 clauses. Every solver exited 20 and every checker exited 0
with `VERIFIED`. The [variant builder](../../../code/sl3_F_2/centralizer_variants18.py)
checks all concise and lifted restriction coefficients, and the
[batch driver](../../../code/sl3_F_2/run_centralizer_variants18.py) checks any
positive model against every clause and all 512 actual bracket coefficients.
These finite ansatz exclusions do not change the unrestricted rank interval.
