# Necessary-condition profile relaxation

The certified ordinary rank remains 18–19. This run did not produce a
refutation or a feasible profile.

The [subset proof](../../../proofs/sl3_F_2/factor_profile_relaxation18/README.md)
and [driver](../../../code/sl3_F_2/factor_profile_relaxation18.py) authenticate
the complete six-stage formula, independently reconstruct its first 66,432
tensor-equation clauses, and delete only those clauses. Every actual
18-term Boolean model still satisfies the remaining subformula.

The search began at 2026-10-14T14:17:27.345456+00:00 and stopped at 2026-10-14T14:20:27.425024+00:00,
with 552,517 variables and 1,599,562 clauses. It reached its 180-second limit
in 180.08 seconds and returned UNKNOWN_TIMEOUT. There is no SAT
model and no verified negative. Formula SHA256:
`67a3081f955fb722a9605a8eaa29bffc8e41bc03d3db145bb4796a3408249db5`. Full details are in [prefix6/status.json](prefix6/status.json).

The full source formula SHA256 is `1b78686d1e69e6eecfb7a18fd1a56b3db6e773a20ebb5fb7dc6c6b9f478c5c73`,
matching the [complete Lean emission and parent audit](../two_eights_capacity18/REPORT.md).
No new mathematical hypothesis was added. Proof streams and temporary
histories were RAM only; no proof history was retained after timeout.
