# Checked ordinary upper bound 15 for P_6(3)

The ordinary tensor rank of full multiplication of two degree-less-than-6 polynomials over F3 is at most **15**. The tensor format is 6 × 6 × 11; every coefficient through degree 10 is retained. This record gives an upper bound and does not claim an exact rank.

The [complete analytic proof](../../../proofs/P_6_3/rank_15_upper_bound/proof.md) supplies an independently constructed [15-term witness](../../../proofs/P_6_3/rank_15_upper_bound/witness.json). Agent 3 reviewed the target and witness semantics and approved [Witness.lean](../../../lean/P_6_3/rank_15_upper_bound/Witness.lean), which checks all 396 F3 coefficient identities and proves equality with actual polynomial multiplication for every input pair. The [semantic explanation](../../../lean/P_6_3/rank_15_upper_bound/semantics.md) and [fresh audit](../../../lean/P_6_3/rank_15_upper_bound/verification.json) bind the unchanged public source to its checked object. Only the standard `propext`, `Classical.choice`, and `Quot.sound` axioms occur.

The analytic witness was recorded at `2026-10-11T03:33:26.635485+00:00`. Public verification started at `2026-10-11T03:33:46.212300+00:00` and finished successfully at `2026-10-11T03:33:53.624194+00:00`. The independent [read-only Python verifier](../../../proofs/P_6_3/rank_15_upper_bound/verify.py) also passed all 396 identities, both interpolation inverse identities, and all 531441 actual input pairs. CaDiCaL start/stop times, variables and clauses are **not applicable** to this constructive upper-bound proof; machine-readable fields are null in [result.json](result.json).

The published ordinary interval is **14–15**, confirmed in [Wang's primary-source notes](../../../references/P_6_3/wang_2026/notes.md), with the older upper construction documented in [the 2012 source notes](../../../references/P_6_3/barbulescu_detrey_estibals_zimmermann_2012/notes.md). The outside lower-bound certificate is retained as licensed research input and is not a correctness premise of this independently checked upper witness. An ongoing rank-14 CDCL search, if reported elsewhere, is separate from this result.

Reproduce the native verification from the repository root:

```sh
python3 proofs/P_6_3/rank_15_upper_bound/verify.py --exhaustive
```
