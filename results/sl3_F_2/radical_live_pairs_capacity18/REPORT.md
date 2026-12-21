# Admitted cross-family radical-live pair constraints

The certified ordinary rank remains **18–19**. This ninth necessary-condition
packet entered production at 2026-10-14T17:48:24.190988+00:00. The
[reviewed analytic proof](../../../proofs/sl3_F_2/radical_live_pairs19/README.md)
shows that two factor families cannot simultaneously attain the radical
restriction minimum when r < rho + 2d. For every one of 190 distinct actual
radicals, at least two of the three families must have a strictly larger
live count. This proof allows zero and repeated factors and requires no
tight occurrence or global minimum-six hypothesis.

The [actual Lean theorem](../../../lean/sl3_F_2/radical_live_pairs19/Main.lean)
covers all 570 pair disjunctions through 19 terms. Its exact 76 inherited
axioms are a subset of the existing 124 full-model baseline, as confirmed
by [the source/trust audit](actual_math_audit.json). The
[full CNF semantic review](../../../lean/sl3_F_2/radical_live_pairs_capacity18/README.md)
explains the mode-major fresh circuit encoding. The new packet adds
135,243 variables and 362,208 clauses, including 570 positive pair guards.
The complete formula has 966,289 variables and 2,760,202 clauses, SHA256
`272c207d5690d63b40e5720420cdb4c3377f7e7a414e1c71ed612763b3d60fbf`. Packet SHA256:
`09bff844f930393136263923d2c9c73cb40fc4ee5b10fb79032cc790496f8f12`.

Full [Lean verification](../../../lean/sl3_F_2/radical_live_pairs_capacity18/verification.json)
ran from 2026-10-14T17:43:40.745525+00:00 to 2026-10-14T17:44:00.905612+00:00,
elapsed 20.16 seconds. Root's
[independent parent audit](parent_admission.json) ran from 2026-10-14T17:45:05.357714+00:00
to 2026-10-14T17:45:25.996982+00:00, elapsed 20.639 seconds. It instantiated the
unconditional actual-tensor model, checked frozen sources and the exact
packet builder, and compared every full DIMACS byte. Its exact axiom set
matches the lower18 theorem's 124 inherited axioms, with no new axioms.

The genuine D19 control ran from 2026-10-14T16:58:01.662306+00:00 to
2026-10-14T16:58:02.243774+00:00 with 144,753 variables and 385,836 clauses.
Every clause, including all pair guards, passed full SAT-model verification
in 0.558 seconds. The
[preparation metadata](../../../.work/sl3_F_2/radical_live_pairs_preparation.json)
records its formula hash and solver details. Positive controls establish
encoding compatibility; the support theorem establishes necessity.

At 2026-10-14T17:51:54.754569+00:00, [both live solvers and independent checkers](live_admission_audit.json)
accepted epoch 9 with their original process identities and learned clauses.
Their full formula counts and hash match the parent audit. Neither search
has produced a verified witness or unrestricted refutation. See the
[search report](../tensor_cnf_tau/REPORT.md). Proof histories remain in RAM only.

The [emitter](../../../code/sl3_F_2/radical_live_pairs_capacity18.py),
[full Lean reproducer](../../../code/sl3_F_2/verify_radical_live_pairs_capacity18_lean_ram.py),
[independent parent reproducer](../../../code/sl3_F_2/verify_radical_live_pairs_parent.py)
and [gated admission step](../../../code/sl3_F_2/admit_radical_live_pairs18.py)
are reproducible. The support argument is field independent; this binary
application has not supplied an algebraic-closure lower bound.
