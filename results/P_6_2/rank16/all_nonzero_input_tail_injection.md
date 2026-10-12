# All nonzero input supports in the thirteen-term tail

**Status: verified and applied.** This necessary constraint gives no terminal
rank decision. The rank-sixteen search began at
2026-10-11T13:19:53.153060Z; [status.json](status.json) provides its current
timing, counts and verification state. Private operational logs stay in `.work`.

The packet was published at 2026-10-11T13:41:39.116749Z.
Its [application record](all_nonzero_input_tail_injection.json) gives the
actual insertion time and confirms application to the existing processes.
It added 1,482 variables and 73,242 clauses, taking 13,044 variables and
51,604 clauses to 14,526 variables and 124,846 clauses.

The [analytic proof](../../../proofs/P_6_2/all_nonzero_input_tail_support/proof.md)
uses multiplication-by-nonzero injectivity to require six active input
factors at every nonzero input. The normalized prefix contributes
`a0 + a5 + parity(a)` active positions; subtracting it gives tail minima
between three and six. Both input families are independently covered.

[Masks.lean](../../../lean/P_6_2/all_nonzero_input_tail_support/Masks.lean)
binds all 63 integer masks, every least-set-bit predecessor, singleton
coordinate and actual prefix activity. [DAG.lean](../../../lean/P_6_2/all_nonzero_input_tail_support/DAG.lean)
proves every evaluation flag by predecessor induction and constructs it
from the unchanged old assignment. There are 57 fresh flags per tail row
and input family. The [packet proof](../../../lean/P_6_2/all_nonzero_input_tail_support/Packet.lean)
derives all positive subset clauses, while [Complete.lean](../../../lean/P_6_2/all_nonzero_input_tail_support/Complete.lean)
retains the entire baseline and every previous packet and covers arbitrary
ordinary polynomial formulas of length at most sixteen.

The [semantic explanation](../../../lean/P_6_2/all_nonzero_input_tail_support/semantics.md),
[formal audit](../../../lean/P_6_2/all_nonzero_input_tail_support/verification.json),
[independent compilation](all_nonzero_input_tail_formal_verification.json),
and [literal audit](../../../lean/P_6_2/all_nonzero_input_tail_support/emitter_audit.json)
passed. The numerical audit binds all four literal Lean indexing arrays,
checks 209,664 actual row/mask evaluations and 32,768 subset-cardinality
assignments, and compares every ordered emitted literal and fresh ID.
All new Lean theorems report only standard logical axioms.

[Epoch-four reconstruction](epoch4_reconstruction.json) authenticates the
complete ordered originals and every formal binding. The packet SHA-256 is
`3aa85716b4705fb7160cb41ef5885122f9a25e776addcd0e47f7ef6f79a74060`.
The [emitter](../../../code/P_6_2/nonzero_input_tail_support.py),
[literal audit](../../../code/P_6_2/audit_nonzero_input_tail_support.py), and
[reconstruction script](../../../code/P_6_2/reconstruct.py) reproduce this
interface. No rank-minimality, symmetry or outside lower bound is a premise.
