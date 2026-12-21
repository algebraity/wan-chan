# Alternating output slices couple equal inputs to output support

This result concerns the actual residual tensor
\[
R:\mathbb F_2^6\times\mathbb F_2^6\longrightarrow\mathbb F_2^7,
\qquad R(a,b)_k=\sum_{\substack{0\le i,j<6\\i+j=k}}a_i b_j
\quad(0\le k<7).
\]
The condition \(i+j=k\) is equality of natural numbers. Degree six is
retained; degrees at least seven are discarded.

Let \(r\) be any natural number and suppose that
\[
R(a,b)=\sum_{s<r}\alpha_s(a)\beta_s(b)c_s                 \tag{1}
\]
for all inputs. The two families of linear forms are independently chosen;
the outputs \(c_s\in\mathbb F_2^7\) are arbitrary. Zero forms, zero outputs,
repeated terms, and nonminimal formulas are allowed. No lower bound on the
rank of the full tensor is a premise.

Put \(z_s=(c_{s,1},c_{s,3},c_{s,5})\). Let \(U\) be the number of indices
with \(z_s\ne0\). For the seven actual output covectors in the following
table, define
\[
S_q=\{s:q(c_s)=1\},\qquad
G_q\ \Longleftrightarrow\
\exists s\in S_q,\ \alpha_s=\beta_s.                    \tag{2}
\]
Equality in (2) means equality of all six actual input coefficients.

| Seven-bit covector mask \(q\) | Selected actual output coordinates | Rank \(n_q\) |
| --- | --- | --- |
| 2 | 1 | 2 |
| 8 | 3 | 4 |
| 10 | 1, 3 | 4 |
| 32 | 5 | 6 |
| 34 | 1, 5 | 6 |
| 40 | 3, 5 | 6 |
| 42 | 1, 3, 5 | 6 |

The conclusions are
\[
|S_q|\ge n_q+\mathbf 1_{G_q},                          \tag{3}
\]
and
\[
U\ge9;\qquad
(\exists q,\ G_q)\Longrightarrow U\ge10;\qquad
(\forall q,\ G_q)\Longrightarrow U\ge11.                \tag{4}
\]
The middle hypothesis is equivalent to the existence of an equal-input
term with at least one of output coordinates 1, 3 or 5 nonzero. The final
hypothesis is equivalent to the odd output vectors of equal-input terms
spanning \(\mathbb F_2^3\).

## Actual alternating slices and their exact ranks

Contract (1) by \(q\). In the standard six-coordinate input bases its
matrix is
\[
K_q(i,j)=
\begin{cases}
\operatorname{bit}_{i+j}(q),&i+j<7,\\
0,&i+j\ge7.
\end{cases}                                           \tag{5}
\]
For the seven covectors above every even-index coefficient is zero.
Thus \(K_q\) is symmetric and \(K_q(i,i)=0\). Pairing the terms indexed by
\((i,j)\) and \((j,i)\), and using characteristic two, proves
\[
a^{\mathsf T}K_q a=0\quad\hbox{for every }a\in\mathbb F_2^6.       \tag{6}
\]
This is an alternating bilinear form, even though the summands in (1)
need not have equal input forms.

Let \(e\in\{1,3,5\}\) be the highest nonzero index of \(q\). Every row
with index above \(e\) is zero. The minor on rows and columns
\(0,\ldots,e\), with its columns reversed, is upper triangular with
diagonal one: its \((i,j)\) entry is the coefficient at \(i+e-j\),
which is zero when \(i>j\), and one when \(i=j\).
Consequently \(K_q\) has rank exactly \(e+1=n_q\).

The companion certificate retains the seven actual inverse minors from
the [full residual minor certificate](../normalized_residual_support/certificate.json).
Both inverse orders are checked against (5), rather than against a
different tensor. It also records all actual diagonal values and the
eight three-bit output patterns. The read-only verifier checks the
minors, zero rows outside the stated rank, and (6) on all 64 inputs.
The triangular argument above explains their rank and alternating
meaning without using a numerical rank calculation as a premise.

## An alternating matrix cannot have a rank-tight equal-factor term

We prove a general fact over \(\mathbb F_2\). Suppose an alternating
matrix \(K\) of rank \(n\) has a decomposition
\[
K=\sum_{s\in S} u_s v_s^{\mathsf T},\qquad m=|S|.
\]
Every column of \(K\) belongs to the span of the \(u_s\), so
\[
n\le\dim\operatorname{span}\{u_s:s\in S\}\le m.           \tag{7}
\]
If \(m=n\), all the \(u_s\) are linearly independent. In that case
the map
\[
a\longmapsto(u_s^{\mathsf T}a)_{s\in S}
\]
is surjective: its matrix is the transpose of the matrix with independent
columns \(u_s\), and hence has row rank \(m\). Equivalently, extend the
independent linear functionals to a dual basis and choose any prescribed
values on them.

Assume that an index \(s_0\in S\) satisfies \(u_{s_0}=v_{s_0}\).
Choose \(a\) with \(u_{s_0}^{\mathsf T}a=1\) and
\(u_s^{\mathsf T}a=0\) for all other \(s\in S\). Then
\[
a^{\mathsf T}Ka
=\sum_{s\in S}(u_s^{\mathsf T}a)(v_s^{\mathsf T}a)
=(u_{s_0}^{\mathsf T}a)^2=1,
\]
contrary to alternation. Thus \(m=n\) is impossible in the presence of
such an index, and (7) gives \(m\ge n+1\).

This argument does not require nonzero factors beforehand. In the
rank-tight case their independence already forbids a zero \(u_s\).
If \(m=n=0\), the index set is empty and there is no trigger. The general
statement therefore also covers rank zero and empty decompositions.

In the contracted formula (1), terms with \(q(c_s)=0\) vanish and every
other coefficient equals one. Hence its decomposition of \(K_q\) is
exactly
\[
K_q=\sum_{s\in S_q}\alpha_s\beta_s^{\mathsf T}.           \tag{8}
\]
The ordinary rank bound applied to (8) gives \(|S_q|\ge n_q\).
The rank-tight exclusion just proved gives the additional one whenever
\(G_q\) holds. This proves (3), for all natural \(r\), without identifying
the independent input families globally.

## Count the seven queries on the same terms

The queries in the table are precisely all seven nonzero linear
functionals on the three actual odd output coordinates. Every nonzero
three-bit vector has value one on exactly four of those functionals.
For example, translation of the dual space by a functional taking
value one on that vector pairs its zero and one fibers; the zero
functional contributes nothing. A zero vector has value zero on all
seven. Therefore, by counting the same pairs \((s,q)\) in two orders,
\[
\sum_q |S_q|=4U.                                      \tag{9}
\]
The seven ranks sum to
\[
2+4+4+6+6+6+6=34.
\]
If \(T\) is the number of true predicates \(G_q\), summing (3) and
using (9) gives
\[
4U\ge34+T.                                            \tag{10}
\]
In particular \(4U\ge34\), so \(U\ge9\).

If any \(G_q\) is true, choose its equal-input term \(s\).
The vector \(z_s\) is nonzero, because its evaluation at that \(q\)
is one. It evaluates to one on four of the queries, and the same term
witnesses all four corresponding predicates \(G_q\). Thus \(T\ge4\),
so (10) gives \(4U\ge38\) and \(U\ge10\).
Conversely, any equal-input term with \(z_s\ne0\) triggers four queries,
which proves the stated equivalence for the middle hypothesis.

If all seven predicates hold then \(T=7\); (10) gives \(4U\ge41\),
so \(U\ge11\).
For completeness, let \(W\) be the span of the \(z_s\) from equal-input
terms. A query has no trigger precisely when it annihilates every
generator of \(W\), hence annihilates \(W\). All seven triggers hold
precisely when the annihilator contains no nonzero functional.
Nondegeneracy of the three-coordinate dot product makes this equivalent
to \(W=\mathbb F_2^3\). The third bound can therefore also be used with
three linearly independent odd outputs of equal-input terms. No
independence test is needed when its hypothesis is stated directly as
the seven exact triggers.

## Fifteen normalized tails and the same-formula extension

In the [bilateral canonical shape](../bilateral_socle_normalization/proof.md)
the two fixed terms are \((64,1,64)\) and \((1,64,64)\).
Each vanishes on the six-coordinate residual inputs; their outputs
also have zero odd coordinates. The other fifteen terms are an exact
formula (1), as established by
[normalized_residual](../../../lean/T_7_2/normalized_residual_support/Core.lean).
The equality \(\alpha_s=\beta_s\) is equality of their six residual
coefficients, equivalently equality of the actual low-six input words
in this shape. Neither input family is sorted independently.

Define, on this one final normalized formula,
\[
Y_s=c_{s,1}\lor c_{s,3}\lor c_{s,5},\qquad
g_q=\bigvee_{s<15}\bigl[(\alpha_s=\beta_s)\land q(c_s)\bigr],
\qquad H=\bigvee_q g_q .
\]
Here the Boolean value \(q(c_s)\) is the parity of the actual coordinates
listed in the table. These are exact truth values; they are not
independently chosen query flags. Equation (4) says that at least nine
\(Y_s\) are true, that \(H\) implies at least ten, and that the conjunction
of all seven \(g_q\) implies at least eleven.

For fifteen tails, the cardinalities are equivalently the following
clauses:

* every seven-tail subset has a true \(Y_s\);
* every six-tail subset satisfies \(\neg H\lor\bigvee Y_s\);
* every five-tail subset satisfies \(\bigvee_q\neg g_q\lor\bigvee Y_s\).

Indeed at least \(L\) true values is equivalent to a positive disjunction
on every subset of size \(16-L\): a false subset of that size exists
exactly when fewer than \(L\) values are true. A \(Y_s\) disjunction can
either use an exactly defined OR flag or expand directly to its three
existing output primaries. Equality tests and parity evaluations, if
encoded with auxiliary gates, must have the exact meanings displayed
above.

All new values are obtained from the existing final primaries. Assigning
them to these truth values leaves every primary bit and every existing
auxiliary value unchanged. In particular it retains the baseline
coefficient gates, bilateral shape, common-tail comparator, projected
output support, monomial support, masks 4–7 input caps, the four small
output queries and their sixty actual XOR flags, high input caps, output
flag union, low input caps, and the low-two/low-three input unions.
Those are the nine previously applied packet scopes. The new clauses
hold on that same formula, with the same existing sixty output flags.
An existence normalization can first choose its common final formula
and then construct all old and new extensions there.

This result supplies necessary coupled constraints. It does not alone
exclude every fifteen-term residual formula or certify a new tensor
rank boundary. Concrete gate/literal bindings and a joint formal
endpoint are separate requirements for a production encoding.
