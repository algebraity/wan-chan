# Prepared binary rank-four and individual live11 variant

This frozen variant is **not admitted**. Its
[emitter](../../../code/sl3_F_2/shared_capacity18_stronger.py) preserves all
circuits of the [original shared packet](../shared_capacity18/README.md),
replaces147 ternary rank-four clauses by the stronger binary threshold5 pairs,
and replaces24 plane-mode pair clauses by24 individual positive live11 units.
The [rank-four pair proof](../cross_mode_rank4_pairs19/README.md) and
[individual live11 proof](../plane65_capacity11_19/README.md) give the mathematical
claims. Complete shared-model semantics and composition are still pending Lean.

The packet adds145,872 variables and549,561 clauses, with the same variable
endpoint377,701 as the original. Its [preparation record](preparation.json)
pins the exact source hashes and packet SHA256
`ec6967b7414839fc7adf47891abb3996aa62eb239176a58b73f38bd2decf764a`.

The D19 circuit control passed all573,768 clauses in0.710 seconds, from
2026-10-13 21:04:04.578911 to21:04:05.321003 UTC, with156,279 variables.
The later [live13/weight8 variant](../shared_capacity18_floor13/README.md)
preserves this stronger packet's non-plane prefix and builds a separate
plane13 tail. Every frozen packet remains available for exact comparison.
