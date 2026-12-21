# Admitted regular tight-slice packet

The certified ordinary rank remains **18–19**. This eighth packet entered
production at 2026-10-14T16:41:38.717022+00:00 after its complete actual-tensor model,
exact full DIMACS bytes and independent parent audit passed. The
[analytic proof](../../../proofs/sl3_F_2/regular_tight_live18/README.md) and
[packet specification](../../../proofs/sl3_F_2/regular_tight_live_capacity18/README.md)
prove tight regular weight-6 opposite-live-9 and tight semisimple weight-4
opposite-live-13 guards through 19 terms.

The packet adds 243,744 variables and 647,292 clauses. The full formula has
831,046 variables and 2,397,994 clauses, SHA256
`ce8ffb8e49c706c2761e49207ec620e4f19afce445bb5a399f25eccba5da11a2`. Packet SHA256:
`9b8ed244cc813cdd737e6e8e53b100cbb0c07142929d60fba906d7f045a25d5b`. The
[Lean verification](../../../lean/sl3_F_2/regular_tight_live_capacity18/verification.json)
ran from 2026-10-14T15:00:37.100850+00:00 to 2026-10-14T15:00:54.786642+00:00,
elapsed 17.686 seconds. The
[independent parent audit](parent_admission.json) ran from 2026-10-14T16:39:23.559992+00:00
to 2026-10-14T16:39:46.912873+00:00, elapsed 23.353 seconds. Its instantiated
unconditional model uses exactly the same 124 inherited axioms as the
lower-18 theorem, with no new axioms from this packet. The Lean and Python
full formula bytes are identical.

The D19 positive control ran from 2026-10-14T14:40:27.526578+00:00 to
2026-10-14T14:40:28.481528+00:00 with 259,881 variables and 687,918 clauses.
It passed every clause, including all 1,260 guards, in 0.915 seconds.
Control CNF SHA256: `7fad004538c9eaf168abf0965d05937be8dfb7d8948ef794cecb12a2cfc5adac`. The
[preparation audit](../../../.work/sl3_F_2/regular_tight_live_preparation.json)
pins every input; the
[emitter](../../../code/sl3_F_2/regular_tight_live_capacity18.py),
[Lean reproducer](../../../code/sl3_F_2/verify_regular_tight_live_capacity18_lean_ram.py)
and [parent reproducer](../../../code/sl3_F_2/verify_regular_tight_live_parent.py)
provide independent checks.

The [live admission audit](live_admission_audit.json) confirms that seed5 and
seed6 accepted epoch 8 before their actual four-hour limits and terminal
UNKNOWN_TIMEOUT results. Both new seed7 and seed8 solvers and independent
checkers are alive at epoch 8. Future proved packets are appended without
restarting active solvers. No exact rank result follows from admission or
timeouts. Proof histories remain in RAM only.
