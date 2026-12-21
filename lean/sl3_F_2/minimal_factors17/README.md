# Semantic verification: nonzero factors at length 17

[The analytic proof](../../../proofs/sl3_F_2/minimal_factors17/README.md) is formalized in `Main.lean`.

`Sl3Rank.Decomp.nonzero_of_le_rank` applies to every finite tensor shape and every decomposition length `r`. It assumes only `r ≤ D.eval.rank` and proves `D.a t ≠ 0 ∧ D.b t ≠ 0 ∧ D.c t ≠ 0` for every term. A zero factor kills its elementary tensor; `Tensor3.hasRankLE_of_vanish` removes that term, and the resulting rank bound `r−1` contradicts the assumption.

`Sl3Rank.Sl3.rawFam_ne_zero17` specializes this to an arbitrary exact 17-term decomposition of the actual bracket tensor and any raw family. It uses the already proved rank lower bound 17, not an assumption of minimality or distinctness. The trace-family conversion is subsequently covered by the existing `famT_ne_zero` and invertibility of `G`.

Both theorems compiled with pinned Lean 4.34.1 and mathlib. The generic theorem has only `propext`, `Classical.choice` and `Quot.sound`; the specialization additionally inherits the two existing native LRAT-check axioms for E12 and H1. It adds no new axiom or certificate premise.
