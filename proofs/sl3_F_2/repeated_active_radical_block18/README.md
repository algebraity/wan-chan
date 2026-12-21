# A dependent active family strengthens rank-one radical-block compression

Let a symmetric trilinear tensor T have an ordinary decomposition
`T=sum_t a_t tensor b_t tensor c_t` over a field. Fix x, put
`M_x=T(x,-,-)` and `W=ker(M_x)`, and suppose the ordinary rank of
`T(-,W,-)` is at least rho. Let I be the indices with a_t(x) nonzero.
Suppose the restrictions b_t|W for t in I span a one-dimensional space.
Let P be the nonempty subset on which b_t|W is nonzero, let m=|P|, and
let h be the rank of the full first-family columns a_t for t in P.
If L_B is the total number of B factors live on W, then

`L_B >= rho + m - h + 1`.

In particular, a dependent first-family column list in P forces
`L_B>=rho+2`. A repeated pair of first factors in P is such a dependence.
The statement for the opposite C mode is symmetric. This improves the
rank-one block argument in
[minimal_restriction_live18](../minimal_restriction_live18/README.md).
It does not assume original decomposition minimality, nonzero factors,
distinctness, a binary code classification or a term limit.

## Proof over an arbitrary field

Choose a nonzero u in W* spanning the active B restrictions, and write
`b_t|W=lambda_t*u`. For t in P, both lambda_t and a_t(x) are nonzero.
Set

`a'_t=a_t/a_t(x)`, `c'_t=a_t(x)*lambda_t*c_t`.

The sum of the P terms in the restricted tensor is then
`F tensor u`, where `F=sum_(t in P) a'_t tensor c'_t` is a matrix tensor
on the first and third spaces. Every a'_t evaluates to one at x. On
contracting the restricted tensor at x in its first mode, the definition
of W and symmetry of M_x give zero. Only the P terms can contribute,
so `u tensor sum_(t in P)c'_t=0`, hence `sum c'_t=0`.

Write A' and C' for the matrices of these m full factor columns. The
rank of A' is h, since its columns were scaled by nonzero values.
The evaluation row at x is the all-ones row. Therefore
`ker(A')` is contained in the coordinate hyperplane
`H={z:sum_t z_t=0}`, which has dimension m-1. The equality
`sum c'_t=0` says `Im((C')^T)` is contained in H. Consequently

`rank(F)=rank(A'(C')^T) <= rank(A'|H)`
`= dim(H)-dim(ker(A')) = (m-1)-(m-h) = h-1`.

Expressing the matrix F as at most h-1 simple matrix tensors replaces
its m restricted tensor terms by at most h-1 terms. The complete
restriction consequently has an ordinary decomposition of length at
most `L_B-m+h-1`. Its lower bound rho implies the claimed inequality.
This argument remains valid if some third factors or other original
factors vanish. For a repeated first pair active at x, the two normalized
first columns also coincide, so h<=m-1.

## Actual binary consequences

For an actual rank-four flag direction, W has dimension four and the
inherited restriction rank is at least13. In an actual decomposition
with at most eighteen terms, first-family weight six forces both
opposite active restriction ranks to be one, by the already reviewed
strict-live/defect argument. Thus, if the two indices of a repeated A
factor are active at x and both B restrictions are nonzero on W, then
the total B-live count is at least15. The analogous C condition forces
C-live at least15. More generally any first-family dependence inside
the corresponding block gives the same improvement.

Equivalently, under flag weight six and B-live at most14, no active
repeated A pair can have both B restrictions nonzero on W. This is a
conditional pair constraint rather than an unconditional fifteen-live
floor. At flag weight seven at least one opposite active restriction
rank is one; the lemma applies to that mode when its block contains
the repeated pair. The generic form also applies to semisimple or
regular directions whenever the rank-one block hypothesis is met,
with their corresponding inherited restriction rank.

This sharpens the possible geometry of the repeated-column minimum-six
branch. It does not yet contradict an eighteen-term decomposition:
the repeated pair need not lie in both nonzero opposite blocks, and
the resulting live counts can remain within eighteen slots.

There is also a specific obstruction to activating the repeated pair using
only a weight-six count. The following eight generator rows, packed as
eighteen-bit integers, define an odd full-support binary[18,8,6] code:

`[262016,8000,58144,75536,27912,86788,109058,54785]`.

Its only repeated coordinate columns are indices7 and17 (zero-based),
both equal to the first message-coordinate functional. The sum of all
columns is that same functional, so a word's parity equals its value on
the repeated column. All44 weight-six words consequently annihilate the
repeated column. These generators were found in literal published
record915, but their stated properties are checked directly on all256
words and use no classification premise. They supply a code counterexample
to the proposed activation inference, not a decomposition of the tensor.

## Verification and scope

[verify.py](verify.py) exhaustively checks the matrix-rank inequality in
all two-row binary configurations with one evaluation row equal to one
and a zero-sum third family, for block lengths one through six. It also
reconstructs the actual tensor and checks the generic block implication
on every available genuine nineteen-term control. These finite controls
verify consistency; the proof above establishes arbitrary-field
necessity. The actual rho bounds are inherited, not reproved here.
The standalone repeated-code counterexample is independently checked on
all256 words in the same script.
Lean verification and any solver packet admission remain pending.
