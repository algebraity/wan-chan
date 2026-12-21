# FLAG near-five upper bound twelve admitted

When two factor weights at a FLAG input equal five, the remaining weight
is at most twelve in any actual at-most-eighteen-term decomposition.
The [analytic pencil-count proof](../../../proofs/sl3_F_2/flag_minimal_live13_high_count18/README.md)
and [actual Lean theorem](../../../lean/sl3_F_2/flag_minimal_live13_high_count18/README.md)
strengthen the previously admitted upper bound thirteen.
The global certified rank remains **18–19**.

The [independent full-model audit](parent_admission.json) ran from
21:15:14.709597 to 21:15:35.925248 UTC on 14 October 2026 (21.215519 seconds).
The complete actual model and every emitted DIMACS byte passed.
The [Lean encoding](../../../lean/sl3_F_2/flag_near5_upper12_capacity18/README.md)
retains exactly 127 qualified axioms: lower eighteen's 124 plus the three
previously recorded classification evaluation premises. This bridge adds
no native premise. The mathematical point bound uses only the existing
pencil certificates; it does not depend on the later low-weight exclusions.

The tail adds 18,108 variables and 38,223 clauses, including 63 positive
guards. Admission occurred at 21:16:21.721815 UTC. The full formula has
1,033,420 variables and 2,914,045 clauses, SHA-256
`72a3aa3b0014ce9c0870094f2e5c2767e740af80091d67974acf911241a682d5`.
See the [encoder](../../../code/sl3_F_2/flag_near5_upper12_capacity18.py),
[preparation controls](preparation.json) and
[parent reproducer](../../../code/sl3_F_2/verify_flag_near5_upper12_parent.py).
The fixed arrays in the controls are circuit controls, not bracket witnesses.

The [live admission audit](live_admission_audit.json) passed at 21:17:04 UTC.
Both retained searches resumed at stage thirteen with their original
process identities. Both authenticated formula bodies matched the full
hash. Checker readers had fetched all authorized bytes and were alive
without an observed rejection. Anonymous compressed RAM capture was
active. These observations are not a completed UNSAT certificate.
