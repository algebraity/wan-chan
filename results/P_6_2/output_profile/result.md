# Necessary output profile for P_6(2)

**Status: UNKNOWN_STOPPED.** No verified rank conclusion follows from this state.

A concrete [satisfying assignment](satisfying_assignment.json) has
passed [independent checking](satisfying_witness_verification.json) against
every current original clause and all 255 support inequalities. Thus the
necessary profile is satisfiable. Its [thirteen columns](profile_columns.json)
do not supply a tensor decomposition. The search was closed after this
independent witness verification; the controller status records that stop.


This instance has thirteen arbitrary eight-bit columns. Zero and repeated
columns are permitted. For each nonzero eight-bit mask, their evaluations
must meet the checked minimum contraction rank over its eight lifts modulo
the three evaluation covectors. This is a necessary condition for every
ordinary full-polynomial formula of length at most sixteen.

- Started UTC: 2026-10-11T14:05:06.142899+00:00.
- Stopped UTC: 2026-10-11T15:11:44.209094+00:00.
- Latest recorded update UTC: 2026-10-11T15:11:27.495925+00:00.
- Search portfolio size: 4.
- Time limit: 0 seconds; zero means unlimited.
- Variables: 3471; clauses: 183584.
- Baseline: 104 primary bits, 3,315 variables and 144,040 clauses.
- Baseline CNF SHA-256: `184df732b4cac2fbdbdc08da1a30c086d4be79ff90a5fd7cddd9ae2b1296c735`.
- Verification: Inline CaDiCaL LRAT RAM checking enabled; no conclusion yet.

- Epoch 1: `0001_row_sorting.json`, 648 clauses, added 2026-10-11T14:11:13.003004+00:00; SHA-256 `bd0d9c5452aea16a8c5a5ac8c3e6bb1a4016f740fec9371b4d9a93c5cda9f960`.
- Epoch 2: `0002_parity_lines.json`, 38896 clauses, added 2026-10-11T14:52:38.780625+00:00; SHA-256 `6cb588abeec737ded550fc1ab3768dea5679bc1b0ba851ec52d4be67cdc9bd77`.

The [analytic projection](../../../proofs/P_6_2/output_profile_projection/proof.md),
[Lean projection theorem](../../../lean/P_6_2/output_profile_projection/Projection.lean),
[semantic explanation](../../../lean/P_6_2/output_profile_projection/semantics.md),
[independent formal check](../rank16/output_quotient_tail_formal_verification.json),
and [exact literal audit](../../../lean/P_6_2/output_profile_projection/emitter_audit.json)
bind the ordinary tensor problem to this instance. The [full support proof](../../../proofs/P_6_2/output_quotient_tail_support/proof.md)
and [complete support theorem](../../../lean/P_6_2/output_quotient_tail_support/Complete.lean)
establish all 255 inequalities from actual polynomial contractions.

The [row-sorting proof](../../../proofs/P_6_2/output_profile_row_sorting/proof.md),
[Lean sorting theorem](../../../lean/P_6_2/output_profile_row_sorting/Sorting.lean),
[independent check](../output_profile_row_sorting/formal_verification.json),
and [literal audit](../../../lean/P_6_2/output_profile_row_sorting/emitter_audit.json)
justify an optional permutation of whole profile columns and their states.

[Reconstruction](../../../code/P_6_2/profile_reconstruct.py) authenticates every
ordered original clause and artifact hash. [Independent replay](../../../code/P_6_2/profile_stream_verify.py)
feeds derived proofs through an anonymous RAM pipe to a separate RUP checker.
A satisfying profile gives only these necessary output weights. A checked
refutation, combined with the formal projection, excludes ordinary formulas
of length at most sixteen. Neither outcome is claimed before its required checks.
