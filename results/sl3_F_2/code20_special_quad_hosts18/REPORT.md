# Complete necessary physical host cover for the special-four branch

The certified ordinary rank remains **18–19**. The
[six-space normal form](../code20_special_quad_sixspace18/REPORT.md) and
retained-input transversal condition reduce a distinguished selected
code20 four-semisimple case to 21 physical six-spaces and two unordered
exceptional point sets per space, for 42 necessary configurations.
This covers the pair (six-space, unordered point set); it does not enumerate
all input bases or rank-one factor choices.

The [full proof and scope](../../../proofs/sl3_F_2/code20_special_quad_hosts18/README.md)
and [finite verification](../../../proofs/sl3_F_2/code20_special_quad_hosts18/verification.json)
independently reconstruct the actual tensor from 3×3 matrices. All 49
rank-four sums and all fifteen isotropic quotient planes give 735 hosts.
The required restricted-rank census rejects 98. The retained-input pair
condition rejects another 616 of the 637 matching hosts. The 21 survivors
all have a flag sum, and each permits exactly two semisimple four-sets in
one nonzero coset summing to that point. Literal subspaces agree with
root's separately computed tables. Verification took 0.651671 seconds.
Data SHA256: `9289c8dcbcc6be467dcebf4289fb5d7d15b7e0799f707a8dc71d9ca58a2e1281`.

No solver was used; CDCL counts and start/stop times are not applicable.
The [finite verifier](../../../proofs/sl3_F_2/code20_special_quad_hosts18/verify.py)
is the reproducer. The generic necessity and dependency coverage passed
review in the [completion obstruction](../code20_special_quad_completion18/REPORT.md).
Lean formalization remains pending. The host cover alone supplies no
negative tensor result; the completion obstruction separately excludes
all 42 possibilities.
