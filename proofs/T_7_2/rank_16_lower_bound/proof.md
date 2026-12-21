# An internal ordinary lower bound sixteen for T₇(2)

Let \(A=\mathbb F_2[x]/(x^7)\), in its actual basis
\((1,x,\ldots,x^6)\). Every ordinary exact formula

\[
ab=\sum_{s=0}^{r-1}\alpha_s(a)\beta_s(b)c_s
\]

has \(r\ge16\). The two families of linear forms are independent, output
vectors are arbitrary, and zero or repeated terms are permitted.
This argument uses actual contraction ranks, the closed binary square-zero
pencil theorem, hyperplane averaging, injectivity of multiplication by one,
and a finite certificate of explicit ordinary isotopies. It uses neither a
reported lower bound nor the external T₆ rank-thirteen refutation.

The finite certificate is [certificate.json](certificate.json). It contains
200 subspace support nodes, 441 actual ordinary isotopies and 2,941
child-to-parent hyperplane transports. The read-only [verify.py](verify.py)
checks their actual field identities and all finite coverage conditions.
The formal correspondence must retain the mathematical induction described
below, rather than treating a native numerical check as a rank theorem.

## Support in an arbitrary exact formula

For an actual linear subspace \(S\subseteq A\), put

\[
m(S)=\#\{s:\alpha_s|_S\ne0\}.
\]

If \(S'\subseteq S\), every first form active on \(S'\) is active on \(S\).
The definition counts the original labeled summands, even when other
factors vanish. It does not assume a minimal formula or delete terms
globally. All the statements below hold for every exact formula of every
length.

For a nonzero input \(a\), contraction gives a sum of at most
\(\#\{s:\alpha_s(a)=1\}\) rank-one matrices. Thus that count is at least
the rank of actual multiplication \(L_a\). If the least nonzero degree
of \(a\) is \(d\), then \(\operatorname{rank}L_a=7-d\): the columns
zero through \(6-d\) and rows \(d\) through six have a lower triangular
minor with diagonal one, and all images lie in
\(\operatorname{span}(x^d,\ldots,x^6)\).
These are the actual contraction bounds already proved in
[contraction_support](../contraction_support/proof.md).

## The two elementary kinds of plane leaf

Let \(S\) be two dimensional. Its three nonzero vectors have valuations
\(d,d,e\), for integers \(0\le d<e\le6\). Indeed choose a vector of
minimum valuation d; the unique nonzero vector that cancels its leading
coefficient has some larger valuation e. Set

\[
n=7-d,\qquad t=7-e.
\]

Every nonzero first form on S evaluates to one at exactly two of the
three nonzero vectors. Summing the three contraction inequalities gives

\[
2m(S)\ge2n+t,\qquad
m(S)\ge n+\left\lceil\frac t2\right\rceil.
\]

This is the point-average leaf rule.

If additionally \(2(e-d)\ge n\), there is a stronger square-zero rule

\[
m(S)\ge n+t.
\]

To prove it, choose a plane basis \(a,b\) with valuations d and e.
Write \(a=x^d u,\ b=x^d v\), reading u and v in
\(A_n=\mathbb F_2[x]/(x^n)\). The constant coefficient of u is one,
so u is a unit; for example its inverse is
\(\sum_{j=0}^{n-1}(u-1)^j\).
Restrict the second input to its first n coefficients and project the
output onto degrees d through six, dividing these coordinates by
\(x^d\). The two actual slices are \(L_u,L_v\) on \(A_n\).
Postcompose outputs by \(L_{u^{-1}}\). The slices become \(I,N\), where
\(N=L_{vu^{-1}}\). The element \(vu^{-1}\) has valuation e−d,
so \(N^2=0\) under the displayed hypothesis. Its rank is
\(n-(e-d)=t\), by the same triangular-minor argument.

The closed ordinary binary
[square-zero pencil theorem](../../../lean/T_6_2/square_zero_pencil_bound/Pencil.lean)
therefore gives at least \(n+\operatorname{rank}N=n+t\) terms with
nonzero first coefficient pair on the plane. That is exactly m(S).
The theorem is generic in dimension and operators; it does not assume
any T₆ rank bound. It allows arbitrary independent right forms and
output vectors. The reduction above is a concrete restriction and
linear output projection, not a tensor-rank additivity assertion.

The certificate has thirty plane leaves: twenty use point averaging,
and ten use the square-zero rule. For every square-zero leaf it also
supplies the actual reduced unit, its inverse, the nilpotent mask and
an inverse for its t-by-t contraction minor. These witnesses are
checked in the literal reduced quotient, including both inverse orders.

## Hyperplane averaging

Let \(S\) have an independent ordered basis \(B_0,\ldots,B_{k-1}\),
where \(k\ge3\). Identify its coordinate space with \(\mathbb F_2^k\).
For each nonzero coordinate covector h, write

\[
S_h=\left\{\sum_i z_iB_i:h\cdot z=0\right\}.
\]

A first form zero on S is zero on every \(S_h\). A nonzero first form
on S is zero on exactly one of these \(2^k-1\) hyperplanes: its own
kernel. To see uniqueness directly over \(\mathbb F_2\), choose a
nonzero coordinate of h. Vanishing on its kernel forces all other
form coefficients to be that same chosen coefficient times the
corresponding h coefficient; the form is therefore zero or h.
Consequently

\[
\sum_{h\ne0}m(S_h)=(2^k-2)m(S).
\]

If a prior child theorem supplies \(m(S_h)\ge L_h\) for every h, then

\[
m(S)\ge
\left\lceil\frac{\sum_{h\ne0}L_h}{2^k-2}\right\rceil.
\]

The complete set of all nonzero coordinate h values is essential:
each averaging node in the certificate has exactly those labels,
once each, and no omitted or repeated label.

## One-term injectivity

There is one additional elementary rule. Choose a nonzero coordinate
point z of S, and let \(a=\sum_i z_iB_i\ne0\). Since \(a\cdot1=a\)
is nonzero, exactness implies that at least one first form
\(\alpha_s\) has \(\alpha_s(a)=1\). Its coordinate covector h is
nonzero and satisfies \(h\cdot z=1\). That selected first form is
active on S but zero on \(S_h\). All forms active on \(S_h\) are
active on S, so

\[
m(S_h)+1\le m(S).
\]

If every coordinate covector with \(h\cdot z=1\) has child bound at
least L, this proves \(m(S)\ge L+1\). Such a node must cover all
\(2^{k-1}\) possible labels, not just a chosen form.
The certificate uses three injectivity nodes, on the actual planes
extended to the following three-dimensional spaces:

| Actual space basis | Chosen actual point | Support bound |
| --- | --- | --- |
| \([1,16,64]\) | \(x^6\) | 11 |
| \([2,16,64]\) | \(x^6\) | 10 |
| \([3,16,64]\) | \(x^6\) | 11 |

The chosen coordinate mask is four in each listed basis.

## Actual isotopies carry prior support bounds to children

Each saved map has actual invertible binary linear matrices P,Q,H
on the seven monomial coordinates and their three inverse matrices.
Columns are encoded by seven-bit masks. They satisfy the actual
coefficient identity

\[
H((Pa)(Qb))=ab
\]

for every a,b. It suffices to check the 49 actual monomial input
pairs, since both sides are bilinear. Products of degree at least
seven are zero; every retained degree uses integer addition.
The verifier checks those full seven-bit output vectors and both
matrix inverse orders.

Given any original exact ordinary formula, the factors

\[
\alpha'_s=\alpha_s\circ P,\qquad
\beta'_s=\beta_s\circ Q,\qquad c'_s=Hc_s
\]

give another exact formula:

\[
\sum_s\alpha_s(Pa)\beta_s(Qb)Hc_s=H((Pa)(Qb))=ab.
\]

For an edge from a parent space S to an earlier child representative C,
the certificate verifies

\[
P(C)=S_h
\]

as an equality of actual subspaces. Thus
\(m_{\alpha'}(C)=m_\alpha(S_h)\).
A universal support theorem already proved for C applies to the
transformed exact formula and supplies the needed \(L_h\) for the
original formula. This is a proof device; it imposes no isotope,
symmetry or preferred form on that original formula.

The certificate verifies each basis's independence, the child's
dimension k−1, and exact equality of its transformed span with
the actual coordinate kernel. It does not rely on exhaustive orbit
classification or an author's symmetry numbering. Only these
explicit edge equalities are premises. Different edges can use
different ordinary isotopies.

## Induction over the complete finite certificate

Node indices are in strict dependency order: every child has
smaller index than its parent. The thirty plane rules begin the
induction. The remaining 170 nodes consist of 167 averaging nodes
and the three injectivity nodes just described.
For each node the proposed integer bound is no larger than the
bound supplied by its rule and its explicitly covered earlier
children. The same universal argument therefore proves every
node's support bound for every exact ordinary formula.

The seven canonical six-dimensional bases and their bounds are:

| Removed monomial coordinate | Support bound | Sum of its 63 certified child bounds |
| --- | --- | --- |
| 0 | 13 | 758 |
| 1 | 14 | 820 |
| 2 | 14 | 822 |
| 3 | 15 | 881 |
| 4 | 15 | 874 |
| 5 | 15 | 874 |
| 6 | 15 | 874 |

Each row's denominator is 62, giving the stated rounded lower bound.
The final node uses the actual full basis
\([1,2,4,8,16,32,64]\). Its 127 actual hyperplanes are
explicitly transported to earlier six-dimensional nodes. Among
these certified child bounds, 120 are fifteen, six are fourteen,
and one is thirteen. Therefore

\[
126\,m(A)\ge120\cdot15+6\cdot14+13=1897.
\]

But \(126\cdot15=1890<1897\), so \(m(A)\ge16\).
Finally \(m(A)\le r\), because its support is a subset of the
original r summands. Hence every unrestricted ordinary formula
has \(r\ge16\), including all possible padded or nonminimal
lengths. Through the genuine quotient coefficient equivalence,
this is the ordinary tensor-rank lower bound sixteen.

This is only a lower bound. The independent
[eighteen-term upper witness](../rank_18_upper_bound/proof.md)
provides the other end of the interval; the argument does not
decide between ranks sixteen, seventeen and eighteen.

## Same-formula and certification boundary

The rank bound is unconditional mathematical input for later
existence arguments. More generally every saved node proves a
necessary first-subspace support count on any fixed exact formula.
Swapping independent input families transfers such counts to the
second family. The original primary formula need not be normalized
or rank-minimal for these statements.

If a later search encodes selected support counts, it must first
bind their actual subspace bases, field evaluations, Boolean
states, cardinality scopes and allocated literals. A fixed exact
formula then supplies its own evaluation flags without changing
its primaries. If a prior existence normalization changed the
formula, these necessary counts apply to the final formula and all
auxiliaries are rebuilt there. Neither the native verifier nor
this support certificate by itself supplies a strengthened-CNF
model bridge or a refutation.
