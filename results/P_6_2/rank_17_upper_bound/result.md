# Ordinary upper bound seventeen for P_6(2)

**Verified bound: ordinary tensor rank at most17 over F2 for full polynomial
multiplication of two degree-less-than-six inputs.** Exact rank is unresolved.
Every output degree0..10 is retained, so the tensor format is6×6×11.

The [literal seventeen-term witness](../../../proofs/P_6_2/rank_17_upper_bound/witness.json)
and [coefficient argument](../../../proofs/P_6_2/rank_17_upper_bound/proof.md)
are formally checked in [Witness.lean](../../../lean/P_6_2/rank_17_upper_bound/Witness.lean).
The [semantic explanation](../../../lean/P_6_2/rank_17_upper_bound/semantics.md)
identifies its theorem with genuine products in F2[x], using unrestricted
actual-polynomial coordinates. First and second input linear forms are
independently specified; their equality in this witness supplies no premise
about arbitrary ordinary formulas in the lower-bound search.

The [Agent3 compilation](../../../lean/P_6_2/rank_17_upper_bound/verification.json)
and [fresh Agent1 compilation](../rank16/base_formal_verification.json)
successfully check all396coefficients, coefficient soundness and genuine
products. A fresh independent native run also checked all4,096 ordered
input products and exact mask/coordinate agreement, as recorded in
[native_verification.json](native_verification.json).

This is a constructive formula; there was no CDCL search for this bound.
Search start/stop times, variable and clause counts are not applicable.
The verification records retain actual compilation/native-check times and
source hashes. The separate [rank-sixteen search](../rank16/result.md) has
its own timing, input counts, proof checking and conclusion requirements.

The literal source is the separately MIT-licensed
[Wang author certificate](../../../references/P_6_2/wang_2026/notes.md), entry546.
Published attribution to [Montgomery2005](../../../references/P_6_2/montgomery_2005/notes.md)
and the [2012 symmetric search](../../../references/P_6_2/barbulescu_detrey_estibals_zimmermann_2012/notes.md)
provide literature context. Neither their assertions nor the extraction
routine supply a proof premise; the actual literal identities are checked.
No ordinary lower bound or exact rank follows from this upper directory.
