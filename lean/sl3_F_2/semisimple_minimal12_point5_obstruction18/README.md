# Actual SEM12 point-five exclusion

`Main.lean` proves that an ordinary full decomposition of the actual
`sl3(F2)` trace tensor of length at most eighteen cannot have both own
radical-live count twelve and own point weight five at any SEM direction.
The theorem covers all 28 physical SEM directions and all three factor
families, with original zero and repeated factors retained.

The proof constructs an unknown two-plane from the common kernel of the
full original outside factors, proves that exactly seven original terms
can survive there, and uses the complete 784 actual avoiding-plane cover
to derive the conflicting ordinary rank lower bound eight.

The intrinsic SEM restriction bound used is twelve. The proof establishes
a completion live-thirteen floor only in the point-five branch, and does
not establish the whole SEM12 completion exclusion or exact global rank.

See the [full semantics](../../../proofs/sl3_F_2/semisimple_minimal12_point5_obstruction18/LEAN_SEMANTICS.md),
[fresh reproducer](../../../code/sl3_F_2/verify_sem12_point5_actual_lean.py),
and [machine receipt](verification.json).
