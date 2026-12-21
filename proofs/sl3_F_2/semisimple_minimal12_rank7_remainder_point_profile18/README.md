# Point profile and parity in the rank-seven SEM12 remainder

Consider an ordinary decomposition of the actual sl3(F2) tensor with at most eighteen terms. Suppose selected family B is twelve-live on the radical W of a semisimple rank-four input x, has weight six at x, and its twelve full inside covectors span dimension seven. Use the reviewed [rank-seven common-span theorem](../semisimple_minimal12_rank7_common_remainder_span18/README.md). Its blocks are I6 outside, K6 selected-x-active inside, and R6 remaining inside. The outside A/C factors annihilate the same two-plane U; the active A/C lines vanish at a common nonzero y in U. The point y has actual rank four, and

`span(A_R)=span(B_R)=span(C_R)=S_y`, of dimension five,

where `Ann(W_y)` is exactly the kernel of evaluation at y in S_y. All three R families annihilate x and the selected full-span kernel v. No outside full extension is fixed.

Then:

- A and C both have point weight six at y, supported on all six R slots.
- The six selected R covectors sum to zero as **full covectors**, hence their W restrictions also have XOR zero.
- The nonzero vector b=(B_i(y)) on R has even weight **four or six**.
- The full selected point weight B(y) is at least six.

This is a necessary condition in the rank-seven branch, not its exclusion. It supplies no rank-eight selected-family constraint. There is no universal no-FLAG-five, global minimum-six or global lower-eighteen premise. The only optimality used is the inherited sharp ordinary rank twelve of the selected one-mode restriction.

## Full-column relations and possible outer point weights

Only R contributes at A=y or C=y. The point floor gives both A(y),C(y)>=4. If A(y)=4, tight matrix rank four forces the opposite C columns on those four slots to annihilate W_y, hence y. Since C has only two remaining R slots, this contradicts C(y)>=4. Thus both outer point weights are five or six. Every full R column is nonzero: the twelve selected-live terms are a minimal rank-twelve expression, so an opposite zero column could be deleted.

Let a,b,c be the six-bit A/B/C evaluations at y. Alternation gives the full-column relations

`sum (a_i c_i) B_i=0`, `sum (b_i c_i) A_i=0`, and `sum (a_i b_i) C_i=0`.

Each full R column map has rank five and a one-dimensional kernel. A unit vector cannot be its relation because its column would be zero. The selected relation a*c is nonzero, since both a and c have weight at least five.

## Excluding either outer weight five

Suppose A(y)=5, omitting slot r. On its five active slots, the C column span contains the rank-four image Ann(W_y). At least four of these C columns evaluate to one at y because C(y)>=5. Thus this C column map has rank five. The rank-four matrix factorization then forces the corresponding B column span to equal Ann(W_y). Therefore b vanishes on those five slots. Since span(B_R)=S_y has a nonzero evaluation at y, necessarily b is the unit vector at r.

If C_r(y)=1, the full A relation b*c is a unit vector, contradicting A_r nonzero. Hence C_r(y)=0 and C(y)=5 omits the same slot. Both outer point supports are exactly T=R minus r. The five selected B columns on T annihilate W_y. Write k for the number of K columns evaluating to one at y. Outside B_I annihilates y, B_R(y) has weight one, B_R(x)=0 and all six B_K(x)=1. Thus

`B(y)=k+1`, `B(x+y)=7-k`.

Both actual point floors are at least four; consequently k=3 and B(y)=4. If y is FLAG, the reviewed [(5,4,5) obstruction](../flag_near5_tight_four_obstruction18/README.md) applies. If y is SEM, B has at most thirteen slots live on W_y, because the five T columns vanish there. The inherited SEM floor leaves twelve or thirteen. Twelve is excluded by the [SEM12 own-point-four theorem](../semisimple_minimal12_tight4_obstruction18/README.md). In the thirteen case its zero-on-W_y set is exactly T; both A and C point supports are the same T. The [balanced SEM13 lower-eight theorem](../semisimple_near5_thirteen_balanced_point_lower8_18/README.md) contradicts B(y)=4. Therefore neither opposite weight five is possible.

## Full selected relation, even support and exclusion of weight two

Now a=c is the all-ones vector on R. The first alternating relation is

`sum_R B_i=0`.

It is the unique full B relation. Its evaluation at y shows b is even, and b is nonzero because S_y evaluates nontrivially at y. The other two alternating relations imply that b is the unique relation for each full A and C column map. If b had weight two on slots r,s, then A_r=A_s and C_r=C_s. Their full opposite products A_r tensor C_r and A_s tensor C_s would be identical, contradicting independence of all twelve opposite products in the minimal selected one-mode expression.

For clarity, optimal pair-product independence needs no nonzero or distinctness premise: if the products in an optimal expression had a relation, solve for a product with nonzero coefficient and absorb it into the other selected factors, deleting that term. This would express the rank-twelve restriction with at most eleven terms. It applies to the full A/C products, with only the selected B factor restricted to W.

Hence b has weight four or six. This proof retains all full column extensions.

## Selected weight at least six at the common point

At least four selected-y-active R slots have both opposite evaluations equal to one at y. A selected point weight four is tight, so both opposite active full spans would annihilate W_y, contradicting any such R evaluation. A selected point weight five is near rank four, so at least one opposite active restriction to W_y is zero; this again contradicts the R evaluations. Thus B(y)>=6. No global exclusion of point weight five is invoked.

## Complete finite calibration

The data checks all 1,008 literal (x,v,y) records inherited from the 336 physical rank-seven geometries, with the full S_y evaluation and annihilator identities. It independently enumerates all 49 outer six-slot support pairs surviving point floors/tightness. The near-five and nonunit-kernel implications leave 37 possible (a,b,c) patterns: six shared-five patterns, fifteen weight-two repeated-product patterns, and sixteen final all-six patterns. The six shared-five patterns all force the exact selected paired weights four/four. The final sixteen patterns have 919 necessary ordered R/K support assignments after the selected point floors and the new selected lower-six condition. This support table is a necessary relaxation and makes no existence assertion.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_minimal12_rank7_remainder_point_profile18/verify.py`.

Both freeze and ordinary round-trip replay pass. The mathematical [independent Agent2 review](ANALYTIC_INDEPENDENT_REVIEW.md) passed before the serialization correction; its pins are being refreshed. Lean composition remains pending. Current data SHA256: `73ea09b99f8aab8f0d50c450b40ca55400cde84a2d3b3dda026e01500dc9cf5a`. Current verifier SHA256: `5115e5464579c6996525437b63a9dd51b50db9ce896addfb602f8259d333e637`. The ordinary global rank interval remains eighteen to nineteen.

Root's ordinary replay caught a serialization bug after the original freeze: the Python outer-support pairs were tuples, whereas their JSON representation is lists. The verifier now constructs lists before comparing with JSON. This changes no mathematical support record; the frozen data changes only its verifier-source pin. See `serialization_correction.json`. The previous source/data pins `883a4b41...` / `b74da62e...` are superseded. The completed full512 encoder and its frozen inputs do not depend on this package and remain unchanged.
