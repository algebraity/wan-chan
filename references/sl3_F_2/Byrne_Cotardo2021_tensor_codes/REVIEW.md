# Bilinear complexity and rank-one generation of slice spaces

Eimear Byrne and Giuseppe Cotardo, arXiv 2103.08544v2, revised 22 March 2021.
Primary sources: [abstract and version](https://arxiv.org/abs/2103.08544v2),
[full text](https://arxiv.org/html/2103.08544),
[PDF](https://arxiv.org/pdf/2103.08544v2).
Reviewed 14 October 2026.

## Verified source scope

Lemma 2.7 identifies ordinary tensor rank with the minimum number of rank-one
matrices spanning a space containing the first slice space; this uses an
arbitrary base field. Theorem 5.4 gives the rank-metric lower bound
dimension plus minimum nonzero matrix rank minus one. For the 8-dimensional
sl3 slice space with minimum matrix rank four this yields only11.

The companion-matrix constructions impose field-size hypotheses: Theorem 3.4
requires at least m field elements; Theorem 3.5 requires at least m+1 and stated
characteristic-polynomial conditions. They are not binary4-by-4 or6-by-6 results.

The printed Lemma 3.3 asserts an m-distinct-eigenvalue condition for an arbitrary
matrix A. That general statement fails: over F2, A=I2 gives tensor rank two
for the pair(I2,I2) with only one eigenvalue. The independent-slice example
A=diag(0,1,1) likewise has ordinary pencil rank three with only two eigenvalues.
The correct tight invertible-pencil
condition is diagonalizability over the base field. Distinct eigenvalues are
appropriate for a diagonalizable companion matrix. The problematic printed
generalization is not used.

## Independently provable candidate

For a pencil containing an invertible m-by-m slice, an ordinary m-term
decomposition makes its active left/right factor matrices invertible. Dividing
the second slice by the first shows a diagonalizable operator. Conversely a
diagonalization produces m rank-one generators. This elementary criterion
does not need a large field, and can rule out exact-tight local pencils. It
does not supply a universal m+1 upper bound over F2. A local application must
also identify an invertible quotient slice and retain its actual common basis.

No imported constraint or rank 19 claim is made.

## Copy permission

The [arXiv license](https://arxiv.org/licenses/nonexclusive-distrib/1.0/license.html)
does not establish repository redistribution permission. No paper PDF is
copied here; primary full-text links are preserved above.
