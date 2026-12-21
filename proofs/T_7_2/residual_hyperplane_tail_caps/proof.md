# Tail input multiplicity caps from the internal T₇ hyperplanes

Let \(A=\mathbb F_2[x]/(x^7)\), with its actual seven monomial coordinates.
An ordinary exact formula has independent linear input forms
\(\alpha_s,\beta_s\) and arbitrary output vectors \(c_s\), and satisfies

\[
ab=\sum_{s=0}^{r-1}\alpha_s(a)\beta_s(b)c_s.
\]

Zero and repeated terms are allowed. For a nonzero seven-bit covector q,
write

\[
K_q=\{a\in A:q\cdot a=0\},\qquad
M_q(\alpha)=\#\{s:\alpha_s|_{K_q}\ne0\}.
\]

The [internal support certificate](../rank_16_lower_bound/certificate.json)
gives the following universal lower bounds:

| Actual covector q | Root edge position | Child node | Certified support lower bound |
| --- | --- | --- | --- |
| 2 | 1 | 197 | 14 |
| 3 | 2 | 197 | 14 |
| 8–15 | q−1 | 191 | 15 |
| 16–31 | q−1 | 182 | 15 |
| 32–63 | q−1 | 163 | 15 |

The parent is always node 199 with actual basis
\([1,2,4,8,16,32,64]\). The complete per-covector child and
isotopy addresses, including every q from eight through 63,
are bound in [caps_table.json](caps_table.json).
These are specific child support bounds from the actual root
edges. They do not follow merely by subtracting one from the
full ordinary lower-sixteen theorem.

For a seventeen-slot formula in the
[bilateral canonical shape](../bilateral_socle_normalization/proof.md),
each mask q from eight through 63 can occur at most twice among
the fifteen tail first inputs, and at most twice among the tail
second inputs. Masks two and three can each occur at most three
times in either tail family. All these caps hold in the same
normalized formula and require no external rank premise.

## The exact universal support transfer

Fix one covector q in the table and its original root edge.
Let C be the actual child array, with its certified universal
support lower bound L. Its saved matrices P,Q,H satisfy

\[
H((Pa)(Qb))=ab
\]

on the full actual T₇ tensor. This is the ordinary isotopy checked
in the [internal lower-bound argument](../rank_16_lower_bound/proof.md).
The transformed factors

\[
\alpha'_s=\alpha_s\circ P,\qquad
\beta'_s=\beta_s\circ Q,\qquad c'_s=Hc_s
\]

therefore give an exact ordinary formula of the same length.
Apply the child support theorem to this formula; at least L of
its first forms are active on C.

For each child basis column \(C_j\), the
[additive coordinate witnesses](../rank_16_lower_bound/edge_coordinates.json)
supply an actual seven-coordinate vector \(Z_j\) with

\[
q\cdot Z_j=0,\qquad P(C_j)=\sum_{i=0}^{6}(Z_j)_i x^i.
\]

An active transformed first form has
\(\alpha_s(P(C_j))\ne0\) for some j, and that displayed vector
lies in \(K_q\). The same original summand index is therefore
active on \(K_q\). This index-preserving containment proves

\[
L\le M_q(\alpha).
\]

In the existing Lean interfaces it is exactly the composition of
InternalRank16.actual_support_bound for the actual child node,
InternalRank16.child_lower with the checked ChildCover, and
InternalRank16.edge_support_bound. Every q uses its actual
q−1 root position, actual map and actual coordinate equations.
No orbit classification, reported lower bound or symmetric
factor condition is used.

## The annihilator is exactly the two forms zero and q

Over \(\mathbb F_2\), a linear form vanishes on the kernel of a
nonzero q exactly when it is zero or q. A direct proof chooses
an index j with \(q_j=1\). Each vector
\(e_i+q_i e_j\) lies in \(K_q\), so a vanishing form u satisfies
\(u_i=q_i u_j\). If \(u_j=0\), u is zero; if \(u_j=1\), u=q.
Both forms conversely vanish on the kernel.
Thus

\[
M_q(\alpha)=\#\{s:\alpha_s\ne0,\ \alpha_s\ne q\}.
\]

The active and inactive index sets partition the original r
summands, so every exact ordinary formula satisfies

\[
\#\{s:\alpha_s=0\text{ or }\alpha_s=q\}\le r-L.
\]

This statement is valid before normalization, for arbitrary r
and with repeated or zero forms. The independent second family
has the identical bound: commutativity of actual multiplication
allows swapping \(\alpha\) and \(\beta\), with the same outputs,
and then applying the first-family argument. This swap is a
proof device and does not change the formula used by the caps.

## Exact specialization to fifteen normalized tails

In the normalized seventeen-slot formula the first inputs at
slots zero and one have masks 64 and one, respectively; the
second inputs have masks one and 64. Each remaining input
mask in each family is between one and 63. Consequently every
input form is nonzero.

For q from eight through 63, neither fixed input mask equals q.
The complete inactive set in either input family therefore
consists exactly of tails whose mask is q. With L=15 its
cardinality is at most \(17-15=2\).
For q equal to two or three the identical identification holds,
and L=14 gives a cap of \(17-14=3\).
Neither argument depends on whether outputs vanish or on any
relation between the first and second input factors.

The internal certificate gives cap three for masks four through
seven as well, but the separate
[closed T₆ projected support result](../residual_hyperplane_multiplicities/proof.md)
already gives cap two for those masks. The present result adds
the new q range and the two low-mask caps; it does not replace
or relax that earlier necessary condition.

## Exact primary clauses

For a low-six input word a and mask q, let
\(\operatorname{differentWord}(a,q)\) be the disjunction of
its six actual bit inequalities to q. A zero bit of q contributes
the positive primary bit and a one bit contributes its negation.
This clause is true exactly when a is not q.

For q with cap c, a global cap is equivalent to requiring the
disjunction of differentWord on every c+1 element set of tails.
If more than c tails equal q, their subset violates one clause;
if the cap holds, every such subset contains a different word.
No auxiliary variables are needed.

For an unsorted family, q from eight through 63 therefore needs
\(\binom{15}{3}=455\) clauses per q, each with eighteen literals.
Across the 56 masks this is 25,480 clauses and 458,640 literals.
The cap-three conditions for q=2,3 need
\(2\binom{15}{4}=2,730\) clauses and 65,520 literals.

The first tail family is already sorted nondecreasingly by the
common permutation of complete triples. Equal first words
form an interval: any word between two copies is bounded above
and below by the same q. Thus for this family it suffices to
require differentWord disjunctions on consecutive windows of
c+1 tails. More than c copies contain such a window, and every
window is among the globally necessary subsets.
For cap two there are thirteen three-tail windows, so all 56
masks require 728 clauses and 13,104 literals. For cap three
there are twelve four-tail windows, so masks two and three
require 24 clauses and 576 literals.

This optimized first-family implementation together with the
global second-family implementation has the exact scopes:

| Mask scope | New clauses | New literals | New variables |
| --- | ---: | ---: | ---: |
| q=8,…,63, cap two | 26,208 | 471,744 | 0 |
| q=2,3, cap three | 2,754 | 66,096 | 0 |
| Both scopes | 28,962 | 537,840 | 0 |

The four-tail masks-two/three addendum is small on the sorted
first side, but retains all global second-side subsets.
The second inputs must not be sorted independently: only the
first-family proof has the consecutive-window equivalence.
Literal allocation and executable ordering remain separate
bindings before any implementation is used.

## Same-formula extension with every retained packet

For any fixed exact normalized primary formula, every clause
above is already true. Adding these primary clauses changes
neither a primary bit nor an existing auxiliary bit.
In particular the coefficient AND/parity gates, first comparators,
projected-output support clauses, nineteen monomial support
clauses, existing masks-four-through-seven input caps, and
selected small-output XOR flags retain their exact values and
all their earlier predicates.

For a formula of any original length r≤17, first zero-pad it
and use the already proved complete bilateral existence
normalization. Choose the earlier coefficient/comparator and
small-output auxiliaries on that same final formula, as in
[CombinedSmallOutputs](../../../lean/T_7_2/residual_hyperplane_multiplicities/CombinedSmallOutputs.lean).
Then append the present primary clauses, which require no
new extension. This supplies one joint final assignment for
all previous packets and the new caps. It does not reconstruct
a different formula merely to satisfy the new packet.

Conversely, adding necessary primary clauses to that joint
model cannot change its original circuit-to-ordinary-formula
soundness. Thus the existing ordinary-bound equivalence is
preserved once the exact q table, bit interpretations, support
cardinalities, sorted-window implication and literal scopes
are formally and executably authenticated. Concrete lower-bound
certificate closure and all applicable verification gates
remain prerequisites for using this result in a search.
