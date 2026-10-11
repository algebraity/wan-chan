# Sorting whole rank-one summands by the first input mask

**Status:** Approved in Lean for sorting complete summand triples, with repeated first masks allowed. See [semantic verification](../../../lean/C_6_2/summand_sorting/semantics.md).

## Statement and exact scope

For an ordinary rank-r decomposition of the multiplication tensor of C_6(2),
there exists a decomposition of the same length r whose first input masks are
in nondecreasing numerical order. Equality is permitted. The operation sorts
whole triples (alpha_s,beta_s,w_s), never any slot independently.

The claim holds for any fixed finite tensor over F_2, so it has no additional
hypothesis about this algebra. It permits zero summands and repeated first
input masks, and it imposes no requirement that alpha_s=beta_s.

## Proof

Encode each first input linear form by its six-bit integer in {0,...,63};
this is a total order because integer comparison is a total order. Any finite
list of the r triples admits a sorting permutation pi such that the first
coordinates alpha_{pi(1)},...,alpha_{pi(r)} are nondecreasing. Let the sorted
list contain at position s the whole triple originally at pi(s).

For every a,b, its evaluated output is

sum_{s=1}^r alpha_{pi(s)}(a) beta_{pi(s)}(b) w_{pi(s)}.

A permutation merely reindexes a finite sum in the abelian additive group A.
Therefore this equals the original sum, which equals ab. Equivalently, each
of the 216 tensor coefficient sums is reindexed by the same permutation and
is unchanged. The length r is unchanged, and all zero or repeated entries
remain present. Thus every satisfiable decomposition instance has a sorted
witness, while every sorted witness is itself a decomposition. Adding the
nondecreasing first-mask requirement preserves satisfiability. QED.

## Required formal semantics

A proof that a sorting routine preserves its input multiset/list up to
permutation, together with pairwise nondecreasing order under the numerical
first-mask comparator, suffices. The formalization must sort complete triples
or complete row records. Sorting alpha, beta, and output lists independently
would not implement this theorem. Strict inequalities would also be a
different, unjustified restriction.
