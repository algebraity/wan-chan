# A high-weight selected family is fourteen-live on every rank-four radical

This is a conditional necessary constraint for ordinary decompositions of the
actual trace tensor of sl3(F2) with at most eighteen terms. It does not prove
rank nineteen and does not assert that its high-weight branch is universal.
Zero and repeated original factors are allowed.

Select one factor family A and assume

    weight_A(x) >= 7 for every actual rank-four direction x.

Then A is at least fourteen-live on each of the forty-nine four-dimensional
radicals W=ker M_x of actual rank-four contractions. Moreover neither opposite
family can have weight five at any of the twenty-one flag directions. At a
semisimple rank-four direction, an opposite weight-five occurrence forces the
remaining opposite family to be exactly thirteen-live on W.

The proof first establishes a general binary counting lemma. Its application
uses the already proved point, pencil and plane65 bounds; the rank-four radical
geometry is supplied by the complete finite table in `data.json`.

## The selected family has minimum six and no six-triple

Every nonzero actual contraction has matrix rank four or six. Its matrix rank
is at most the number of active slots in any chosen factor family. The assumed
rank-four weights are at least seven, and all rank-six weights are at least
six. Hence the binary evaluation code of A has minimum weight at least six.

A six-triple means three distinct nonzero inputs u,v,u+v whose selected weights
are all six. Each must have actual contraction rank six. On their input plane,
the sum of those three weights is twice the selected live count, so the plane
would be nine-live. The existing complete pencil certificates give ordinary
pencil rank ten on every rank-six-only plane except the eight plane65 planes.
The latter's point directions have the already proved weight-eight bound in
an actual at-most-eighteen-term decomposition. Thus no six-triple occurs.
This is the same physical implication proved in
[triangle_free_min6_residual18](../triangle_free_min6_residual18/README.md).
It does not use the later finite two-code classification.

## A four-dimensional counting lemma

Let f_1,...,f_r be binary linear forms on an input space. Suppose all nonzero
inputs have evaluation weight at least six and there is no six-triple. Let W
be a four-dimensional input subspace, L the number of forms nonzero on W, and

    S = { y in W\{0} : weight(y)=6 }.

Then S is sum-free: two distinct elements never sum to another element of S.
Every nonzero restricted linear form takes value one on eight of W's sixteen
inputs, while a zero restricted form contributes nothing. Consequently

    sum_(y in W\{0}) weight(y) = 8L.

Let pi=sum_t f_t restricted to W. It is the parity functional of the weights.

If pi=0, every weight on W is even. A sum-free S in a group of order sixteen
has at most eight elements: choosing a in S, S and a+S are disjoint and have
equal cardinality. All inputs outside S have even weight at least eight, so

    8L >= 6|S| + 8(15-|S|) = 120-2|S| >= 104.

Therefore L>=13. If L=13, both inequalities are equalities: |S|=8, the eight
weights in S are six and the seven other nonzero weights are eight.

If pi!=0, its kernel H has dimension three. The eight inputs outside H have
odd weight at least seven. The set S is sum-free inside H\{0}, so |S|<=4.
The other seven-minus-|S| nonzero inputs in H have even weight at least eight.
Thus

    8L >= 8*7 + 6|S| + 8(7-|S|) = 112-2|S| >= 104.

Again L>=13. Equality L=13 forces |S|=4, all eight odd weights equal seven,
and the other three nonzero H weights equal eight.

A sum-free subset of half the elements of an elementary binary group is an
affine hyperplane. Here is a proof, without a classification premise. Pick
a in S. For every b in S, b+S is the complement of S, since it is disjoint
from S and has the same size. Hence a+b translates S to itself. Put
H0=a+S, which is the complement of S. Every element of H0 fixes S by
translation. Conversely any translation fixing S lies outside S, since a
translation by an element of S sends S to its complement. The stabilizer is
a subgroup and is therefore exactly H0. Thus S=a+H0 is an affine hyperplane.

It follows that L=13 always forces FOUR distinct elements of S with XOR zero:
when pi=0, S is an affine three-dimensional space and contains an affine
plane; when pi!=0, S itself is an affine plane. Equivalently:

    If W contains no affine plane of weight-six inputs, then L>=14.

The argument is binary and uses linearity and integer weights. It needs no
full-support, distinctness, code catalogue or global minimality premise.

## Actual rank-four radicals contain no rank-six affine plane

For each of the forty-nine actual rank-four inputs x, the finite table records
its four independent radical basis vectors and every point of W=ker M_x.
The contraction ranks are reconstructed directly from the actual 3-by-3
matrix bracket and trace pairing. Among W's fifteen nonzero points, there are
six rank-six points for each of the twenty-one flag radicals and five for
each of the twenty-eight semisimple radicals.

In every such set of rank-six points, no four distinct points have XOR zero.
The verifier checks every four-subset, not only orbit representatives. Four
distinct binary points form an affine plane exactly when their XOR is zero.
Hence no such radical contains a rank-six affine plane.

In the selected branch all weight-six inputs have actual contraction rank
six. Applying the preceding counting lemma therefore excludes L=13 on each
of the forty-nine radicals. We obtain the claimed selected live bound

    live_A(ker M_x) >= 14 for every actual rank-four x.

This is a necessary live count in a full decomposition, not an intrinsic
rank-four radical restriction-rank lower bound.

## An opposite weight-five flag occurrence is impossible

Let x be a flag direction, W=ker M_x. The existing ordinary restriction rank
lower bound is thirteen. The stronger minimal-live criterion in
[minimal_restriction_live18](../minimal_restriction_live18/README.md) says that
if selected weight_A(x)+13>r, both opposite live counts exceed thirteen.
Since selected weight_A(x)>=7 and r<=18, both B and C are fourteen-live on W.
The selected family A is fourteen-live by the counting result just proved.

Suppose weight_B(x)=5. Its rank-four slice has five active terms. The existing
near-tight slice lemma forces EITHER every active A factor OR every active C
factor to annihilate W. In that chosen family, at least five of at most
eighteen slots vanish on W, giving live count at most thirteen. Both choices
contradict the fourteen-live bounds. The same proof exchanges B and C.

Thus in this selected branch each opposite flag weight lies in

    {4} union {6,7,...,18}.

This statement excludes weight five only. It does not eliminate tight weight
four or make minimum six unconditional in the opposite families.

## The remaining semisimple weight-five escape

For a semisimple rank-four x, the inherited restriction lower bound is twelve.
Since selected weight_A(x)>=7, the same minimal-live criterion gives both
opposite live counts at least thirteen. If weight_B(x)=5, its near choice
cannot be A, whose radical-live count is at least fourteen. It must be C,
which then has live count at most thirteen and therefore exactly thirteen.

On the five active B slots, C annihilates W. At least one of the five A
restrictions to W is nonzero, because globally at most four A slots vanish
there. The radical-defect inequality for this rank-four five-term matrix
slice gives rank(A_restricted_to_W)<=1, so it equals one. Its five full A
columns are independent: the rank-four image of the contraction lies in
Ann(W) and inside their span, while their nonzero W restriction provides an
additional dimension outside Ann(W). Thus that span has dimension five.

These are conditional necessary facts. The semisimple thirteen-live branch
is not refuted by this proof.

## Exact verification and status

`verify.py` completely checks the small sum-free equality cases in F2^4,
reconstructs all forty-nine actual radical geometries, and checks the absence
of rank-six affine planes. It preserves the x/basis pairs from the frozen
minimal-restriction data. Dependencies and hashes are recorded in the output.

The finite geometry audit proves its stated finite facts. It does not replace
formal proofs of the counting inequalities, inherited pencil/rank bounds or
near-tight implication. This new conditional theorem awaits Agent 3's Lean
composition and Agent 1's admission. No solver query or global rank result
is part of this package.
