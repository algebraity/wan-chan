# Pair flips and fixed-factor compression in an ordinary formula

Let \(U,V,W\) be finite-dimensional vector spaces over \(\mathbb F_2\).
An ordinary decomposition is a sum of simple tensors

\[
T=\sum_{s=0}^{r-1}a_s\otimes b_s\otimes c_s
\quad\text{in }U\otimes V\otimes W.
\]

The two input factors are independently chosen. Zero factors and
repeated terms are permitted. For T₇(2), U and V are the two actual
seven-coordinate input dual spaces, W is the actual output space of
\(\mathbb F_2[x]/(x^7)\), and exactness means all 343 coefficient
equations with target \([i+j=k]\).

The identities below transform an exact decomposition into another
exact decomposition of the same tensor. They give construction tools,
without assuming that its current length is minimal or drawing a
lower bound from failure to find a shorter formula.

## Pair flips with one common factor

Suppose two selected summands have the same first factor a. Then

\[
a\otimes b\otimes c+a\otimes d\otimes e
=a\otimes b\otimes(c+e)+a\otimes(b+d)\otimes e.
\tag{1}
\]

To prove the identity, expand the right side by multilinearity.
The cross term \(a\otimes b\otimes e\) occurs twice and cancels in
characteristic two, leaving the two original terms.
Equivalently, for every actual coordinate triple,

\[
a_i b_j c_k+a_i d_j e_k
=a_i b_j(c_k+e_k)+a_i(b_j+d_j)e_k.
\]

Thus replacement of those two terms preserves every tensor coefficient.
Applying the same replacement a second time gives the original
ordered pair, so this move is an involution on ordered pairs.
Interchanging the selected pair first gives the other possible flip

\[
a\otimes b\otimes c+a\otimes d\otimes e
=a\otimes(b+d)\otimes c+a\otimes d\otimes(c+e).
\tag{2}
\]

The identical expansion applies when either of the other two factors
is common. In coordinates one only chooses which index is factored
out. This use of the identity does not permute the slots of the tensor
being represented and imposes no symmetry on an ordinary formula.

For binary coordinate masks all displayed additions are bitwise XOR.
The two replacement terms may be kept in the original positions,
leaving all other terms unchanged. Therefore a flip preserves the
length-r coefficient equations, including when a new factor becomes
zero. Deleting zero simple tensors is a separate valid operation.

## The complete two-term fixed-factor basis changes

The two remaining factors of the pair form the matrix
\(M=b c^{\mathsf T}+d e^{\mathsf T}\).
Write \(B=[b\ d]\) and \(C=[c\ e]\), so \(M=BC^{\mathsf T}\).
For any \(S\in\operatorname{GL}_2(\mathbb F_2)\),

\[
M=(BS)(CS^{-\mathsf T})^{\mathsf T}.
\]

This is a matrix equality because \(SS^{-1}=I_2\).
Its two columns describe an exact replacement pair with the same
common factor a. The transvections and the column permutation
generate all six invertible two by two binary matrices. Up to
interchanging the two resulting simple tensors, their replacements
are exactly the original pair and the two flips (1) and (2).

When b,d and c,e are each linearly independent, M has rank two.
Any other two-column factorization of this same rank-two M has its
first columns forming a basis of the column space of M. They are
therefore \(BS\) for a unique invertible S, and its second columns
must be \(CS^{-\mathsf T}\). This verifies completeness of the
three unordered replacements for that fixed-factor pair.
When either remaining pair is dependent, fixed-factor matrix
compression below directly provides a shorter replacement.

## Merging two common factors and deleting zero terms

If the selected terms share the first and second factors, then

\[
a\otimes b\otimes c+a\otimes b\otimes e
=a\otimes b\otimes(c+e).
\]

Replace the two terms by this single term. If the third sum is zero,
delete it as well. This produces an exact decomposition of length
at most \(r-1\), or at most \(r-2\) when the merged term vanishes.
The same statement holds for any choice of the two common factors.

A simple tensor having any zero factor is itself zero and may be
deleted. These deletion and merge identities remain valid if there
were already other zero or repeated terms in the original formula.
For the actual seven-coordinate T₇ tensor, a successful shortening
still represents the same 343 target coefficients.

## Compression of an entire group with one fixed factor

More generally let I be any selected group with a common first
factor a, containing m terms. Define the actual two-slot matrix

\[
M=\sum_{s\in I}b_s c_s^{\mathsf T}.
\]

If \(a=0\), every group term vanishes and may be deleted. Otherwise
let \(t=\operatorname{rank}M\). Choose a basis \(p_1,\ldots,p_t\)
of the column space of M and express every column of M in that
basis. Collecting each basis coordinate across all columns gives
vectors \(q_1,\ldots,q_t\) with

\[
M=\sum_{\ell=1}^{t}p_\ell q_\ell^{\mathsf T}.
\]

Consequently the entire group equals
\(\sum_{\ell=1}^{t}a\otimes p_\ell\otimes q_\ell\).
Replacing it preserves T and gives length \(r-m+t\).
If \(t<m\), this is an actual shortening.
The empty matrix rank-zero case gives no replacement terms.
The argument works in each slot by viewing the other two slots as
a matrix; it uses no tensor-rank additivity statement.

This group identity also explains why pair flips are coefficient
preserving basis changes, but it does not assert that all shorter
decompositions are reachable by such changes.

## Actual construction and verification scope

Starting with any exact T₇ formula, each finite sequence of these
operations preserves the actual tensor by induction: at each step
only the selected summands are replaced by a coefficient-equal sum.
Permuting the list of complete triples also preserves the tensor.
It follows that a construction ending with seventeen nonzero
ordinary triples gives an upper bound of seventeen once those
literal triples and their genuine quotient interpretation are
independently verified.

In particular, a proposed shortened certificate must use seven-bit
input and output masks in the same actual monomial convention as the
[verified eighteen-term witness](../rank_18_upper_bound/witness.json).
All 343 equations, including basis products of degree at least
seven with zero output, must be checked. Comparing all 16,384
actual input pairs with the truncated product additionally verifies
the native evaluation implementation. The literal witness and
full quotient semantics require Lean verification before a new
upper bound is released.

Failure of a finite flip search proves only that no shortening was
found within its stated moves, starting decompositions and explored
states. Even complete exhaustion of one fixed-witness flip component
would not exclude other exact seventeen-term formulas. There is no
solver restriction or exact-rank conclusion in the present identity
proof.
