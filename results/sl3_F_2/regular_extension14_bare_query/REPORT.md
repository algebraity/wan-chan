# Minimal-premise actual extension tests

Four representative cases were refuted with independently verified RAM-LRAT
certificates. Two reached their180-second limits. The certified ordinary
tensor-rank interval remains **18–19**. There is no complete bare-query
exclusion of this extension type from these results.

The batch started at **2026-10-13 22:27:12.186275 UTC** and completed at
**22:30:12.499558 UTC**. Exact inputs, per-case start/stop times, proof hashes
and process exits are in [the records](cases/status.json).

| Representative | Variables | Clauses | Status | Seconds |
| ---: | ---: | ---: | --- | ---: |
| 0 | 2,205 | 7,430 | checked UNSAT | 2.621 |
| 1 | 2,226 | 7,518 | checked UNSAT | 2.711 |
| 2 | 2,293 | 7,784 | checked UNSAT | 19.545 |
| 3 | 2,708 | 9,373 | checked UNSAT | 42.106 |
| 4 | 2,411 | 8,119 | UNKNOWN_TIMEOUT | 180.036 |
| 5 | 2,740 | 9,360 | UNKNOWN_TIMEOUT | 180.049 |

Every accepted negative has solver exit20, checker exit0 and a completed
refutation. The four histories total **401,250,148 bytes** and remain in
anonymous memory files held by PID1553980. Timeout streams are incomplete and
are not accepted as negative certificates. No histories were written to disk;
the release marker has not been created.

This [minimal-premise reduction](../../../proofs/sl3_F_2/regular_extension14_bare_query/README.md)
keeps only the fixed first-input histogram, exact tight-radical factor domains
and192 coefficients of the actual tensor. Its necessary cover uses first-mode
R live13 and point8, plus the rank-six images of tight affine slices. The
query has no opposite-mode floors, orientation guards, near selectors or
lexicographic ordering. The five outside slots remain unused free variables.
The [independent review](../../../proofs/sl3_F_2/regular_extension14_bare_query/INDEPENDENT_REVIEW.md)
checks every gate and tensor equation and confirms those constraints are absent.

The [actual six-orbit cover](../../../proofs/sl3_F_2/regular_extension14_fixed_symmetry/README.md)
also applies here. The four negative representatives cover the twelve
three-tight histograms mathematically; the six two-tight histograms remain
unknown in this smaller query. Universal coverage and exact CNF semantics
still need Lean composition before any actual-decomposition theorem uses
these negatives.

The genuine D19 control started at **22:27:03.657731 UTC** and stopped at
**22:27:03.717042 UTC**, elapsed **0.059 seconds**. It used **3,378 variables
and11,840 clauses**, including280 fixed raw parameters. Every clause and all
192 actual coefficients passed. Independent review also checked the actual
automorphism and512 full trace coefficients. See [control.json](control.json).

The frozen [emitter](../../../code/sl3_F_2/regular_extension14_bare_query.py)
has SHA256 `9abec10817d144e99a452ff450ac15e07ab228f99b3cbe89990250cba4f3b048`.
The [RAM driver](../../../code/sl3_F_2/hold_regular_extension14_bare_ram.py)
reproduces selected cases against all pinned hashes. The separate
[stronger six-case batch](../regular_extension14_fixed_query/REPORT.md)
refuted every representative with additional necessary conditions. Its
certificates and frozen inputs remain preserved separately.

At the Oct14 resumption audit, PID1553980 and its proof handles were absent.
The historical checked negatives above remain recorded; these four histories
are no longer retained for Lean replay. The independently checked compact
[three-tight](../../../proofs/sl3_F_2/orbit14_three_tight_rank_obstruction/README.md)
and [two-tight](../../../proofs/sl3_F_2/orbit14_two_tight_rank_obstruction/README.md)
matrix arguments now provide a separate explanation of all six cases without
using these histories. The six stronger-query certificates remain accessible.
