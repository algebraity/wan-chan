# Verified ordinary rank lower bound eleven for C_6(2)

**Status:** Verified in Lean for all formula lengths and arbitrary independent actual-field coefficient families. See [semantic verification](../../../lean/C_6_2/rank_11_lower_bound/semantics.md) and `LowerBound.lean`.

## Statement

Every ordinary bilinear multiplication formula for F_2[x]/(x^6−1) has at least eleven scalar products.

## Proof

Use the monomial basis (1,x,x^2,x^3,x^4,x^5), and restrict the first input to the four-dimensional coordinate subspace spanned by the masks [4,8,16,32], equivalently (x^2,x^3,x^4,x^5). Parameterize this subspace by a four-bit vector a. Checked invertible minors of the actual quotient multiplication matrices give the following lower-rank profile in parameter order 0,...,15:

[0,6,6,5,6,4,5,4,6,3,4,6,5,6,4,4].

The fifteen nonzero entries sum to 74. The exact minor certificates are part of the [direct subspace certificate](../pure_crt_factor_constraints/direct_hyperplane_certificate.json), and their formal lower-rank derivation is explained in [pure-input semantic verification](../../../lean/C_6_2/pure_crt_factor_constraints/semantics.md).

Suppose an ordinary formula had length r<=10. Its first covectors restrict to a list of r four-bit linear forms. For each parameter a let w(a) count the forms taking value one. The proved [first-input contraction inequality](../contraction_rank_constraints/proof.md) gives w(a)>=rho(a). This remains true when forms are zero or repeated; every actual-field covector is exhaustively represented by a mask in the formal proof.

The restricted-code argument in [pure input constraints](../pure_crt_factor_constraints/proof.md) proves that no list of at most ten binary linear forms can meet this profile. In brief, each nonzero form contributes eight to the sum over all parameters, so the total must be 80. The codeword-weight parity is a linear form. The finite parity certificate then leaves four odd excesses above rho and a remaining even excess of two. The parity-adjusted profile has sum 40 on each coordinate halfspace; the remaining two produces sum 42 on at least one such halfspace. But every coordinate form contributes zero, four, or eight on a halfspace, so each halfspace sum is divisible by four. This contradiction excludes every r<=10.

`Lower11.no_at_most_ten_formula` supplies all coefficient, restriction, field-mask, rank, and integer-code links; `Lower11.at_least_eleven` gives the stated bound. The global verified quotient equivalence identifies the coefficient equations with ordinary multiplication in the requested algebra. The proof uses neither a published tensor-rank theorem nor a symmetric-decomposition assumption.
