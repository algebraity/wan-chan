# Opposite radical orientations at regular weights eight and nine

Assume an ordinary decomposition of the actual trace tensor of sl3(F2)
has at most eighteen slots. Assume the proposed universal plane65
live-thirteen theorem has received formal verification. At any of the
twenty-four regular directions x in a plane65 common radical R:

* If one mode has weight eight, both opposite factor families restricted
  to its active slots have rank exactly one on R. Each therefore
  annihilates one nonzero point of R on every active slot.
* If one mode has weight nine, at least one opposite restricted family
  has rank exactly one on those active slots, and annihilates one
  nonzero point of R on every active slot.

The kernel point can equal x or either of its two companions. The two
opposite kernel points in the first statement need not coincide.
Zero and repeated factors are allowed. This is a conditional analytic
packet, not a new global rank bound. It needs matching Lean proof and
counter semantics before admission.

## Proof

Pad with zero terms to eighteen slots. The contraction at x is an
actual rank-six matrix M_x and has R as both left and right radical.
For the m active slots, write M_x=B C^T and let B_R,C_R denote the
opposite column matrices restricted to R. The universal thirteen-live
bound says that either opposite family has at most five zero
restrictions to R. Since m is eight or nine, both active restriction
matrices have rank at least one. Their ranks are at most two because
R has dimension two.

The generic radical-defect lemma, proved in
`../plane65_radical_defect19/README.md`, gives

`6 <= m - rank(B_R) - rank(C_R)`.

For m=8 this forces both ranks to equal one. For m=9 their sum is at
most three, so at least one rank equals one. Over F2 every nonzero
column of a rank-one restriction matrix is the same nonzero covector
u on R. Its unique nonzero kernel point y in R satisfies b_t(y)=0
for every active column, including the columns whose R restriction
is zero. The same holds for C when its restriction rank is one.
This proves both statements, in any mode by the established tensor
symmetry.

At weight eight the complete active B and C column matrices also both
have rank seven. Their column spans contain the six-dimensional image
of M_x and a column not annihilating R, so have rank at least seven.
The radical equations put the nonzero row of C_R in ker B, and the
nonzero row of B_R in ker C. Hence both ranks are at most seven, and
these rows are their unique nonzero column-dependence vectors. This
additional conclusion is available for future exact finite filters;
the proposed orientation clauses need only the restricted ranks.

## Boolean encoding specification

For each mode and regular direction use the existing evaluation
literals A_t(x), B_t(y), C_t(y). Let T9,T10 be the established
one-direction cardinality literals with semantics
`T9 -> weight_A(x)>=9` and `T10 -> weight_A(x)>=10`.
Every input extends by setting these literals to their intended
threshold values.

For the weight-eight implication, select one kernel point for B
and one for C from the three nonzero points of R, with one-hot
choice variables q_B,y and q_C,y. For every slot and each candidate
kernel point include

`T9 OR NOT q_B,y OR NOT A_t(x) OR NOT B_t(y)`

and the corresponding clause for C. The choices are exactly one in
each opposite family. When the weight is at least nine, the intended
T9 is true and these clauses impose no restriction. When the weight
is eight, the proven rank-one kernel points give valid choices.
The existing positive weight-eight floor excludes all smaller weights.

For the weight-nine implication, choose one of six pairs consisting
of an opposite mode and a kernel point. The analogous guarded clauses
use T10 in place of T9. At weight eight, the preceding stronger
statement supplies a valid choice as well; at weight nine the second
statement supplies one; at larger weights the intended T10 is true.
Thus these clauses preserve every actual decomposition. Positive
threshold guards suffice; no equivalence or negative use of a
one-direction threshold is required.

There are seventy-two direction/mode positions. Each first implication
has two three-way selections; each second has one six-way selection.
The finite plane/direction table is exactly that frozen in
`../plane65_capacity13_18/data.json`. This scope remains specific to
the binary plane and the candidate eighteen-slot capacity theorem.
