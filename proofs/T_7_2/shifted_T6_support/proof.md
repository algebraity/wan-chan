# Shifted T₆ restrictions give two radical-output support bounds

Let \(A=\mathbb F_2[x]/(x^7)\), with actual coordinates \(a_0,\ldots,a_6\).
An ordinary formula consists of independent linear forms
\(\alpha_s,\beta_s:A\to\mathbb F_2\) and arbitrary output vectors \(c_s\), and
is exact when

\[
ab=\sum_{s=0}^{r-1}\alpha_s(a)\beta_s(b)c_s
\]

for every pair of inputs. Zero or repeated factors are permitted. No
minimality, symmetric-factor condition or externally certified rank
bound is assumed.

For every such formula, each of the following supports has cardinality at
least thirteen:

\[
\begin{aligned}
S_L={}&\{s:\alpha_s|_{\operatorname{span}(x,\ldots,x^6)}\ne0,\quad
          \beta_s|_{\operatorname{span}(1,\ldots,x^5)}\ne0,\quad
          (c_s(1),\ldots,c_s(6))\ne0\},\\
S_R={}&\{s:\alpha_s|_{\operatorname{span}(1,\ldots,x^5)}\ne0,\quad
          \beta_s|_{\operatorname{span}(x,\ldots,x^6)}\ne0,\quad
          (c_s(1),\ldots,c_s(6))\ne0\}.
\end{aligned}
\]

Here a restriction is nonzero precisely when at least one of its displayed
actual monomial coordinates is nonzero. The conclusion uses the closed
[T₆ ordinary lower-thirteen theorem](../../../lean/T_6_2/ker_a2_exclusion_packet/Exclusions.lean),
whose exact name is
TanukiT62.KerA2Exclusions.ordinary_length_at_least_thirteen.
That theorem has no external NoThirteen hypothesis.

## The two exact projected tensors

Let \(B=\mathbb F_2[x]/(x^6)\), and write its elements in six monomial
coordinates. Define the linear maps

\[
\begin{aligned}
I(a)&=\sum_{i=0}^5 a_i x^i\in A,\\
J(a)&=\sum_{i=0}^5 a_i x^{i+1}\in A,\\
Q(c)&=\sum_{k=0}^5 c_{k+1}x^k\in B.
\end{aligned}
\]

The map \(I\) is a linear inclusion and \(J=xI\). They are not asserted to
be algebra homomorphisms. The actual coefficient identity is

\[
Q(J(a)I(b))=ab\text{ in }B.
\]

Indeed, the coefficient of \(x^k\) on the left is the coefficient of
\(x^{k+1}\) in \(J(a)I(b)\), namely
\(\sum_{i+j=k}a_i b_j\), for every \(0\le k\le5\). Products of degree at
least seven disappear in \(A\), exactly matching the omitted degrees at
least six in \(B\) after division by \(x\). At the tensor-entry level,

\[
T_7(i+1,j,k+1)=[i+1+j=k+1]=[i+j=k]=T_6(i,j,k)
\]

for all actual indices \(0\le i,j,k<6\). This is ordinary integer addition
and equality; it uses no wrapped finite-index addition. By the same
coefficient calculation,
\(Q(I(a)J(b))=ab\) in \(B\).

Apply \(J,I,Q\) to an arbitrary exact ordinary formula. The resulting
T₆ formula has factors

\[
\alpha_s\circ J,\qquad \beta_s\circ I,\qquad Q(c_s).
\]

Delete every term for which any of these three factors is zero. A deleted
term is identically zero, so the remaining formula is still exact. Enumerate
the retained set with its original independent factors. Its length is
exactly \(|S_L|\), hence the closed T₆ theorem gives \(|S_L|\ge13\).
Applying \(I,J,Q\) instead gives \(|S_R|\ge13\).
The argument includes arbitrary original lengths and does not require a
nonzero-factor premise.

## Consequences for the same bilateral seventeen-slot formula

Use the [bilateral canonical normalization](../bilateral_socle_normalization/proof.md).
Its two fixed triples are

\[
(\alpha_0,\beta_0,c_0)=(a_6,b_0,x^6),\qquad
(\alpha_1,\beta_1,c_1)=(a_0,b_6,x^6).
\]

Each of the fifteen remaining first and second forms has coordinate six
zero and is nonzero on coordinates zero through five.

In the left shifted projection, slot zero survives all three restrictions:
its first restricted form is the coefficient at \(x^5\) in \(B\), its second
form is the constant coefficient, and its projected output is \(x^5\).
Slot one has zero first radical restriction and zero second low-six
restriction, so it does not survive. Therefore at least twelve tail slots
belong to \(S_L\). Because every tail second low-six form is already
nonzero and every tail first top coefficient is zero, this is exactly

\[
\#\{s\in\{2,\ldots,16\}:
       (\alpha_s(1),\ldots,\alpha_s(5))\ne0,\quad
       (c_s(1),\ldots,c_s(6))\ne0\}\ge12.
\]

In this display \(\alpha_s(i)\) denotes the coefficient of the first
linear form at the monomial \(x^i\), rather than its value on the scalar
integer \(i\).
The mirrored projection has slot one surviving and slot zero absent,
and gives

\[
\#\{s\in\{2,\ldots,16\}:
       (\beta_s(1),\ldots,\beta_s(5))\ne0,\quad
       (c_s(1),\ldots,c_s(6))\ne0\}\ge12.
\]

Thus at most three residual first masks can be the pure constant mask one,
and at most three residual second masks can be that mask. At most three
tail outputs can have all their radical coordinates zero, including both
output masks zero and one. These consequences do not exclude zero outputs.
The two counted supports may differ; no common set of twelve is claimed.

## Exact existential flags and clause counts

For either of the two tail predicates \(p(s)\), introduce fifteen fresh
Boolean flags \(D_s\), require \(D_s\Rightarrow p(s)\), and require at least
twelve true flags. The exact extension equivalence is

\[
(\exists D:\ \forall s,\ D_s\Rightarrow p(s),\
 \#\{s:D_s\}\ge12)\quad\Longleftrightarrow\quad
\#\{s:p(s)\}\ge12.
\]

The forward implication follows because the true-flag set is contained
in the actual support. For the reverse implication, set each flag to the
truth value of its actual predicate.

The left predicate needs two forward clauses per tail:

\[
(\neg D_s)\lor\alpha_s(1)\lor\cdots\lor\alpha_s(5),\qquad
(\neg D_s)\lor c_s(1)\lor\cdots\lor c_s(6),
\]

where the displayed coordinates stand for their actual Boolean primary
values. The right predicate replaces \(\alpha\) by \(\beta\).
At least twelve flags among fifteen is equivalent to a positive
disjunction on every four-element subset: a failed count leaves at least
four false flags, and conversely such a subset witnesses failure.
Each direction therefore has fifteen new flags and
\(30+\binom{15}{4}=1,395\) clauses, without parity gates.
Both directions together have thirty fresh flags and 2,790 clauses.
The two sets of witness flags must have distinct allocated identities;
neither is asserted equal to previously fixed input-only support flags.

For any exact final bilateral formula, choose both flag families from
their actual predicates. This changes no primary coordinate and gives
satisfying extensions for both directions simultaneously. Coefficient
gates, first-mask comparators and other retained support packets can be
assigned from this same formula. A normalization that changed the
original primary labels still requires their auxiliary assignments to
be rebuilt from the final formula.
Actual factor filtering, cardinality, prefix counting, field-to-Boolean
interpretation and literal numbering must all be formalized and bound
before these clauses are used.
