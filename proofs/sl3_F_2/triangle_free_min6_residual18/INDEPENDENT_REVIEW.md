# Independent review of the triangle-free residual reduction

The generic reduction and physical interpretation are correct under the
stated injective, full-support, minimum-six code premises. The code argument
uses no catalogue completeness. It proves a complete two-type residual
cover, with the lift enumeration still belonging to a separate packet.
The physical rank-four consequence additionally inherits the actual pencil
lower bounds and the plane65 point-weight-eight theorem. Lean composition
is pending.

Without a weight-six triple, distinct weight-six supports intersect in at
most two places. Twenty-five such words force nine sharing a coordinate;
after puncturing it, their weights are five and distances remain at least
eight. The integer squared-count estimate gives total distance at most282,
whereas the 36 pairs require at least288. Thus A6<=24. The exact even-code
polynomial has the claimed Krawtchouk expansion and gives A6>=36. Retaining
the existing second moment yields at least27 for a repeated column. Both
therefore force a six-triple.

An all-rank-six physical triple would be nine-live on its plane. All5614
ordinary regular planes have pencil lower bound ten, while the eight
exceptional planes have points with inherited family weight at least eight.
Neither can contain such a triple. Hence at least one of its three inputs
has actual rank four and family weight six. This is a necessary input
direction in each indicated branch, rather than a rank-eighteen exclusion.

The weight-six residual has kernel span(c), dimension seven and minimum
distance at least three. A residual word of weight three gives two
weight-six lifts and thus a forbidden triple, so its minimum is at least
four. Its twelve parity-check columns are nonzero, distinct and sum-free.
If they lie in no affine hyperplane, homogenization gives an odd zero-sum
subset. A minimum such subset has no proper circuit and has odd size at
most six; sum-freeness and exclusion of zero force size five and rank four.
Its five vectors give differences {1,2,4,8,15}. Every intersection of the
twelve-point set with either coset of that rank-four space is independent
in this graph. Its independence number five contradicts twelve points.
All parity-check columns are therefore affine.

Four missing affine points have affine dimension two or three; these are
exactly the two displayed types. The invertible affine map on F2^4 lifts
to invertible row operations on the homogenized five-dimensional
parity-check matrix. Reordering the remaining points is a coordinate
permutation of the residual. Neither operation assumes an automorphism
of the physical tensor. The unique zero-bit lift gauge then leaves exactly
35 unrestricted binary parameters before the distance and triple tests.

[independent_audit.py](independent_audit.py) checks all65536 graph subsets
using pair differences independently of the authored adjacency masks. The
independent-set counts are 1,16,80,160,120,16 in sizes zero through five.
It verifies all1820 affine witnesses against the complete four-subset list,
with140 plane-type and1680 independent-type sets. It checks both explicit
128-word residual kernels, dimension seven, minimum four and full support.
It also rebuilds the actual direction ranks and matches the eight exceptional
pencils to the prior plane65 orbit. Exact polynomial checks use independent
closed forms for K1,K2,K3. All checks pass, recorded in
[independent_audit.json](independent_audit.json), for frozen data SHA256
`cb15e753df29fc0eabda260820b29fee4b589b860e62063b3239694dd6569785`.
