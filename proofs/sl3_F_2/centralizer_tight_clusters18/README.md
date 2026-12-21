# Tight rank-six slices sharing a centralizer plane

For an ordinary decomposition of sl3(F2)'s trace tensor with at most nineteen terms, the following necessary conditions strengthen the separate direction and plane bounds. Zero and repeated factors are allowed.

1. At any two rank-six directions x,y with the same two-dimensional radical R, tight weights six cannot occur in different factor modes, even when x and y are different.
2. If the certified tensor rank of the restriction to R is ten, no single mode can be tight at two distinct points of R either. The same conclusion holds for plane65, whose actual restricted rank is nine, by a stronger binary count argument below.
3. On each of the eight plane-65 centralizers, at most one of the three families has live count ten. Hence every pair of modes has combined live count at least twenty-one.

All rank-six radicals in this tensor are planes whose certified restriction rank is at least eight. The finite table `clusters.json` records their exact plane orbits and the rank-six directions in each plane. The proof uses these established pencil bounds, elementary slice ranks and the tight-slice radical lemma. It uses no global lower18, minimality, factor nonzero/distinctness or three-dimensional rank certificate.

## Different modes

Suppose family A has six active slots at x, and family B has six active slots at y, with ker M_x=ker M_y=R and x,y∈R. By A-tightness all B,C factors on the A-active group G_A vanish on R. By B-tightness all A,C factors on G_B vanish on R. The two groups are disjoint: a slot in G_B has A vanishing on R, so it cannot evaluate to one at x. Every C factor on their twelve slots vanishes on R.

Thus the C family is live on R in at most nineteen minus twelve, namely seven, slots. Restricting the decomposition gives tensor rank at most seven on R in mode C, contradicting the established rank at least eight. The same proof applies to each pair of modes. This argument actually works at any length r with r<12+rank(τ|R).

## The same mode at two distinct points

Suppose A has weight six at independent x,y∈R, both with radical R. For every slot where A is active at either point, tightness makes the B and C factors vanish on R. Since x,y span R, the union of these two active slot groups consists exactly of the A factors live on R. If the restricted pencil rank is ten, that union has at least ten slots.

Consequently B is live on R at at most nineteen minus ten, namely nine, slots. This contradicts the same restricted rank ten. This works at any length r<2 rank(τ|R).

## Plane65 tight uniqueness and pair capacity

For plane65, all three nonzero directions have contraction rank six and radical exactly the plane. Its certified restricted tensor rank is **nine**. The different-mode argument already forbids any two weight-six occurrences in different modes, since nineteen minus twelve is seven, smaller than nine.

Suppose one family A is tight at two distinct points of this plane. Their active-slot union is exactly its live-on-plane set, and has at least nine slots by the certified pencil rank. Every opposite B factor on that union vanishes on the plane, so B is live on the plane in at most nineteen minus nine, namely ten, slots.

However, the different-mode argument forbids B from being tight at any of the plane's three rank-six points. Each B point weight is therefore at least seven. The binary identity

2 live_B(R)=w_B(x)+w_B(y)+w_B(x+y)

then gives live_B(R)≥11, a contradiction. Thus no family can be tight at two points of plane65, and across all nine direction/mode positions there is at most one weight-six occurrence.

Every family has live count at least nine by the pencil rank. If its live count were nine, the same binary identity and three point rank-six floors would force all three weights to equal six, contradicting tight uniqueness. Hence every family is live at least ten times. If a family is live exactly ten times, at least one point weight is six, because three weights at least seven would sum to at least twenty-one. Therefore at most one family can have live count ten, all other families have live count at least eleven, and every pair's sum is at least twenty-one.

This proves the capacity-ten statement for length at most nineteen by a cross-mode route, strengthening the earlier length-eighteen Hamming proof. It uses the actual certified pencil rank nine throughout. No higher restricted-rank premise is assumed.

## Exact data and proposed positive clauses

`verify.py` independently rebuilds the actual trace tensor from packed3×3 matrix multiplication, exhaustively finds every rank-six radical, verifies its common-plane geometry, checks its existing pencil rank/orbit, and checks the conclusions on eighteen genuine rank-nineteen all-mode controls. It exports explicit forbidden pairs of direction/mode tight positions. The counter clause for each such pair is `(weight at least7 in first position) OR (weight at least7 in second position)`.

For the eight plane65 centralizers, the24 additional pair clauses are `(live at least11 in mode A) OR (live at least11 in mode B)`, for the three mode pairs. These threshold clauses use the existing counters positively and can be composed after formal verification. The full table distinguishes clauses already contained in the pointwise rank-six packet from new clauses involving different directions.

Formalization and packet admission are pending. No new global tensor-rank bound follows merely from these cuts. The restricted-pencil tensor-rank certificates are specific to F2 and need fresh justification over extension fields.
