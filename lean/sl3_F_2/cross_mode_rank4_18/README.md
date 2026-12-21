# Cross-mode rank4 threshold clauses

[Main.lean](Main.lean) formalizes [the matching analytic proof](../../../proofs/sl3_F_2/cross_mode_rank4_18/README.md). `rank4_all_three_threshold_clauses` proves all three necessary threshold disjunctions at every member of the actual49-direction `rank4` list, for **any decomposition with at most19 terms**, allowing zero and repeated factors:

```text
A≥5 or B≥5 or C≥6
A≥5 or B≥6 or C≥5
A≥6 or B≥5 or C≥5
```

The generic theorem `two_tight_four_third_ge_six` uses symmetry, alternation, contraction rank at least4 and radical restriction rank at least12. Two families of weight4 are tight. Their opposite factors vanish on the radical, which contains the original direction. This makes each tight support disjoint from the third family's support. If the third weight were at most5, its near-tight slice would make one opposite family vanish throughout its active support. Together with the other tight support, at least8 disjoint slots vanish on a radical restriction. That restriction has rank at least12, forcing at least20 total slots. Thus19 or fewer slots cannot realize the assumed weights.

This near-tight argument covers both possible third weights4 and5; the formalization does not require separate cases. `rrank_add_disjoint_vanish` supplies the support-cardinality bound from the existing ordinary restricted-rank definition. The actual theorem instantiates the established contraction rank floor and `rrank_radical_ge_12`, then transports the disjunction through tensor symmetries. A kernel check verifies that all listed masks are nonzero and below256.

The generic proof has only `propext`, `Classical.choice` and `Quot.sound`. The actual theorem additionally inherits the two documented native LRAT evaluation axioms for the E12 and H1 centralizer restrictions. It uses no rank18 lower bound, minimality, distinctness, pencil bound or three-dimensional restriction certificate.

The147 mathematical threshold clauses are verified. Their incorporation into the prepared shared-counter CNF remains pending the full state-extension theorem and exact emitter comparison. No SAT packet is admitted by this file alone.
