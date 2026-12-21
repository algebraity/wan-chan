# A residual triangle gap and the no-flag weight-six branch

Every binary [12,7,>=3] code has either zero or at least three weight-three
words. Consequently, in a binary [18,8,>=6] evaluation code, a weight-six
input belongs either to no six-triple plane or to at least three such planes.
The argument permits zero and repeated original coordinate functionals.

For an actual ordinary eighteen-term sl3(F2) decomposition, suppose a selected
family has minimum six and no flag input of weight six. If it has any
six-triple, then ALL twenty-eight semisimple rank-four inputs have selected
weight six, ALL twenty-one flag inputs have weight eight, and the selected
family is even. The eighteen selected covectors belong to an explicit
eighty-seven-element set and have only three possible class-count profiles.
This is a conditional necessary reduction, not a contradiction or a global
rank result. The no-six-triple branch remains separate: its two code classes
can have semisimple low inputs, so the already proved tight-domain obstructions
cannot be applied without their rank-six-contraction hypothesis.

## Caps with eleven points in F2^5 are affine

A cap here is a set of nonzero binary vectors containing no distinct a,b,a+b.
Every cap of size at least eleven in F2^5 lies in an affine hyperplane.
Indeed, if no functional is one on all its points, linear inconsistency gives
an odd subset summing to zero. Choose one of minimum size. It is a circuit:
any proper even dependence could be removed and any proper odd dependence
would be smaller. Its size is at most six since the ambient dimension is
five. Nonzeroness excludes size one and the cap property excludes size three,
so it has size five and span dimension four.

Choose coordinates in that span taking the five circuit elements to
1,2,4,8,15. Within either coset of this four-dimensional subspace, two cap
points cannot have difference in that five-element set. The corresponding
sixteen-vertex Cayley graph has independence number five, checked over every
one of its65536 subsets by [verify.py](verify.py). Thus the cap has at most
five points in each of the two cosets, hence at most ten points. This proves
the affine assertion. It is the same small Clebsch-graph fact previously
independently checked in `triangle_free_min6_residual18`, reproduced here
without using that package's verifier.

## A twelve-point parity-check set cannot have one or two triangles

A rank-five parity-check matrix of a binary [12,7,>=3] code has twelve distinct
nonzero columns in F2^5. Its weight-three words correspond exactly to triangles
in that point set P.

If there is only one triangle, or exactly two triangles sharing a vertex,
delete a common vertex p. The remaining eleven points form a cap and therefore
lie in a sixteen-point affine hyperplane H. The added p lies outside H,
otherwise all twelve points would still be a cap. Translation by the nonzero
p partitions H into eight pairs. Eleven occupied points necessarily contain
at least three full pairs. Each pair together with p is a distinct triangle,
contradicting a total below three.

If there are exactly two disjoint triangles, their two-dimensional vector
spans intersect only at zero. Their sum U has dimension four. Its nine other
nonzero points are sums of one point from each triangle and hence cannot
belong to P, as they would form additional triangles. Therefore the six
remaining points of P must lie in the other sixteen-point coset of U.
Their pairwise differences cannot belong to either triangle. Decompose U
as the direct sum of their two-dimensional spans. The forbidden-difference
graph is the four-by-four rook graph: every row is a clique, so an independent
set has at most four points. Six are required, a contradiction. This covers
every possible one- or two-triangle configuration, proving the gap.

## Degree of a weight-six input

Choose a weight-six word c in a binary [18,8,>=6] code. Delete its six support
coordinates. The residual code has length twelve, dimension seven and minimum
at least three. Its kernel is span(c): any other nonzero word supported on
those six coordinates would have to equal c by minimum six.

A residual word of weight three has exactly two lifts differing by c. Their
total weight is twelve; each has weight at least six, so both have weight six.
They and c form one six-triple plane. Conversely each six-triple plane through
c gives that residual word. Thus the number of six-triple planes through c
is the residual's number of weight-three words, which is zero or at least
three. This is a property of a full evaluation code; it does not assume a
particular tensor contraction rank at c.

## Actual no-flag six-triples have one cubic core

Assume the selected family has minimum six and no flag weight-six input.
Every six-triple plane is nine-live. Its three points avoid flags and the
twenty-four special points whose inherited weights are at least eight.
The inherited pencil table therefore places it in the complete266-plane
set with rank floor at most nine and neither kind of excluded point.

The exact table has210 vertices. Its182 regular vertices have degree one
or two (98 of degree one and84 of degree two). Its28 semisimple vertices
have degree nineteen. The preceding residual gap prevents any regular
vertex from belonging to an actual six-triple: its actual positive degree
would be at least three but its allowed degree is at most two.

Removing all planes containing regular vertices leaves28 planes on all28
semisimple vertices, each of degree exactly three. This hypergraph is
connected. If it contains any actual six-triple, each participating vertex
must retain all three of its allowed planes, by the same positive-degree
bound. This propagates through connectedness to every plane and vertex.
Hence all28 semisimple inputs have selected weight six.

The verifier independently matches all10795 physical pencils, constructs
their excluded flag set directly from3x3 nilpotent matrices, and checks the
266-plane incidence counts and cubic-core connectedness. The pencil ranks
and special-point weight floor remain inherited certified premises.

## The resulting selected covector profiles

The28 semisimple inputs span the full8-dimensional physical input space.
Their even weights force the selected parity functional to vanish, so the
entire selected family is even. With no flag weight six, all21 flag weights
are at least eight.

For every nonzero covector a, direct finite evaluation gives the following
numbers of flag and semisimple points where a is one:

| Flag count | Semisimple count | Covectors |
|---:|---:|---:|
|8|8|21|
|12|12|42|
|14|14|24|
|10|14|84|
|12|16|56|
|6|18|28|

Thus the flag count never exceeds the semisimple count for an individual
covector. Summing over all eighteen factors, the semisimple sum is28*6=168,
whereas the flag sum is at least21*8=168. Equality forces every flag weight
to be eight and every covector to lie in one of the first three classes.
All original selected factors are nonzero because a zero elementary term
could be deleted, contradicting the certified ordinary rank lower bound
eighteen. This lower-bound premise is explicit here.

Write n8,n12,n14 for the numbers of selected covectors in those three
classes, counting repetitions. Total length and the semisimple weight sum
give `n8+n12+n14=18` and `8*n8+12*n12+14*n14=168`. The only nonnegative
integer profiles are

`(n8,n12,n14)=(12,6,0),(13,3,2),(14,0,4)`.

All selected flag weights are eight, so the independently reviewed strict
active-weight theorem also makes both opposite families at least fourteen
live on every flag radical. Those cross-family constraints and the profile
above do not yet provide a contradiction. Formal composition and any solver
encoding remain pending; the ordinary tensor interval remains eighteen to
nineteen.
