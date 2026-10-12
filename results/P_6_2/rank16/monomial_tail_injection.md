# Monomial input support added without changing the old assignment

**Status: applied; all twenty original workers retained.** This record
establishes a necessary constraint and its application, with no terminal
rank conclusion. The search started at 2026-10-11T13:19:53.153060Z and remains
live; [status.json](status.json) records any eventual stop time.

The approved packet was published at 2026-10-11T13:36:49.723447Z and added
at 2026-10-11T13:36:56.400293Z. Its [machine record](monomial_tail_injection.json)
contains process preservation and all twenty epoch-three acknowledgments.
It added 6,864 clauses and no variables: 13,044 variables and 44,740 clauses
became 13,044 variables and 51,604 clauses.

The [complete analytic proof](../../../proofs/P_6_2/monomial_input_tail_support/proof.md)
and [genuine point-support argument](../../../proofs/P_6_2/nonzero_input_contraction_weights/proof.md)
show that multiplication by every nonzero full input polynomial is injective
and therefore has matrix rank six. Every ordinary formula has at least six
active first factors at that input; a coefficient-preserving swap proves the
same for independently arbitrary second factors. Subtracting the three
fixed prefix contributions gives tail minima 4, 5, 5, 5, 5, 4 at the six
monomial inputs.

[Support.lean](../../../lean/P_6_2/nonzero_input_contraction_weights/Support.lean)
proves the actual factorization and point rank, and
[Tail.lean](../../../lean/P_6_2/nonzero_input_contraction_weights/Tail.lean)
proves the exact prefix subtraction. The [packet theorem](../../../lean/P_6_2/monomial_input_tail_support/Packet.lean)
then derives every emitted positive subset clause on the identical old
primary and auxiliary assignment. [Complete.lean](../../../lean/P_6_2/monomial_input_tail_support/Complete.lean)
retains the prior baseline, shape and sorting packets and covers every
ordinary polynomial formula of length at most sixteen.

The [semantic explanation](../../../lean/P_6_2/monomial_input_tail_support/semantics.md),
[Agent3 verification](../../../lean/P_6_2/monomial_input_tail_support/verification.json),
[independent Agent1 compilation](monomial_tail_formal_verification.json),
and [literal audit](../../../lean/P_6_2/monomial_input_tail_support/emitter_audit.json)
identify the checked mathematical and numerical interfaces. The audit covers
all 62,920 positive literal occurrences and 16,384 cardinality assignments.
No external rank or saved large-subspace certificate is a premise.

[Epoch-three reconstruction](epoch3_reconstruction.json) regenerates every
ordered original clause and authenticates all approved artifacts. The
packet SHA-256 is
`8b97befff027da8ea86461112da08d4ab17ef61d2af8d68e6a8063fcf37eaa58`.
The [generator](../../../code/P_6_2/monomial_input_tail_support.py) and
[independent audit](../../../code/P_6_2/audit_monomial_input_tail_support.py)
provide reproduction. No worker was restarted and no derived proof was
stored outside RAM.
