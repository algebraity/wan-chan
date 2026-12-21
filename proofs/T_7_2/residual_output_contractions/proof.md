# Residual output contractions and the union of four existing flags

Let \(A=\mathbb F_2[x]/(x^7)\) and
\(H=\operatorname{span}(1,x,\ldots,x^5)\). The tensor considered here is
the actual restricted multiplication

\[
R:H\times H\longrightarrow A,\qquad
R(i,j,k)=[i+j=k]\quad(0\le i,j\le5,\ 0\le k\le6).
\]

In particular, degree six is retained. An ordinary formula of arbitrary
length r is

\[
R(a,b)=\sum_{s=0}^{r-1}\alpha_s(a)\beta_s(b)c_s,
\]

where the two six-coordinate linear input factors are independent and each
output has seven coordinates. Zero factors, zero outputs and repeated
terms are permitted. No minimality or external rank bound is assumed.

For the four actual output covectors in the fixed order
\(Q=(65,72,80,96)\), every such exact formula satisfies

\[
\#\{s:\text{some }Q_j(c_s)=1\}\ge11.
\]

For the fifteen tails of a seventeen-slot formula in the
[bilateral canonical shape](../bilateral_socle_normalization/proof.md),
this becomes a necessary condition on the four output flags already
present in the small-output packet. It requires no additional variables.

## Actual matrix witnesses and the complete rank table

A seven-bit integer q denotes the covector with coordinates
\(q_k=\operatorname{bit}_k(q)\). Its actual residual contraction is the
six by six matrix

\[
K_q(i,j)=
\begin{cases}
q_{i+j},&i+j\le6,\\
0,&i+j>6.
\end{cases}
\]

[certificate.json](certificate.json) contains all 127 nonzero q in
increasing order. Each row retains an actual inverse-minor witness from
the unchanged
[original residual certificate](../normalized_residual_support/certificate.json),
whose SHA-256 is
010942b19bcca92155696f50019203fa159c598d0d65846355b85e1c985888c8.
The copied minor records retain their original row and column indices
and inverse-column bit convention. If the declared rank is n, the
record gives an n by n submatrix M and an actual matrix N satisfying
\(MN=NM=I_n\). Thus \(\operatorname{rank}K_q\ge n\).

For completeness, each record also includes \(6-n\) independent
six-coordinate kernel vectors. Their actual matrix equations
\(K_q z=0\) are checked, and independence is checked by enumerating their
binary linear combinations and obtaining exactly \(2^{6-n}\) distinct
vectors. Rank-nullity then gives \(\operatorname{rank}K_q\le n\).
The two bounds certify the exact rank without treating a numerical
rank routine as a premise.

The same ranks have the closed expression derived in the
[residual Schur-complement proof](../normalized_residual_support/proof_rendered.md).
If e is the highest set-bit index, then

\[
\operatorname{rank}K_q=
\begin{cases}
e+1,&e\le5,\\
5+\delta(q),&e=6,
\end{cases}
\quad
\delta(q)=q_0+q_3+q_4+q_5+q_4q_5+q_2q_5\in\mathbb F_2.
\]

When e is at most five, the leading anti-triangular minor is invertible
and the later rows vanish. When \(q_6=1\), the minor on indices one
through five is invertible; clearing its off-diagonal block leaves the
scalar \(\delta(q)\). The actual inverse and kernel witnesses separately
check both cases.

| Exact rank | Number of nonzero queries |
| --- | --- |
| 1 | 1 |
| 2 | 2 |
| 3 | 4 |
| 4 | 8 |
| 5 | 48 |
| 6 | 64 |

The monomial query 32 and the existing small-output queries
65, 72, 80 and 96 account for five of the rank-six queries.
The remaining 59 rank-six queries are

    33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,
    50,51,52,53,54,55,56,57,58,59,60,61,62,63,
    67,69,71,74,76,78,82,84,86,89,91,93,95,
    98,101,103,105,107,108,110,112,114,117,119,121,123,124,126.

Every one of these has a full six by six inverse in the certificate and
therefore output support at least six. These individual necessary
conditions are mathematically available; the compact clause scope below
uses only the four existing flags.

## Ordinary support from a contraction

Contracting the coefficient equations of the exact formula gives

\[
K_q=\sum_{s=0}^{r-1}q(c_s)\alpha_s\beta_s^{\mathsf T}.
\]

Let \(I_q=\{s:q(c_s)=1\}\). The displayed matrix factors through the
coordinate space \(\mathbb F_2^{I_q}\): its columns lie in the span of
the first vectors indexed by \(I_q\). Consequently

\[
\operatorname{rank}K_q\le |I_q|.
\]

Combining this inequality with an invertible n by n minor proves
\(|I_q|\ge n\). The proof uses the actual independent first and second
factors; it imposes no equality between them. Zero factors can contribute
nothing and do not invalidate the rank bound, while repeated terms
remain separate summand indices.

## The fifteen combinations and their rank sum

For every nonzero four-bit h define

\[
q(h)=\sum_{j=0}^3h_jQ_j\in\mathbb F_2^7.
\]

The sum is actual bitwise XOR. The four covectors have distinct
non-top coordinates zero, three, four and five, so they are linearly
independent and each q(h) below is a nonzero actual covector.

| Four-bit h | Actual q(h) | Exact residual rank |
| --- | --- | --- |
| 1 | 65 | 6 |
| 2 | 72 | 6 |
| 3 | 9 | 4 |
| 4 | 80 | 6 |
| 5 | 17 | 5 |
| 6 | 24 | 5 |
| 7 | 89 | 6 |
| 8 | 96 | 6 |
| 9 | 33 | 6 |
| 10 | 40 | 6 |
| 11 | 105 | 6 |
| 12 | 48 | 6 |
| 13 | 113 | 5 |
| 14 | 120 | 5 |
| 15 | 57 | 6 |

Every entry points to its unchanged actual inverse minor in the complete
certificate. The sum of these fifteen lower bounds is
\(10\cdot6+4\cdot5+4=84\).

For each summand s put

\[
e_s=(Q_0(c_s),Q_1(c_s),Q_2(c_s),Q_3(c_s))\in\mathbb F_2^4.
\]

Linearity gives \(q(h)(c_s)=h\cdot e_s\).
If \(e_s=0\), all fifteen evaluations are zero.
If \(e_s\ne0\), choose an index j with \((e_s)_j=1\).
Translation \(h\mapsto h+e_j\) pairs the sixteen four-coordinate h
values and toggles \(h\cdot e_s\). Exactly eight values evaluate to one.
The zero h evaluates to zero, so all eight belong to the fifteen
nonzero h. Double-counting the finite pairs \((h,s)\) therefore gives

\[
\sum_{h=1}^{15}\#\{s:q(h)(c_s)=1\}
=8\,\#\{s:e_s\ne0\}.
\]

Each term on the left is at least the corresponding actual rank. Thus

\[
84\le8\,\#\{s:e_s\ne0\}.
\]

The cardinality is an integer, and ten times eight is only 80.
It is therefore at least eleven. This argument covers every formula
length r, including zero: an exact formula of a shorter length would
contradict the same necessary inequality. It neither removes repeated
terms nor assumes that any output is nonzero.

## The same fifteen residual positions and the existing flags

In the normalized seventeen-slot T₇ formula the two fixed terms are
\((64,1,64)\) and \((1,64,64)\). The fifteen tails at full slots
two through sixteen have nonzero input masks below 64. Restriction to
the actual six-dimensional input space H annihilates the appropriate
factor of each fixed term, so precisely these fifteen full tail triples
give an exact formula for R. This is the same-formula residual theorem
from the bilateral normalization.

For a tail index \(s\in\{0,\ldots,14\}\), its output c is the original
seven-coordinate output at full slot \(s+2\). The four existing small
output XOR equations fix the flags as

\[
f_{0,s}=c_0+c_6,\quad
f_{1,s}=c_3+c_6,\quad
f_{2,s}=c_4+c_6,\quad
f_{3,s}=c_5+c_6.
\]

Field addition here is Boolean XOR. These are exactly
\(Q_j(c)\), in the required order, so the preceding bound applies to
the union of these actual existing flags. It does not merely apply to
some new choice of evaluation flags.

In particular, any normalized exact primary assignment with its existing
small-output XOR states already fixed has at least eleven tails on which
one of its four flags is true. No primary bit, flag, comparator, coefficient
gate, input-cap state or other earlier auxiliary assignment is changed.

## Exact clause scope and joint extension

At least eleven of fifteen tails are active in the union exactly when
at most four tails have all four flags false. Equivalently every
five-element tail subset S satisfies the single positive clause

\[
\bigvee_{s\in S}\ \bigvee_{j=0}^{3}f_{j,s}.
\]

If five tails were inactive their clause would be false. Conversely,
every five-element subset contains an active tail when at most four
are inactive. There are \(\binom{15}{5}=3,003\) such clauses and each
contains twenty distinct positive flag literals: 60,060 literals in
total, zero new variables and zero new XOR gates.

The concrete scope is exactly that of
[output_union.py](../../../code/T_7_2/output_union.py), with preserved
source SHA-256
145cd05a707794c746ac668c07c6e4cf0e78b0906eaf54bdc1dcaa7f97641b24.
For j from zero through three and tail s from zero through fourteen,
the existing flag is variable \(12293+15j+s\).
Subsets S appear in lexicographic increasing-tail order; within each
clause the tail index is outermost and the query index j is innermost.
The existing variable ceiling is 12,352 and remains 12,352.
The canonical nine-field mathematical payload for this exact emitted
scope has SHA-256
78d92a666eb0ec8711800e33857583d0c970105df39a8f0080d8ab3f8682575c.
The payload fields and serialization are checked by the read-only
verifier, separately from the matrix and counting argument.

For the unrestricted ordinary bound, begin with any exact formula of
length \(r\le17\), including r equal to zero, and zero-pad it to
seventeen. Apply the established bilateral normalization and the one
common permutation of complete tail triples. In that same final formula
assign the original coefficient and comparator states and the four
small-output XOR flags exactly as in the preceding packets.
The projected-output support, all nineteen monomial support conditions,
input caps four through seven, and the additional input caps eight
through 63 all hold on that same exact normalized formula. Retain all
their assignments and clauses, including the high input caps packet.
The argument above proves that its already fixed flags satisfy every
new five-tail clause. Appending the new clauses thus extends the same
complete assignment without changing any variable.

Conversely an assignment satisfying the augmented joint packet still
satisfies the original coefficient circuit. Circuit soundness recovers
an exact independent-factor seventeen-term ordinary formula. The new
packet therefore preserves the existence equivalence for the ordinary
bound at most seventeen once combined with the established baseline
and normalization equivalence. The genuine quotient interpretation is
the actual T₇ interpretation inherited from that baseline.

[verify.py](verify.py) is a read-only witness checker: it checks actual
matrices, both inverse orders, independent kernel witnesses, all fifteen
combination addresses, all sixteen evaluation patterns, all 128 output
words and the exact emitted clause scope. Such native checks reproduce
the finite witnesses. Concrete Lean verification and independent literal
bindings remain necessary before this clause packet is used as a
certified solver restriction. This result makes no new exact-rank claim.
