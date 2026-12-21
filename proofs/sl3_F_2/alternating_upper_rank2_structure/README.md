# A common line or a common three-space for alternating upper-rank-two spaces

Let V be a finite-dimensional vector space over a characteristic-two field.
Let S be a linear space of alternating matrices whose EVERY member has rank
at most two. Then one of the following holds:

1. There is a fixed nonzero column u such that every member of S is
   u tensor v + v tensor u for some v.
2. There is a fixed subspace W of dimension at most three containing the
   column image of every member of S.

The zero space satisfies the second alternative. This is an independent
elementary proof proposed for formalization; no sl3 low-weight branch is
asserted to satisfy its premise. In particular, rank-two generators alone
do not imply that their linear span has upper rank two.

## Rank-two alternating matrices and two-dimensional images

Every nonzero rank-two alternating matrix is a nonzero decomposable bivector
u wedge v, with independent u,v and image span(u,v). Choose a nonzero entry
M_ij, let u,v be the corresponding two columns, and express all columns in
their span. Symmetry and the zero diagonal identify the matrix, up to the
nonzero scalar M_ij, with u tensor v + v tensor u. This is the usual two-column
proof and works in characteristic two without dividing by two.

If two such matrices have disjoint images, choose their four image vectors
as part of a basis. Their sum has two independent nondegenerate 2-by-2 blocks
and hence rank four. Consequently the two-dimensional image planes of all
nonzero members of S intersect pairwise. Conversely two intersecting planes
have a sum of dimension at most three, so their alternating matrix sum has
rank at most two. The forward implication is sufficient below.

## The elementary plane-family dichotomy

If there is only one image plane, choose any line in it; every bivector on
that plane has the first alternative. Otherwise choose distinct image planes
P and Q. They meet in a line L=span(u), and W=P+Q has dimension three.

If every image plane contains L, every associated bivector has u as a factor,
giving the first alternative. If some plane R does not contain L, its two
intersections with P and Q are distinct lines and span R. Thus R lies in W.

Any further plane T not containing L also lies in W by this same argument.
If T contains L but were not contained in W, it would have T intersect W=L.
Since R lies in W and does not contain L, T intersect R would then be zero,
contradicting pairwise intersection. Therefore every image plane lies in W,
giving the second alternative. This establishes the dichotomy.

## Possible use in weight 4/5/6 radical restrictions

If an actual alternating residual LINEAR space from a near-tight restriction
has upper rank two, the dichotomy reduces its support to a common factor or
a common 3-dimensional image. The first case has matrix-space dimension at
most dim(V)-1; the second has dimension at most three. A three-dimensional
triangle case is the complete alternating 3-by-3 slice space, whose binary
ordinary rank is five by
[the independent local proof](../alternating_three_rank5_F2/README.md).

To apply this result to a candidate decomposition one must first prove the
upper-rank premise for every linear combination, then keep the same input
and opposite coordinate changes. Independent left/right matrix equivalence
is insufficient to transport a simultaneous alternating-tensor normalization.
No new solver packet follows from this proposed generic lemma alone.

The motivating full matrix-space classification and its exceptional binary
cases are documented in
[the primary-source review](../../../references/sl3_F_2/deSeguinsPazzis2015_upper_rank_two/REVIEW.md).
That outside classification is not used in this proof. Lean formalization is
pending, and the certified ordinary sl3 interval remains 18–19.
