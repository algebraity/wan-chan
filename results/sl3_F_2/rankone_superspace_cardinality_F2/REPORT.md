# Six-point bound for five-dimensional alternating superspaces

Every five-dimensional binary matrix space containing the three-dimensional
alternating space has at most six nonzero rank-one matrices. It need not be
rank-one spanned. The [mathematical proof](../../../proofs/sl3_F_2/rankone_superspace_cardinality_F2/README.md)
and [Lean theorem](../../../lean/sl3_F_2/rankone_superspace_cardinality_F2/README.md)
use the formal quadratic map and its two-element product fibres.

The [fresh root audit](parent_audit.json) ran from 21:03:46.567649 to
21:03:48.647190 UTC on 14 October 2026 (2.079449 seconds). It checked the
generic theorem and frozen dependencies with exactly propext,
Classical.choice and Quot.sound. There is no native premise or enumeration
of superspaces. See the [reproducer](../../../code/sl3_F_2/verify_rankone_superspace_cardinality_parent.py).

This removes one classification dependency from the local FLAG proof.
Its full actual-decomposition application remains pending. No production
packet or new global rank bound follows from this lemma alone.
