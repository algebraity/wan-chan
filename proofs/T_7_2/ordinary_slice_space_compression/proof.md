# Exact compression by a rank-one slice-space basis

Let \(K=\mathbb F_2\), and let \(A,B,C\) be finite-dimensional coordinate
spaces. We identify an ordinary tensor with its coefficient array
\(T_{ijk}\), and a summand with
\(a\otimes b\otimes c\). All three factors are independent. Zero
summands, repeated factors and nonminimal starting formulas are allowed.
In particular this includes the actual seven-coordinate multiplication
tensor of \(K[x]/(x^7)\), as well as any subformula of an exact formula.

Choose one factor, called \(A\). The slices in its standard basis are
matrices
\[
M_i(j,k)=T_{ijk},\qquad
W=\operatorname{span}_K\{M_i:i\in\text{basis indices of }A\},
\qquad d=\dim W.                                      \tag{1}
\]
The matrices are actual coefficient matrices in the other two factors;
no equality between the original input forms is imposed. Choosing an
output factor as \(A\) is also permitted: this merely permutes the three
indices of the coefficient array, followed by the inverse permutation
when reconstructing a formula.

A nonzero matrix has rank one precisely when it is \(b c^{\mathsf T}\)
for nonzero vectors \(b\in B,c\in C\). Write
\(\mathcal R(X)\) for the span of all actual rank-one matrices contained
in a matrix space \(X\).

The following are exact criteria.

1. \(\operatorname{rank}T\le d\) if and only if
   \(\mathcal R(W)=W\).
2. \(\operatorname{rank}T\le d+1\) if and only if either
   \(\mathcal R(W)=W\), or there is an actual nonzero rank-one matrix
   \(D\notin W\) for which
   \[
       W\subseteq\mathcal R\bigl(W+\operatorname{span}\{D\}\bigr).
                                                               \tag{2}
   \]

Both criteria construct a complete coefficient formula, rather than
separate formulas for independent contractions. They assert no improved
bound for the full \(T_7(2)\) tensor without an actual successful instance.

## Construct a formula from a rank-one matrix space

Suppose a matrix space \(H\) has dimension at most \(r\), contains \(W\),
and is spanned by rank-one matrices. Extract a basis
\[
       D_s=b_s c_s^{\mathsf T}\quad(s<m),\qquad m\le r.
\]
For every actual slice there are unique field coefficients
\(\lambda_{is}\) with
\[
       M_i=\sum_{s<m}\lambda_{is}D_s.
\]
Define the first factor \(a_s\) by its actual basis coordinates
\(a_s(i)=\lambda_{is}\). Entrywise equality gives
\[
       T_{ijk}=\sum_{s<m}a_s(i)b_s(j)c_s(k).             \tag{3}
\]
Thus these are \(m\) ordinary summands representing the entire tensor.
If \(A\) is an input factor, its coordinate vector represents its unique
linear functional in the standard coordinate pairing. If \(A\) is the
output factor, invert the chosen common index permutation in (3).
In either case (3) is exactly the required ordinary coefficient identity.

The same construction applies when a larger space \(X\) has
\(W\subseteq\mathcal R(X)\): take \(H=\mathcal R(X)\), whose dimension is
at most \(\dim X\), and extract its rank-one basis. No selected rank-one
matrix must have appeared in the original formula.

## Necessity at the flattening lower bound

Every \(r\)-term representation of \(T\) has matrices
\(D_s=b_s c_s^{\mathsf T}\) and slices
\[
       M_i=\sum_{s<r}a_s(i)D_s.
\]
Hence \(W\) is contained in the span \(H\) of those matrices, and
\(d\le\dim H\le r\). In particular \(d\) is a lower bound on ordinary
tensor rank, including formulas with zero or repeated factors.

If \(r\le d\), all these inequalities are equalities. There are exactly
\(d\) nonzero independent matrices among the summands, and \(H=W\).
These rank-one matrices therefore span \(W\). Conversely,
\(\mathcal R(W)=W\) supplies a \(d\)-term formula by (3).
This proves the first criterion. It includes \(d=0\): every slice then
vanishes, so the tensor is zero and has an empty formula.

## Necessity with one additional summand

Suppose \(T\) has a formula of length at most \(d+1\), and form \(H\) from
its matrices as above. Then
\(d\le\dim H\le d+1\). If \(\dim H=d\), then \(H=W\) and the first
criterion applies. Otherwise \(\dim H=d+1\). Since \(H\) is spanned by
the actual rank-one matrices in the formula, at least one such matrix
\(D\) is outside \(W\). The codimension-one inclusion forces
\[
        H=W+\operatorname{span}\{D\}.
\]
All its generating matrices are rank one, so
\(W\subseteq H=\mathcal R(H)\), which is (2).

Conversely, a matrix \(D\) satisfying (2) gives a rank-one-generated
space of dimension at most \(d+1\) containing \(W\), and (3) constructs
an ordinary formula with at most \(d+1\) terms. This proves the second
criterion. An instance of the first criterion also gives a formula
within this larger bound.

## Restrict the extra direction to the original factor supports

Suppose the starting formula is
\(T=\sum_{t<k}a_t\otimes b_t\otimes c_t\). Put
\(B_0=\operatorname{span}\{b_t:t<k\}\) and
\(C_0=\operatorname{span}\{c_t:t<k\}\).
It suffices in the second criterion to enumerate
\(D=b c^{\mathsf T}\) with nonzero
\(b\in B_0,c\in C_0\).

To prove completeness of this restriction, extend a basis of \(B_0\)
to one of \(B\) and let \(P_B:B\to B_0\) be the linear retraction fixing
the original basis and killing the added vectors. Construct \(P_C\)
similarly. Every original summand lies in \(A\otimes B_0\otimes C_0\),
so
\((1_A\otimes P_B\otimes P_C)T=T\).
Apply these maps to any formula of length at most \(d+1\). The result is
an exact formula of no larger length with all second and third factors
in \(B_0,C_0\); terms killed by projection may be deleted. Repeat the
necessity argument using this formula. If its matrix span has dimension
\(d+1\), the selected outside matrix \(D\) has the claimed supported
factors. If its span has dimension \(d\), the first criterion holds.

## Complete finite evaluation over the actual binary field

Given a basis \(Q_0,\ldots,Q_{d-1}\) of \(W\), its nonzero matrices are
exactly
\[
        \sum_{t<d}\operatorname{bit}_t(z)Q_t,
        \qquad 1\le z<2^d.                            \tag{4}
\]
Independence makes these words unique; every coefficient list occurs.
Testing every matrix in (4) for rank one and taking their linear span
therefore evaluates the first criterion exactly. A binary matrix has
rank one if and only if its nonzero rows are all one common nonzero row:
one direction follows from \(b c^{\mathsf T}\); conversely take that row
as \(c^{\mathsf T}\), and set \(b_j=1\) exactly at its occurrences.
The zero matrix is omitted.

If the first criterion fails, enumerate every nonzero vector in \(B_0\)
and \(C_0\), form each dyad, and omit those already in \(W\). For each
remaining \(D\), enumerate the nonzero vectors of
\(W+\operatorname{span}\{D\}\), whose dimension is \(d+1\), by (4) with
one additional basis vector. Compute its rank-one span and test whether
it contains every \(Q_t\). The proved second criterion shows that this
finite procedure is complete for rank at most \(d+1\), within the actual
original coefficient supports.

For an original \(k\)-term subformula, the first criterion can delete at
least one term whenever \(d\le k-1\) and its test succeeds. The second
can do so whenever \(d+1\le k-1\) and its test succeeds. Failure is a
lower statement only about that exact subformula at the tested bound;
it is not a lower bound for the full multiplication tensor.

## Replace one subformula in a common exact formula

Let an arbitrary complete ordinary formula be split into the selected
terms and all remaining terms. If (3) reconstructs the selected terms'
entire coefficient array, replace precisely that sublist and keep the
other terms. Every coefficient of the full sum is unchanged, since
addition in \(K\) distributes over the two sublists. Thus the resulting
formula computes the same genuine multiplication after applying the
already established coefficient-to-quotient bridge. All variables in
both original input slots remain independent; no normalization, sorting,
nonzero or distinctness premise is needed for this replacement identity.

A concrete improved upper witness must separately supply the complete
resulting triples and verify the actual tensor, including its discarded
degrees. For \(T_7(2)\) these are all 343 coefficient identities and the
actual quotient product. A failed finite local test or a valid universal
replacement identity supplies no improved full rank bound by itself.
