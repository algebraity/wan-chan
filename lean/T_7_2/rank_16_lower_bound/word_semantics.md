# Complete coordinate-word coverage for the support certificate

**Status: CHECKED, word interface only.** [word_verification.json](word_verification.json) authenticates the complete nine-source closure of [Words.lean](Words.lean), with one fresh command and eight exact accepted source/object reuses. The actual before-command manifest is preserved, sources and objects remained unchanged, and only standard `propext`, `Classical.choice` and `Quot.sound` occur.

`coordinateMask` decodes bit i of a word below 2^n as coordinate i in F2. `coordinate_mask_injective` proves uniqueness using equality of every bit, including the vanishing bits at indices at least n. The equal finite cardinalities then prove `coordinate_mask_surjective` for every dimension n. `coordinate_mask_nonzero` identifies precisely the positive words with the nonzero coordinate covectors.

Thus the integer labels 1 through 2^n−1 can enumerate exactly the coordinate covectors needed by the generic hyperplane averaging and injectivity rules. This proves the word coverage interface. Actual child-label coverage, edge equations, finite guards and the whole support induction remain separate checks; this component alone supplies no lower-sixteen rank endpoint.
