# FLAG weight-five profile constraint admitted

At every FLAG input, the three factor weights of an actual
at-most-eighteen-term decomposition have zero or exactly two entries equal
to five. If two are five, the third is at most thirteen. The
[analytic profile](../../../proofs/sl3_F_2/flag_near5_live_profile18/README.md) and
[actual Lean theorem](../../../lean/sl3_F_2/flag_near5_live_profile18/README.md)
justify seven positive guards at each of the twenty-one inputs.
The certified global rank remains **18–19**.

The [independent parent audit](parent_admission.json) ran from
20:48:56.095249 to 20:49:16.941298 UTC on 14 October 2026 (20.845920 seconds).
It checked the unconditional full model, its exact 127-axiom set, and
every emitted CNF byte. The profile theorem and
[counter semantics](../../../lean/sl3_F_2/flag_near5_profile_capacity18/README.md)
add no native premise to the inherited model.

The tail adds 18,171 variables and 38,496 clauses, including 147 guards.
Stage twelve entered production at 20:49:47.174879 UTC. The full formula
has 1,015,312 variables and 2,875,822 clauses, SHA-256
`5414c39b51ef93886b4c44fd26d0720af9c9ecc5f8b4c9a38d4bd072dad650ce`.
See the [encoder](../../../code/sl3_F_2/flag_near5_live_profile18.py) and
[parent reproducer](../../../code/sl3_F_2/verify_flag_near5_profile_parent.py).

The [live audit](live_admission_audit.json) passed at 20:50:07 UTC.
Both authenticated formulas matched and both original solvers resumed at
stage twelve. Checker readers had fetched the authorized bytes and remained
alive without observed rejection. This records active checking, not a
completed UNSAT certificate. The searches began at 17:07:48.601450 and
17:07:49.339212 UTC and retain their four-hour limits.

Later analytic exclusions of local patterns (5,4,5), (5,6,5) and (5,7,5)
are separate results whose Lean formalizations are pending. This frozen
packet does not encode those stronger exclusions. Proof histories stay
in RAM; no global rank-nineteen or algebraic-closure bound is claimed.
