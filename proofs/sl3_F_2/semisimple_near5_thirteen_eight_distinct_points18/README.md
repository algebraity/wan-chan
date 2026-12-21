# Distinct kernel points in the balanced SEM13 weight-eight branch

Let an ordinary at-most-eighteen decomposition of the actual sl3(F2) tensor have the balanced SEM13 support at a semisimple rank-four input x. Thus B is thirteen-live on W=ker(M_x), its five outside slots I are exactly the common A_x and C_x supports, and the remaining thirteen slots J have A_j(x)=C_j(x)=0. Suppose B(x)=8, with active set K8 inside J and remainder R5.

The reviewed [balanced lower-eight theorem](../semisimple_near5_thirteen_balanced_point_lower8_18/README.md) and its active-rank corollary imply that both active opposite restrictions to W have rank exactly two. Call their two-dimensional covector spaces P_A and P_C. Each annihilates x. The full outside opposite spans have rank five, contain Ann(W), and have common kernels H_A,H_C of dimension three in W avoiding x. They retain every full outside factor extension.

The intersections

`H_A intersect Ann_W(P_A) = <y_A>`,

`H_C intersect Ann_W(P_C) = <y_C>`

are one-dimensional. The two-dimensional active kernels contain x, while the outside kernels avoid x; hence dimension counting gives exactly one nonzero point in each intersection. Both points have actual contraction rank four, and **y_A differs from y_C**.

This is only a necessary balanced-point-eight condition. Complementary points y_C=x+y_A, and therefore equal active kernel planes, are explicitly allowed. No universal SEM13 impossibility, global minimum six, universal no-FLAG-five, global lower-eighteen or complete SEM12 frontier is used.

## Each point has actual rank four

At A=y_A every I factor vanishes by the definition of H_A, and every K factor vanishes by the active kernel condition. Only the five R terms can produce the actual matrix M_(y_A). A nonzero actual contraction has rank four or six, so it must have rank four. The same argument works at C=y_C. No restricted thirteen-term minimality is assumed.

## A common point would force the excluded profile (5,4,5)

Assume both points equal y. Then both A_y and C_y supports lie in the same R5. Both weights are at least four. If one weight were four, tightness would force the other family's four active factors to annihilate W_y, hence y. That family would have weight at most one in R5, a contradiction. Thus both outer supports are exactly all five R slots.

Apply the near-rank-four radical-defect inequality to the A_y five-term slice. The active C restriction to W_y is nonzero because every C_r(y)=1. The sum of the two active opposite radical ranks is at most one; therefore every B_r, r in R, annihilates W_y. In particular B_R(y)=0. Outside B_I annihilates W, so B_I(y)=0 as well. Only K contributes to B(y). Every selected K factor evaluates to one at x, while every selected R/I factor evaluates to zero there. Consequently

`B(y)+B(x+y)=8`.

Both actual point floors are at least four, so B(y)=B(x+y)=4. The full point profile at y is (5,4,5).

If y is FLAG, this contradicts the reviewed [FLAG (5,4,5) obstruction](../flag_near5_tight_four_obstruction18/README.md). If y is SEM, the five R selected factors vanish on W_y, so B is at most thirteen-live there. The inherited SEM lower bound gives twelve or thirteen. Twelve is excluded by the [SEM12 point-four theorem](../semisimple_minimal12_tight4_obstruction18/README.md). At thirteen the zero-on-W_y set is exactly R, which is also both opposite point supports. This is a balanced SEM13 instance at y with selected point weight four, contradicting the same reviewed balanced lower-eight theorem. Thus equal kernel points are impossible.

The use of the balanced lower-eight theorem at a second input is not circular: that theorem excludes selected weights four through seven by outside-kernel pencil bounds and contains no distinct-kernel-point premise.

## Complete physical cover and allowed complementary controls

For every actual SEM input the data enumerates all eight possible full outside three-dimensional kernels avoiding x and all seven rank-two active covector spaces annihilating x. The resulting 56 single-source choices cover every full factor configuration. Each of the fourteen nonzero points other than x occurs four times. Twenty choices have a rank-six point and are excluded by the five-term support bound. The remaining 36 choices have rank-four points.

The full 36×36 ordered pair set consists of 144 equal-point pairs excluded by the proof and 1,152 distinct-point pairs retained. Exactly 96 retained pairs are complementary. Their points commute and their active kernel planes coincide; they are deliberately not excluded. The corresponding canonical example uses x64 with complementary SEM points128 and192. No rank-ten pencil assumption is made about that example.

Across all 28 inputs the frozen table contains 1,568 single-source choices, 560 rank-six-point rejections, 4,032 excluded equal-point pairs, 32,256 retained distinct-point pairs and 2,688 retained complementary pairs. The support calibration separately checks all five-slot outer supports after the point floors/tightness and all seventy eight-slot selected supports giving paired weights four/four. These are necessary support configurations, not full tensor algorithms.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_near5_thirteen_eight_distinct_points18/verify.py`. Independent review and Lean composition remain pending. The global ordinary rank interval remains eighteen to nineteen.

Current frozen data SHA256: `a8afb69f6062a6a3d9acbd2b7412b29feec8a36fca1f2f4c32cffa835cb2ca63`. Current frozen verifier SHA256: `5518fb4ccfe64202028f5097b0699f441d45c7540faee4e4f96431504bca77ba`. Both freeze and ordinary round-trip replay pass.

The original Python ordered-pair records were tuples, while JSON loads them as lists. Following root's analogous round-trip finding in the rank-seven point-profile package, these records now construct lists directly. No mathematical record changes; the data changes only its verifier-source pin. The previous pins `8fc04f02...` / `5d4ef0e9...` are superseded. See `serialization_correction.json`; independent review uses the current pins.
