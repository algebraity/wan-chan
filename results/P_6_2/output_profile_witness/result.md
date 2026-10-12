# A satisfying necessary output profile

**The necessary output profile is satisfiable.** This is not a
sixteen-term tensor decomposition or a tensor-rank determination.

The thirteen sorted eight-bit rows are
`[2,35,53,73,107,112,131,168,184,187,205,223,247]`.
The [explicit columns](../output_profile/profile_columns.json) and
[complete satisfying assignment](../output_profile/satisfying_assignment.json)
passed [independent checking](../output_profile/satisfying_witness_verification.json)
against all 183,584 original clauses and all 255 contraction support bounds.
The sorted/parity instance has 3,471 variables. Its exact CNF SHA-256 is
`9ce3bccddf336ed70641a9b2d943ae855bf782bd35353669c6d5b9e5e5cb3be4`.

The [analytic witness](../../../proofs/P_6_2/output_profile_witness/proof.md),
[native verifier](../../../code/P_6_2/verify_profile_witness.py),
[typed Lean witness](../../../lean/P_6_2/output_profile_witness/Witness.lean),
[semantic explanation](../../../lean/P_6_2/output_profile_witness/semantics.md),
[complete formal audit](../../../lean/P_6_2/output_profile_witness/verification.json),
[fresh independent compilation](formal_verification.json), and
[independent formal/native binding](agent4_binding.md)
connect the displayed masks to actual F2 dot products and the unchanged
lower-bound table. The Lean result checks every nonzero eight-bit mask
and has only standard logical dependencies. The native assignment separately
checks every original gate, sorting and parity-line clause.
An [additive current reproduction](reproduction_after_generator_extension.md)
resolves the historical shared-reconstruction source commitment after a
new tensor generator was added, with the exact profile CNF and assignment
unchanged. All original witness and binding records are retained.

The four-process profile search began at 2026-10-11T14:05:06.142899Z and
was closed at 2026-10-11T15:11:44.209094Z after the independent witness
verification. Its [controller record](../output_profile/status.json)
records `UNKNOWN_STOPPED`; the mathematical SAT conclusion comes from the
explicit checked assignment, independently of a CDCL terminal result.
The unrestricted twenty-process tensor search continues.

This witness establishes that the necessary output-weight conditions alone
cannot refute ordinary length sixteen. A profile gives output data without
the required input covectors or tensor coefficient equations. The separate
tensor search and every existing ordinary-rank verification requirement
remain necessary.
