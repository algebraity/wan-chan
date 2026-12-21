# Input union support from the actual normalized T₇(2) contractions

Let \(A=\mathbb F_2[x]/(x^7)\) and
\(H=\operatorname{span}(1,x,\ldots,x^5)\). The residual tensor is the
actual product

\[
R:H\times H\longrightarrow A,\qquad
R(i,j,k)=[i+j=k]\quad(0\le i,j\le5,\ 0\le k\le6).
\]

Its output has seven coordinates and retains degree six.
An ordinary exact residual formula of arbitrary length r is

\[
R(a,b)=\sum_{s=0}^{r-1}\alpha_s(a)\beta_s(b)c_s,
\]

with independently chosen six-coordinate input forms and arbitrary
seven-coordinate outputs. Zero and repeated factors are allowed.
No minimality, equality of the input families, or outside rank
bound is assumed.

In each input family separately, at least nine terms have a nonzero
restriction to \(\operatorname{span}(1,x)\), and at least eleven
have a nonzero restriction to \(\operatorname{span}(1,x,x^2)\).
For the fifteen normalized tails these are direct OR conditions
on existing primary input bits. No parity-query auxiliaries are
introduced.

## The seven actual inverse minors

For each binary mask q from one through seven, let \(a(q)\in H\)
be the vector with those actual coefficient bits. Fixing the first
input to \(a(q)\) gives the seven by six matrix

\[
M_q(k,j)=
\begin{cases}
\operatorname{bit}_{k-j}(q),&0\le k-j\le5,\\
0,&\text{otherwise},
\end{cases}
\quad 0\le k\le6,\quad0\le j\le5.
\]

The actual output row k equal to six is part of this matrix.
[certificate.json](certificate.json) retains the following original
inverse-minor records from the unchanged
[normalized residual certificate](../normalized_residual_support/certificate.json):

| Actual input q | Output rows | Other-input columns | Inverse columns as binary masks | Support lower bound |
| --- | --- | --- | --- | --- |
| 1 | 0,1,2,3,4,5 | 0,1,2,3,4,5 | 1,2,4,8,16,32 | 6 |
| 2 | 1,2,3,4,5,6 | 0,1,2,3,4,5 | 1,2,4,8,16,32 | 6 |
| 3 | 0,1,2,3,4,5 | 0,1,2,3,4,5 | 63,62,60,56,48,32 | 6 |
| 4 | 2,3,4,5,6 | 0,1,2,3,4 | 1,2,4,8,16 | 5 |
| 5 | 0,1,2,3,4,5 | 0,1,2,3,4,5 | 21,42,20,40,16,32 | 6 |
| 6 | 1,2,3,4,5,6 | 0,1,2,3,4,5 | 63,62,60,56,48,32 | 6 |
| 7 | 0,1,2,3,4,5 | 0,1,2,3,4,5 | 27,54,44,24,48,32 | 6 |

The original certificate has SHA-256
010942b19bcca92155696f50019203fa159c598d0d65846355b85e1c985888c8.
For a declared bound n, each record gives an actual n by n minor B
and an actual inverse N with \(BN=NB=I_n\). Thus its lower bound
is a matrix rank lower bound in the genuine six by six by seven
tensor. The bound five for q equal to four uses the actual degree-six
row and must not be replaced by the rank of a six-output truncation.

The ordinary coefficient equations give

\[
M_q=\sum_s\alpha_s(a(q))c_s\beta_s^{\mathsf T}.
\]

If \(S_q^\alpha=\{s:\alpha_s(a(q))=1\}\), the matrix factors through
the coordinate space with basis indexed by \(S_q^\alpha\). Therefore

\[
\operatorname{rank}M_q\le|S_q^\alpha|.
\]

An invertible n by n minor implies \(|S_q^\alpha|\ge n\).
Commutativity of the actual product gives the same bound for the
second independent family, by exchanging the whole first and second
families as a proof device. The original formula is not altered.
Zero or repeated second factors and outputs do not affect this
rank-through-active-indices argument.

These are exactly the certified residual-support inequalities,
specialized to actual masks one through seven. In the existing Lean
interface they are ResidualSupportPacket.all_counts, using
Query.first or Query.second with Fin63 index q minus one.
The corresponding thresholds are

\[
(L_1,L_2,L_3,L_4,L_5,L_6,L_7)=(6,6,6,5,6,6,6).
\]

## Two-coordinate pointwise counting and support nine

Write a first input form's binary mask as \(w_s\in\mathbb F_2^6\).
For q equal to one, two or three its evaluation is the parity
\(q\cdot w_s\) on bits zero and one.

For any pair of bits \((b_0,b_1)\), the three evaluations are
\(b_0,b_1,b_0+b_1\). If both bits vanish, none is one.
Otherwise exactly two of the three are one. Hence

\[
\sum_{q=1}^{3}[q\cdot w_s=1]
=2[b_0\lor b_1=1].
\]

This identity holds for all 64 six-coordinate words, including zero
and every choice of the higher four bits. Summing it over the same
summand positions and exchanging the finite sums gives

\[
\sum_{q=1}^{3}|S_q^\alpha|
=2\,\#\{s:(w_s)_0=1\text{ or }(w_s)_1=1\}.
\]

The left side is at least \(6+6+6=18\). Thus the cardinality on the
right is at least nine.

Apply the identical pointwise identity and the second-family support
inequalities to prove the same lower bound nine for the second
input family. The two counts concern their own independent input
words; no equality or common active set is asserted.

## Three-coordinate pointwise counting and support eleven

For masks q from one through seven, the evaluations are all nonzero
three-coordinate linear functionals applied to
\(b=((w_s)_0,(w_s)_1,(w_s)_2)\).
If b is zero, every evaluation is zero. If b is nonzero, choose an
index i with \(b_i=1\). Translation of the eight coordinate masks
by the i-th basis vector toggles their evaluations in pairs.
Exactly four of those eight evaluations are one. The zero mask
evaluates to zero, so all four occur among q from one through seven.
Consequently

\[
\sum_{q=1}^{7}[q\cdot w_s=1]
=4[(w_s)_0\lor(w_s)_1\lor(w_s)_2=1].
\]

This holds for all 64 six-coordinate words and does not require
that the input form or output be nonzero. Summing over the same
summands gives

\[
41=6+6+6+5+6+6+6
\le4\,\#\{s:(w_s)_0\lor(w_s)_1\lor(w_s)_2=1\}.
\]

Ten times four is only forty. The integer cardinality is therefore
at least eleven. The identical argument applies separately to the
second family. Both conclusions use only the seven existing actual
contraction lower bounds.

## The exact fifteen tails of the same normalized formula

The [bilateral canonical formula](../bilateral_socle_normalization/proof.md)
has prefix triples \((64,1,64)\) and \((1,64,64)\).
Each fixed triple vanishes on \(H\times H\), so the fifteen tails
at full slots two through sixteen give an exact formula for R.
Each tail input's top coordinate is already zero, and its six
remaining primary bits represent its actual residual input form.

Apply both union bounds directly to those fifteen triples. The
canonical prefixes are not included in either new support count.
Thus at least nine of the fifteen first tails have bit zero or one
true and at least eleven have one of bits zero, one and two true;
the same two conclusions hold for the fifteen second tails.

These predicates are ORs of existing primary bits. The parity
evaluations in the proof are mathematical values determined by
those words. They are not independently chosen Boolean variables
and require no query gates, query flags or new assignments.

## Exact positive clause scope

For a tail input family w put

\[
U_2(s)=w_{s,0}\lor w_{s,1},\qquad
U_3(s)=w_{s,0}\lor w_{s,1}\lor w_{s,2}.
\]

A count of at least nine true \(U_2\) values among fifteen tails
is equivalent to every seven-tail subset containing a true value:
at most six values are false, and any seven false values would
form a violated subset. Expanding the union inside each clause
gives fourteen positive primary literals.

Likewise at least eleven true \(U_3\) values is equivalent to
every five-tail subset containing a true value, and its expansion
has fifteen positive primary literals. Conversely, if each such
subset clause holds, there cannot be seven false \(U_2\) values
or five false \(U_3\) values, proving the respective cardinalities.

Use the first input family u, then the second family v.
Within each family, first emit the two-bit union block over every
lexicographic increasing seven-tail subset, then the three-bit
union block over every lexicographic increasing five-tail subset.
Within a clause, use increasing tail index followed by increasing
bit index. The exact scope is

\[
2\left(\binom{15}{7}+\binom{15}{5}\right)
=2(6,435+3,003)=18,876\text{ clauses},
\]

\[
2(6,435\cdot14+3,003\cdot15)=270,270
\text{ positive literals}.
\]

There are zero new variables, zero new gates and zero new flags.

The existing primary allocator numbers the first seven-coordinate
family with offset one and the second with offset 120, using
stride seven per full term. For tail s and low bit i the literal is

\[
\operatorname{inputLiteral}(u,s,i)=1+7(s+2)+i,\qquad
\operatorname{inputLiteral}(v,s,i)=120+7(s+2)+i.
\]

Here s is from zero through fourteen and i is from zero through
one or two according to the block. The full slot is always
s plus two. The variable ceiling remains 12,352.
[certificate.json](certificate.json) records this complete scope,
and [verify.py](verify.py) reconstructs every literal in that
specified order. Binding a later executable emitter to this scope
is separate from the mathematical proof.

The concrete candidate generator is
[input_flag_unions.py](../../../code/T_7_2/input_flag_unions.py),
with source SHA-256
4c27bc80546eba7e702625dfc6e0bc1a573475dcddb08791456aa3b20413be68.
The exact nine-field mathematical payload for the stated literal
scope has canonical SHA-256
936bad54d7a1a2e6c5909aafedf052a84a83e3b14c348b7334bbc3e1027a37c3.
The read-only verifier checks that payload and optionally compares an
actual candidate without changing it. This numeric binding supplies
no solver approval or substitute for the joint formal theorem.

## Same-formula extension retaining all eight earlier packets

For any one normalized exact formula, the two support proofs apply
to its already fixed input words. All new subset clauses are
therefore true on that exact same complete assignment.
No input word, output, comparator, coefficient state or flag changes.

In particular retain the same baseline coefficient circuit, bilateral
shape and first-tail comparators, projected-output support, all
nineteen monomial bounds, input caps four through seven, all
unchanged sixty small-output XOR flags and their equations, input
caps eight through 63, the four-flag output-union clauses, and
[low input caps one through three](../residual_low_input_caps/proof.md).
The new input OR clauses neither create another evaluation assignment
nor replace any output or input-support predicate from those packets.

For an unrestricted ordinary exact formula of length \(r\le17\),
including r equal to zero, use the established zero-padding to
seventeen and bilateral existence normalization. Use its one common
permutation of full tail triples and assign every earlier state and
the same sixty output flags on that one final formula. All preceding
necessary conditions and the four new input-union blocks hold there,
which constructs the complete joint assignment.
Conversely, an assignment satisfying the augmented packet still
satisfies the original coefficient circuit, whose soundness recovers
a seventeen-term exact ordinary formula with independent factors.
The ordinary bound existence equivalence and genuine quotient
semantics are thus preserved.

The read-only verifier checks all seven actual minor matrices and
both inverse orders, all 64 word parity identities, both bound sums,
and the complete ordered positive subset scope. Native witness
checks are reproducible evidence; the actual joint Lean endpoint
and independent executable literal bindings remain required before
this packet can be used in the production search.
