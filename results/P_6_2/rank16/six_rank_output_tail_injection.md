# Six active output parities in the normalized tail

**Status: verified and applied.** This is a necessary support constraint,
with no terminal rank conclusion. The rank-sixteen search began at
2026-10-11T13:19:53.153060Z. The packet was published at
2026-10-11T13:51:30.268250Z and inserted at
2026-10-11T13:51:30.828746Z. Its [application record](six_rank_output_tail_injection.json)
confirms application to the existing processes. It added 26 variables and
1,391 clauses: 14,526 variables and 124,846 clauses became 14,552 variables
and 126,237 clauses. [status.json](status.json) records the continuing
verification state and any eventual stop time.

The [analytic proof](../../../proofs/P_6_2/six_rank_output_tail_support/proof.md)
contracts the full tensor with the actual output functional
`h(w) = w3 + w5 + w7`. A correction by the three evaluation functionals
kills the prefix outputs and leaves all tail values unchanged. Its eight
possible actual contraction matrices have literal six-by-six inverses in
the [certificate](../../../proofs/P_6_2/six_rank_output_tail_support/certificate.json).
Every contraction therefore has rank six; it factors through the unchanged
tail positions at which `h(w)` is one. At least six of those positions must
be active. This holds for arbitrary independent input factors and requires
no rank-minimality or nonzero-output premise.

[Functional.lean](../../../lean/P_6_2/six_rank_output_tail_support/Functional.lean)
checks all eight actual matrices, and [Support.lean](../../../lean/P_6_2/six_rank_output_tail_support/Support.lean)
proves the corrected contraction and tail support. The [packet proof](../../../lean/P_6_2/six_rank_output_tail_support/Packet.lean)
supplies two fresh XOR states per tail row and derives every positive
eight-position subset clause on the identical old assignment.
[Complete.lean](../../../lean/P_6_2/six_rank_output_tail_support/Complete.lean)
retains every prior packet and covers all ordinary full-polynomial formulas
of length at most sixteen.

The [semantic explanation](../../../lean/P_6_2/six_rank_output_tail_support/semantics.md),
[formal audit](../../../lean/P_6_2/six_rank_output_tail_support/verification.json),
[independent compilation](six_rank_output_tail_formal_verification.json),
and [literal audit](../../../lean/P_6_2/six_rank_output_tail_support/emitter_audit.json)
passed. The literal audit checks all ordered clauses and IDs, 53,248 actual
eleven-coordinate output parities and all 8,192 cardinality assignments.
All new Lean theorems report only standard logical axioms.

[Epoch-five reconstruction](epoch5_reconstruction.json) authenticates the
complete ordered originals and formal bindings. The packet SHA-256 is
`111796d07238024d257ce72d7f88b8ca691348f3df6a6e1b9473a7b249068973`.
The [generator](../../../code/P_6_2/six_rank_output_tail_support.py) and
[literal audit](../../../code/P_6_2/audit_six_rank_output_tail_support.py)
reproduce the interface. Operational identities remain private in `.work`;
derived CaDiCaL proof bytes remain in RAM.
