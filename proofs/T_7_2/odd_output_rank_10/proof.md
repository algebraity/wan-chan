# Exact rank ten of the actual odd-output residual tensor

Define
\[
O:\mathbb F_2^6\times\mathbb F_2^6\longrightarrow\mathbb F_2^3,\qquad
O(a,b)_k=\sum_{\substack{0\le i,j<6\\i+j=2k+1}}a_i b_j
\quad(0\le k<3).
\]
This is precisely the projection of the actual \(6\times6\times7\)
residual tensor onto output coordinates \(1,3,5\). The degree condition
uses natural-number equality. Both input families are independent.

Every ordinary formula for \(O\) has at least ten terms. There is an
explicit ten-term ordinary formula, so its ordinary tensor rank is
exactly ten. The lower bound permits arbitrary zero and repeated
factors, and uses no tensor-rank additivity assertion or external bound.
Consequently, in any ordinary formula for the full residual tensor,
at least ten terms have a nonzero projection onto output coordinates
\(1,3,5\).

## Convert the three actual slices to operators

Let \(K_0,K_1,K_2\) be the six by six matrices of the output coefficients
\(1,3,5\), respectively. Thus
\[
K_k(i,j)=\mathbf1_{i+j=2k+1}.
\]
Let \(J(i,j)=\mathbf1_{i+j=5}\), so \(J=K_2\) and \(J^2=I\).
Right multiplication of all three slices by this one invertible matrix
preserves ordinary tensor rank and transforms every dyad
\(u_s v_s^{\mathsf T}\) to \(u_s\ell_s\), where
\(\ell_s=v_s^{\mathsf T}J\) is a linear functional on \(V=\mathbb F_2^6\).
Direct evaluation gives
\[
K_0J=N^2,\qquad K_1J=N,\qquad K_2J=I,\qquad
N(i,j)=\mathbf1_{j=i+2}.                              \tag{1}
\]
In particular \(N^3=0\). For standard basis vectors \(e_i\), put
\[
R=\operatorname{span}(e_0,e_1,e_2,e_3),\qquad
S=\operatorname{span}(e_0,e_1).
\]
Then
\[
\operatorname{im}N=R,\quad\ker N=S,\quad
\operatorname{im}N^2=S,\quad\ker N^2=R,\quad S\subset R. \tag{2}
\]
The operators \(N,N^2,N+N^2\) all have image in \(R\) and kill \(S\).
Their ranks are \(4,2,4\). The last rank follows also from
\(N+N^2=N(I+N)\), because \(I+N\) is invertible.

For \(b,c\in\mathbb F_2\), the four operators
\[
U_{b,c}=I+bN+cN^2                                  \tag{3}
\]
are invertible; their inverses are
\[
U_{b,c}^{-1}=I+bN+(b+c)N^2.
\]
Both \(U_{b,c}\) and its inverse fix \(S\) pointwise.
Equations (1)–(3) are actual matrix identities, not a similarity
assumption about arbitrary pencils.

## Two elementary consequences of a rank-tight dyad sum

Suppose
\[
M=\sum_{s\in A}u_s\ell_s,\qquad |A|=\operatorname{rank}M.          \tag{4}
\]
The image of \(M\) is contained in the span of the \(|A|\) columns \(u_s\).
Equality of the dimensions forces that span to equal
\(\operatorname{im}M\). Likewise the row space of \(M\) equals the span
of the \(\ell_s\). Therefore every constituent satisfies
\[
u_s\in\operatorname{im}M,\qquad
\ell_s\vert_{\ker M}=0.                              \tag{5}
\]
This includes zero or repeated factors beforehand: equality in (4)
already forces independence of the constituent columns and rows.

The **rank-tight invertible constituent pairing lemma** is the following:
if \(M\) is invertible on \(V\), then \(|A|=6\), those columns are a
basis, and
\[
\ell_s(M^{-1}u_s)=1 \quad(s\in A).                    \tag{6}
\]
Indeed \(M(M^{-1}u_s)=u_s\), and expressing the left side using (4) in
the independent column basis gives \(\ell_t(M^{-1}u_s)=\mathbf1_{t=s}\).
These arguments are standard image/row-space identities over the
actual field \(\mathbb F_2\).
In ordinary matrix notation the named lemma says
\(v_s^{\mathsf T}M^{-1}u_s=1\) for every constituent of an invertible
six by six matrix represented by exactly six dyads. It does not require
\(u_s=v_s\).

It follows that a single dyad cannot occur in both a rank-tight
decomposition of \(N^2\) and a rank-tight decomposition of any \(U_{b,c}\).
For the former, (2) and (5) give \(u_s\in S\) and
\(\ell_s\vert_R=0\). Since \(U_{b,c}^{-1}\) fixes \(S\),
\(\ell_s(U_{b,c}^{-1}u_s)=0\). For the latter (6) makes that same value one.
We call this the incompatibility of these two rank-tight occurrences.
No identification of the two original input factors is used.

## A nine-term formula has only two possible pure-output counts

Suppose for a contradiction that \(O\) has a formula of length at most
nine. Delete terms whose three-coordinate output is zero; the remaining
length is \(m\le9\), and the formula is still exact. Output masks are
now the seven nonzero three-bit words. The matrices of their seven
nonzero covectors, after (1), are
\[
N^2,\ N,\ N+N^2,\ I,\ I+N^2,\ I+N,\ I+N+N^2,
\]
of ranks
\[
2,4,4,6,6,6,6.                                      \tag{7}
\]
Every nonzero output word evaluates to one on four covectors.
Every slice rank is at most its number of active terms. Summing gives
\[
4m\ge34,
\]
so \(m=9\).

Let \(n_z\) be the multiplicity of the output word \(z\), for
\(z=1,\ldots,7\), with bits in the order (degree \(1\), degree \(3\),
degree \(5\)). Let \(w_q\) be its number of active terms for covector
word \(q\), in that same three-bit order. In particular
\[
n_1+\cdots+n_7=9,\qquad
(w_1,\ldots,w_7)\ge(2,4,4,6,6,6,6).                  \tag{8}
\]
The pure-degree-five word is \(4=(0,0,1)\).
Each other word has a nonzero low-two projection and evaluates to one
on two of the four unit covectors \(4,5,6,7\), whereas word \(4\)
evaluates to one on all four. Thus
\[
w_4+w_5+w_6+w_7=18+2n_4\ge24.
\]
The three nonunit covectors \(1,2,3\) evaluate each nonpure word
exactly twice and word \(4\) zero times. Therefore
\[
w_1+w_2+w_3=2(9-n_4)\ge10.
\]
Together these inequalities give \(n_4=3\) or \(n_4=4\).

### Three pure-degree-five terms are impossible

If \(n_4=3\), the four unit weights sum to 24, hence each equals
its rank six. Writing their four equalities explicitly gives
\[
n_5+n_6+n_7=3,\quad n_1+n_3+n_6=3,\quad
n_2+n_3+n_5=3,\quad n_1+n_2+n_7=3.
\]
The six nonpure multiplicities sum to six. The first equality gives
\(n_1+n_2+n_3=3\). Comparing the other three equalities with this
one yields
\[
n_5=n_1,\qquad n_6=n_2,\qquad n_7=n_3.
\]
Consequently all three nonunit weights are even, sum to twelve,
and exceed the lower bounds \(2,4,4\) by a total of two.
They must therefore be one of
\[
(4,4,4),\qquad(2,6,4),\qquad(2,4,6).                 \tag{9}
\]

In the first case the slices \(N\) and \(N+N^2\) are both rank-tight;
in the second \(N^2\) and \(N+N^2\) are rank-tight; in the third
\(N^2\) and \(N\) are rank-tight. In each case the two selected
nonunit covectors are distinct nonzero functionals on the low-two
output space, hence linearly independent. Every nonpure output
has a nonzero low-two projection and is active on at least one of
these two slices. From (2) and (5), the corresponding dyad consequently
has column in \(R\) and row annihilating \(S\).

Let \(P\) be the sum of the three dyads with output word \(4\).
The identity slice is \(P\) plus the dyads whose nonpure outputs have
high bit one. The latter have image in \(R\) and kill \(S\).
It follows that \(P\) acts as the identity on \(S\), and its induced
map \(V\to V/R\) is the quotient map. Thus \(\operatorname{im}P\)
contains the two-dimensional space \(S\), and its projection to
\(V/R\) has dimension two. Since \(S\subset R\), these contributions
are independent:
\[
\operatorname{rank}P
\ge \dim S+\dim(V/R)=2+2=4.
\]
For example, lift a basis of \(V/R\) through \(P\); these two image
vectors and the basis \(e_0,e_1\) of \(S\) are linearly independent
by first applying the quotient map. But \(P\) is a sum of only three
dyads and has rank at most three. This is the required contradiction.
Equivalently, \(P\vert_S=I\) fixes columns zero and one, while identity
modulo \(R\) fixes rows four and five. The minor on rows and columns
\([0,1,4,5]\) therefore has block form
\(\left[\begin{smallmatrix}I_2&X\\0&I_2\end{smallmatrix}\right]\),
which is invertible for each of the sixteen binary choices of \(X\).
This supplies a direct finite-minor version of the same rank lower bound.

### Four pure-degree-five terms are impossible

If \(n_4=4\), the nonunit weights sum to ten and equal their lower
bounds:
\[
(w_1,w_2,w_3)=(2,4,4).
\]
The projected low-word multiplicities are consequently \(1,3,1\)
for words \(1,2,3\), since their sums obey
\[
(n_1+n_5)+(n_3+n_7)=2,\quad
(n_2+n_6)+(n_3+n_7)=4,\quad
(n_1+n_5)+(n_2+n_6)=4.
\]
In particular the \(N^2\) slice has exactly two active terms and is
rank-tight.

All four unit weights have the same parity. Indeed, modulo two
their differences are low nonunit weights, all even. If their common
parity were odd, each would be at least seven and their sum would
be at least 28. Their actual sum is \(18+2n_4=26\), so they are even.
Since each is at least six, exactly three equal six and one equals
eight. The three six-weight unit slices are rank-tight.

Choose one of the two \(N^2\)-active terms. Its low output projection
is nonzero, so it is active on exactly two of the four unit covectors.
Only one unit slice has weight eight; hence the term is also active
in at least one of the rank-tight unit slices. This contradicts the
rank-tight incompatibility following (6).

Both cases in (8) are impossible. Therefore every ordinary formula
for \(O\) has at least ten terms.

## Explicit ten-term construction

For three-coordinate polynomials, multiplication modulo \(y^3\) is
computed by these five triples, with masks in the actual coefficient
order \(0,1,2\):
\[
(1,1,3),\quad(2,2,6),\quad(3,3,2),\quad
(4,1,4),\quad(1,4,4).
\]
The first three are the two-coefficient Karatsuba products:
if \(p_0=a_0b_0,\ p_1=a_1b_1,\ p_2=(a_0+a_1)(b_0+b_1)\), their
outputs are \(p_0,\ p_0+p_1+p_2,\ p_1\) in degrees \(0,1,2\).
The final two supply \(a_2b_0+a_0b_2\) in degree two. This proves
the five-term identity directly.

Split each six-coordinate input as
\[
A_e=(a_0,a_2,a_4),\quad A_o=(a_1,a_3,a_5),
\qquad B_e=(b_0,b_2,b_4),\quad B_o=(b_1,b_3,b_5).
\]
Then coefficient evaluation, with all degrees below three retained, gives
\[
O(a,b)=A_e B_o+A_o B_e\pmod{y^3}.
\]
Use the written five-term formula separately for these two products and
add their outputs. This constructs ten terms; it assumes no additivity
of lower bounds.
Their actual six-bit input masks and three-bit output masks are
\[
\begin{split}
&(1,2,3),(4,8,6),(5,10,2),(16,2,4),(1,32,4),\\
&(2,1,3),(8,4,6),(10,5,2),(32,1,4),(2,16,4).
\end{split}
\]
The companion witness and read-only verifier check every one of the
108 actual coefficient equations and all 4,096 pairs of six-bit inputs.
This is a construction for the odd-output tensor \(O\), not a
ten-term construction for the full residual or for \(T_7(2)\).

## Full-residual support and common-formula specialization

Project the outputs of any exact full-residual formula onto coordinates
\(1,3,5\), and discard terms with zero projected output. This gives an
exact ordinary formula for \(O\). The proved lower bound shows that at
least ten original terms have nonzero odd output. This applies for every
natural original length, with independent first/second factors, arbitrary
outputs, and zero or repeated terms.

The same projection of a normalized seventeen-slot \(T_7(2)\) formula
has its two canonical outputs equal to mask 64; their odd projection
is zero. Its fifteen tails are an actual full-residual formula.
Thus at least ten of those same tails have one of output bits
\(1,3,5\) true. On fifteen tails this is exactly the disjunction of
these three existing primaries over every six-tail subset. An exactly
defined odd-output OR flag can be used instead.

This conclusion does not change any primaries or earlier auxiliaries.
It therefore holds on the same final normalized formula as all nine
earlier packet scopes, including the unchanged sixty small-output flags,
their union, low/high input caps, and input unions. It can also be
combined with the separately proved
[alternating trigger bound eleven](../alternating_output_coupling/proof.md):
the unconditional ten bound makes that proof's conditional ten bound
redundant, while its seven-trigger hypothesis still implies eleven.
Concrete formal and literal bindings are separate requirements before
using a new packet.

This exact rank ten concerns only \(O\). It strengthens a necessary
support property but does not alone decide whether full \(T_7(2)\)
has ordinary rank seventeen or eighteen.

