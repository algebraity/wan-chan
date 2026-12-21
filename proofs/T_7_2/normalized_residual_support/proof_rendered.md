This is a rendering correction to [proof.md](proof.md). Only missing opening inline-math delimiters were restored; all mathematical text and witness data are unchanged. The preserved source has SHA-256 `2d422e0408ac037ff7db49dc74e8208610b1f634bdf2bb3e8e1fe1700557ead0`.

# Exact contraction support in the normalized T₇(2) residual tensor

Let \(H=\operatorname{span}(1,x,\ldots,x^5)\) and
\(A=\mathbb F_2[x]/(x^7)\). Consider the actual tensor

\[
R:H\times H\to A,\qquad
R(i,j,k)=[i+j=k]\quad(0\le i,j\le5,\ 0\le k\le6).
\]

Every ordinary formula for \(R\) has independent six-coordinate input
functionals and arbitrary seven-coordinate outputs. Zero and repeated terms
are allowed. An ordinary seventeen-term \(T_7(2)\) formula has an exact
fifteen-term residual formula of this kind after the
[bilateral socle normalization](../bilateral_socle_normalization/proof.md).
All results here hold for an arbitrary-length exact residual formula; they
need no minimality or rank lower-bound premise.

For each nonzero six-bit input \(a\), let \(d\) be its least set-bit index.
The number of residual first forms evaluating to one at \(a\), and separately
of residual second forms doing so, is at least

\[
n(a)=\min(6,7-d).
\]

For a nonzero actual output functional \(q=(q_0,\ldots,q_6)\), let \(e\) be
its highest set-bit index. The number of residual outputs with \(q(c_s)=1\)
is at least

\[
L(q)=
\begin{cases}
e+1,&e\le5,\\
5+\delta(q),&e=6,
\end{cases}
\qquad
\delta(q)=q_0+q_3+q_4+q_5+q_4q_5+q_2q_5\in\mathbb F_2.
\]

In the threshold formula the field value \(\delta\) is read as its binary
integer zero or one. These thresholds are the exact ranks of the actual
residual contractions.

## Input contractions

For an input \(a\), multiplication \(b\mapsto ab\), restricted to \(b\in H\),
has seven output rows and six input columns. Its entries are
\(M_a(k,j)=a_{k-j}\) when \(k\ge j\), and zero otherwise. With
\(n=\min(6,7-d)\), choose rows \(d,\ldots,d+n-1\) and columns \(0,\ldots,n-1\).
All these indices are in the actual domain. The resulting square matrix is
lower triangular with diagonal \(a_d=1\), by exactly the shifted-minor argument
in the [full contraction proof](../contraction_support/proof.md).

The minor gives rank at least \(n\). The original matrix has at most six
columns and its image lies in
\(\operatorname{span}(x^d,\ldots,x^6)\), so its rank is also at most \(n\).
The contraction factors through the active residual indices, giving the
claimed first-input support. Commutativity, implemented by exchanging the
independent complete input families, gives the second-input support.

There are 48 six-bit masks of threshold six, eight of threshold five, four
of threshold four, two of threshold three and one of threshold two. Indeed
least set-bit indices zero and one contribute 32 and 16 masks respectively;
the remaining least set-bit classes have sizes eight, four, two and one.

## Output contractions through degree five

The actual output-functional matrix on the two restricted inputs is

\[
K_q(i,j)=
\begin{cases}
q_{i+j},&i+j\le6,\\
0,&i+j>6,
\end{cases}
\qquad 0\le i,j\le5.
\]

An exact ordinary residual formula expresses it as
\(\sum_s q(c_s)\alpha_s\beta_s^{\mathsf T}\). Its rank is therefore at most
the number of active output evaluations, without requiring equality of
\(\alpha_s\) and \(\beta_s\).

If \(e\le5\), all rows beyond \(e\) vanish. The square matrix on indices
\(0,\ldots,e\), with its columns reversed, is triangular with diagonal one.
Thus \(\operatorname{rank}K_q=e+1\).

## The top-active output contractions

Suppose \(q_6=1\). Partition \(K_q\) as

\[
K_q=\begin{pmatrix}q_0&v^{\mathsf T}\\v&C\end{pmatrix},
\quad v=(q_1,q_2,q_3,q_4,q_5)^{\mathsf T},
\quad
C=\begin{pmatrix}
q_2&q_3&q_4&q_5&1\\
q_3&q_4&q_5&1&0\\
q_4&q_5&1&0&0\\
q_5&1&0&0&0\\
1&0&0&0&0
\end{pmatrix}.
\]

Let \(J\) reverse five coordinates. Then \(CJ\) is an upper triangular
Toeplitz matrix whose successive diagonals have coefficients
\(1,q_5,q_4,q_3,q_2\). It is invertible. The successive diagonals of its
inverse are

\[
p_0=1,\quad p_1=q_5,\quad p_2=q_5+q_4,\quad
p_3=q_5+q_3,\quad
p_4=q_5+q_5q_4+q_4+q_2.
\]

These follow directly by multiplying the two truncated polynomials and
equating the coefficients through degree four. Here every coefficient is
binary, so \(q_i^2=q_i\). Consequently \(C^{-1}=J(CJ)^{-1}\) has diagonal

\[
0,\ 0,\ 1,\ q_5+q_4,\ q_5+q_5q_4+q_4+q_2.
\]

The matrix \(C^{-1}\) is symmetric, as the inverse of a symmetric invertible
matrix. In characteristic two its off-diagonal contributions to
\(v^{\mathsf T}C^{-1}v\) cancel in pairs. Its diagonal therefore gives

\[
v^{\mathsf T}C^{-1}v
=q_3+(q_5+q_4)q_4+(q_5+q_5q_4+q_4+q_2)q_5
=q_3+q_4+q_5+q_4q_5+q_2q_5.
\]

Invertible block row and column operations clear \(v\), transforming \(K_q\)
to the block diagonal matrix with blocks \(C\) and the scalar
\(q_0+v^{\mathsf T}C^{-1}v=\delta(q)\). Such operations preserve rank.
Hence its rank is exactly five when \(\delta=0\) and six when \(\delta=1\).
This is an actual restricted Hankel matrix computation; there is no cyclic
reduction and no identification with a different six-dimensional algebra.

Among the 64 top-active masks, exactly 32 have each value of \(\delta\), since
changing only \(q_0\) toggles it. Together with the lower highest-bit classes,
the nonzero output-functional rank distribution is

| Rank threshold | Number of masks |
| --- | --- |
| 1 | 1 |
| 2 | 2 |
| 3 | 4 |
| 4 | 8 |
| 5 | 48 |
| 6 | 64 |

## Normalized full-formula consequences

For the exact seventeen-slot normalized formula, both canonical outputs are
\(x^6\). A top-active functional therefore evaluates to one on both. Its
full support equals two plus its residual support. In particular each of the
32 top-active masks with \(\delta=1\) has full support at least eight,
whereas the ordinary full-input-space contraction rank alone gives seven.
This stronger statement is conditional on the bilateral normalized shape.

The four masks \(65,72,80,96\) are inexpensive examples: each is the XOR of
the top output bit with one of bits zero, three, four and five, respectively,
and each has \(\delta=1\). Their residual output support is at least six.
The mask 64 alone has \(\delta=0\) and threshold five.

The residual monomial thresholds are

\[
[6,6,5,4,3,2]\quad\text{in each independent input family},\qquad
[1,2,3,4,5,6,5]\quad\text{in the output family}.
\]

All these counts are on the same fifteen residual positions. They are not
the full seventeen-position thresholds and must use the actual residual
index range.

## Same-formula auxiliary extension

Represent a fixed exact residual formula by its six-bit input and seven-bit
output primaries. For each chosen mask, assign its evaluation flags to the
actual parity of those selected coordinates. This preserves all primaries.
The corresponding lower-cardinality clauses over the fifteen tail flags are
the positive disjunctions on every subset of size \(16-L\), for threshold
\(L\), by the finite-set argument in the full contraction proof.

After bilateral normalization, apply these assignments to its final sorted
formula. The canonical positions stay fixed, the coefficient gates are
assigned from that same formula, and the comparator states come from its
final first-tail ordering. Necessary residual bounds are re-derived there;
no original labeled auxiliary assignment is inherited through normalization.
Exact XOR, cardinality, index and literal bindings remain separate formal
interfaces before a solver packet is used.
