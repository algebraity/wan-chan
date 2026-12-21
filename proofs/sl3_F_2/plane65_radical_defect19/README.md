# Plane65 needs eleven live factors in every mode at length at most nineteen

For every ordinary decomposition of the actual sl3(F2) trace tensor with
at most nineteen terms, each of the eight plane65 centralizers has at
least **eleven live factors in each mode**. Zero and repeated factors are
allowed. This strengthens the previously derived live-ten and pair-sum
twenty-one conditions. It gives24 positive threshold-eleven clauses,
but does not by itself prove global rank19.

The premises are the existing certified plane65 restricted tensor rank
nine, actual rank-six contraction matrices with common radical the
plane R, tight-slice annihilation, and the already written
`../centralizer_tight_clusters18/README.md` tight-uniqueness result.
No global lower18 or factor nonzero/distinctness is used.

## A generic matrix radical-defect lemma

Let B,C be n-by-m matrices over any field, with columns b_t,c_t. Let L
be a linear restriction from the column space to a space of evaluations
on a subspace R, and put B_R=LB and C_R=LC. Suppose M=BC^T satisfies

`L M=0` and `M L^T=0`.

Then

`rank(M) ≤ m − rank(B_R) − rank(C_R)`.

Indeed B_R C^T=0 implies im(C^T)⊆ker(B_R), so rank(C)≤m−rank(B_R).
The other equation B C_R^T=0 puts im(C_R^T) inside ker(B).
Also im(C_R^T)⊆im(C^T). The restriction of B to im(C^T) therefore has
kernel dimension at least rank(C_R). Consequently

`rank(BC^T) ≤ rank(C) − rank(C_R) ≤ m − rank(B_R) − rank(C_R)`.

In particular, if both families have a column nonzero on R and their
sum matrix annihilates R on both sides, four such columns have matrix
rank at most two. This lemma is ordinary matrix linear algebra and is
not limited to F2.

## Excluding a live count of ten

The preceding common-centralizer result establishes, for r≤19, that
every mode has live count at least ten on plane65, and at most one of
the nine point/mode positions can have weight six.

Suppose A is live exactly ten times. The binary plane identity gives
the sum of its three point weights as twenty. Their rank-six floors and
tight uniqueness imply that, after naming the tight direction x and an
independent direction y, the weights are exactly

`w_A(x)=6`, `w_A(y)=w_A(x+y)=7`.

Write G={t:A_t(x)=1}, which has six slots. Tightness makes both B,C
vanish on R in every G slot. Let H be the remaining A-live slots, so
|H|=4. Since their A restrictions are nonzero but vanish at x, all four
restrictions equal the same nonzero binary covector on R, with value
one at y.

The B and C families have no weight-six point on R, by tight uniqueness
and A's tight point. Their three weights are at least seven, hence each
family has at least eleven live-on-R slots. The slots outside G∪H are
at most r−10≤9. B,C vanish on R on G. Therefore **each opposite family
has a nonzero restriction on at least one H slot** (in fact at least
two); the H-column matrices B_H,C_H have restriction ranks at least one.

Put N=Σ_{t∈H} b_t c_t^T. The actual contraction at y satisfies

`M_y = Σ_{t∈G, A_t(y)=1} b_t c_t^T + N`.

Every G term annihilates R in both factors. The actual M_y annihilates
R on both sides because its radical is exactly R. Thus N annihilates
R on both sides as well. The generic radical-defect lemma, with m=4,
now gives rank(N)≤2.

Replace the four H terms in the pencil restricted to R by a matrix
rank decomposition of N with at most two terms, each using their
common A covector on R. Retain the six G terms and discard all other
slots, whose A restriction is zero. This is an ordinary decomposition
of the restricted pencil with at most eight terms. It contradicts the
existing certified restricted rank nine. Hence live_A≠10.

The same argument applies to all modes by the symmetry of the actual
trace tensor. Combining with the preceding live≥10 bound proves
live≥11 in each mode. The proof uses r≤19 only to ensure at least one
opposite-family live slot in H. All generic rank manipulations permit
zero or repeated columns.

## Finite data, controls, and formalization

`verify.py` checks the eight actual rank-six common-radical planes and
their rank-nine pencil-premise mapping through the independently audited
cluster packet. It checks the scalar live-ten weight classification,
the generic radical-defect inequality exhaustively for 2-by-m binary
matrices with m≤4, a sharp 3-dimensional rank-two control, and all actual
512 tensor coefficients plus all24 proposed conclusions on the six
genuine19 decompositions in all three modes. These finite controls
support, but do not replace, the generic proof above.

The formal path is a generic matrix rank-defect lemma, the restriction
and common-covector replacement argument, then composition with the
plane65 cluster premises and existing `PencilWeights.plane_bound`.
Packet admission and matching Lean formalization are **pending**. The
numeric pencil-rank premise is field-specific; this package makes no
algebraic-closure or global rank19 claim.
