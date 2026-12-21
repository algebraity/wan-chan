# Rank-four floor for two-row projections of binary Alt3

`Main.rank_ge_four` proves that projecting one matrix factor of the alternating generator tensor to any two independent binary rows leaves ordinary tensor rank at least four. All forty-two ordered independent row maps are included. `canonical_rank_eq_four` also checks an explicit four-term upper bound for rows one and two on all eighteen coefficients.

For each row map the projected slice space has dimension three. Explicit annihilators of that space show that every rank-one product in it lies in a supplied subspace of dimension at most two. The necessary product test covers all thirty-two ordered factor pairs, including zeros. If three or fewer rank-one matrices spanned the slice space, their span would equal that three-dimensional space. All supplied rank-one generators would then lie in the two-dimensional subspace, a contradiction. Arbitrary zero and repeated terms are allowed.

Seven kernel batches check the forty-two records. `Records.records_cover` proves complete coverage of nonzero, different three-bit rows, exactly the binary rank-two condition. `Basic.Rec.rankone_mem` turns each checked annihilator implication into subspace membership, and `Main` composes this with actual ordinary decomposition semantics.

Every theorem uses exactly the three standard axioms. There is no native decision, superspace catalogue premise, or global sl3 rank claim. `verification.json` records the source inventory and kernel evidence. The remaining grouped-product quotient/completeness bridge for FLAG `(5,4,5)` is separate pending work.
