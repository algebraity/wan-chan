# Additive coordinate witnesses suffice for each support-transfer edge

The [original support certificate](certificate.json) and its
[complete lower-bound argument](proof.md) remain unchanged.
The supplementary [edge_coordinates.json](edge_coordinates.json)
gives an explicit parent-coordinate witness for every existing
child basis column. Its addresses are the original pair
(parent node index, position in that parent's children array).
It retains the exact original covector, child and map addresses.

Let \(B_0,\ldots,B_{n-1}\) be the parent's actual input vectors,
and \(C_0,\ldots,C_{m-1}\) the child's actual input vectors.
Let h be the edge's nonzero coordinate covector.
Write

\[
\operatorname{comb}_B(z)=\sum_{i=0}^{n-1}z_iB_i,\qquad
f_s(i)=\alpha_s(B_i).
\]

For each child column j the supplementary witness supplies
a binary coordinate vector \(Z_j\in\mathbb F_2^n\) satisfying

\[
h\cdot Z_j=0,\qquad P(C_j)=\operatorname{comb}_B(Z_j).
\]

In the literal encoding \(Z_j\) is a natural mask less than \(2^n\);
bit i is its coefficient at the actual parent column \(B_i\).
The coordinate array has exactly m entries, in the unchanged
child basis order. These two equations are checked directly
by the read-only [verify_edge_coordinates.py](verify_edge_coordinates.py).
No subspace-search algorithm is part of the acceptance premise.

## Support containment for arbitrary actual forms

For any first form \(\alpha_s\), transpose pullback and linearity give

\[
(\alpha_s\circ P)(C_j)
=\alpha_s(P(C_j))
=\alpha_s(\operatorname{comb}_B(Z_j))
=f_s\cdot Z_j.
\]

If the transformed first form is active on the child array,
some j has this value nonzero. The corresponding \(Z_j\)
lies in the coordinate kernel of h and has \(f_s\cdot Z_j\ne0\).
Thus \(f_s\) is active on that coordinate kernel.
The same original summand index s witnesses both predicates.
Consequently the active child-index set is contained in the
active parent-kernel index set, and

\[
\#\{s:\alpha_s\circ P\text{ is active on }C\}
\le
\#\{s:\exists z,\ h\cdot z=0,\ f_s\cdot z\ne0\}.
\]

This is precisely the inequality required to transfer an
earlier universal child support lower bound to the parent
hyperplane count. Equality of actual spans, matrix invertibility
and independence of the arrays are not needed for this
containment step. Their stronger checks in the original
certificate remain valid corroborating evidence.
If the parent array is dependent, the right-hand predicate
still has its stated coordinate meaning; no claim that every
abstract coordinate vector represents a distinct actual input
is made or needed.

The actual ordinary tensor identity remains essential:

\[
H((Pa)(Qb))=ab.
\]

It makes \((\alpha_s\circ P,\beta_s\circ Q,Hc_s)\) an exact
ordinary formula for every original exact formula. Apply the
earlier child theorem to that transformed formula, then use
the containment inequality above. Merely supplying kernel
coordinates without this tensor identity would not justify
any transported lower bound.

## The parent rules retain their complete coordinate covers

Hyperplane averaging counts each nonzero coordinate first
form as active on exactly \(2^n-2\) nonzero-coordinate kernels.
This identity holds for every coordinate first form \(f_s\),
whether or not it came from an independent parent array.
The complete averaging labels, or the complete labels with
\(h\cdot z=1\) in an injectivity rule, are still checked exactly
as in the frozen original certificate.

For injectivity, the chosen actual input
\(\operatorname{comb}_B(z)\) must be nonzero, as it is in
each of the three original records. Multiplication by one
then supplies a first form with \(f_s\cdot z\ne0\), and the
same one-term support increment applies. The lighter edge
acceptance does not remove this nonzero-actual-input premise,
any plane-leaf premise, the postorder child index checks,
or the complete numeric rule inequalities.

## Bounded lookup semantics

The supplementary data has 200 parent rows in their original
order and a total of 2,941 edge rows. Every edge coordinate
array is addressed by its original parent and local position.
A typed export may use individual literal arrays and balanced
total natural getters. At parent indices at least 200, or
at local positions beyond the actual parent's child count,
the getter returns the empty array. An empty fallback is
not an accepted edge witness: all finite theorem uses must
retain the original bounded parent and local edge premises.

For every bounded edge, finite acceptance checks the exact
child and map references, coordinate-array size, all coordinate
word bounds, all kernel-dot zero identities and all actual
P-column combination identities. It may use the already
authenticated original child/map fields instead of repeating
those addresses in a typed array. This supplies the exact
arguments of InternalRank16.edge_support_bound without
changing a frozen record or weakening a required support
inequality. The supplementary finite verification is not
by itself a rank theorem or a search-constraint approval.
