# Rank-two output and two active G slots transfer weight ten to mu one

In the precise zero-mu SEM13 branch with C(x)=10, suppose the full three-column C_G span has dimension two and exactly two G first factors are active on the noncentral direction of the Cartan kernel plane E. Then the same original expression gives a precise mu-one SEM13 instance at another SEM input. Its outside relation is supported on at most three slots. The zero-evaluation subcase is impossible.

The result leaves full C_G rank three and the rank-two case with all three G factors active on E open. It does not exclude the entire weight-ten or mu-one branch. The earlier analytic SEM12/FLAG chain is explicit; no full factor lift, permitted repetition or zero restriction is discarded.

## Precise geometry and the tight/near pair

Use the original I5, H10, G3 partition. A_I(x)=1, A_J(x)=0, B_I annihilates W_x, C_I|W_x=P*c with c(x)=0, C_H(x)=1 and C_G(x)=0. The active A_H kernel in W_x is a two-plane E. The earlier complete active-kernel exclusions leave the Cartan SEM/SEM planes.

On E_A times W_x_B times V_C only the E-active G factors remain. The actual third flattening image is the two-plane D_E. Under the full rank-two C_G hypothesis, span(C_G)=D_E. Thus all three original C_G columns annihilate E, W_u and W_z for the two other Cartan points u,z=x+u.

The G evaluations at u and z agree because A_G(x)=0. With exactly two active G, the two A point weights sum nine. Their actual ranks are both four, so after naming the points we have A(u)=4 and A(z)=5. Exactly two I slots are active at tight u and the complementary three at near z; the same two G slots are active at both. Call the third G slot g0; it lies outside the new A_z five support.

Tightness at u makes the four active full B and C columns independent bases of Ann(W_u). In particular both active G B columns annihilate W_u. Since z lies in W_u, those B_G factors evaluate zero at z. All B_I(z) also vanish because z lies in W_x.

## If c(u)=0, both near orientations are impossible

Then c(z)=0. All outside C_I and all three C_G factors evaluate zero at u and z. The ten C_H point values at x are one, hence

`C(u)+C(z)=10`.

Both point matrices have rank four, so C(z)≤6.

At the near-five A_z slice, suppose the active B factors annihilate W_z. SEM12 closure gives exactly thirteen selected B-live slots, and all other outside C evaluations at z are zero. This is a precise zero-mu instance with third point weight at most six, contradicting the reviewed lower-eight theorem.

Suppose instead the active C factors annihilate W_z. Those are five zero C restrictions. In addition C_g0 belongs to D_E and annihilates W_z, and g0 is outside this new source-five support. Therefore there are at least six zero C restrictions among eighteen, contradicting the earlier SEM radical-live lower bound thirteen. This includes a permitted zero full C_g0 automatically.

The near-five matrix theorem requires at least one of these two orientations. Thus c(u)=0 is impossible.

## If c(u)=1, the transfer is exact

At tight u, each active outside C_i belongs to Ann(W_u), so its value C_i(u)=P_i must be zero. The original nonzero kernel P is therefore supported inside the three I slots active at z. Also c(z)=1. A C-zero orientation at z is impossible because at least one of these active outside C factors evaluates one at z. Thus the B-zero orientation holds.

Both active G B columns now annihilate W_u and W_z, and are independent. The actual Cartan identity Ann(W_u) intersect Ann(W_z)=D_E forces them to span exactly D_E. The three z-active outside B_I columns have rank two: the five original B_I span Ann(W_x) with unique relation P, while the two u-active columns complement this three-column span. The Cartan intersections inside Ann(W_x) are complementary two-planes, and D_E intersects Ann(W_x) trivially.

Consequently the five new outside B columns span Ann(W_z), with unique relation equal to P on its three I slots and zero on its two G slots. Their other C point values at z are exactly that same nonzero relation, because the active C_G annihilate E. SEM12 gives selected B-live exactly thirteen. Source A, selected B and third C at z therefore form a precise mu-one instance with every full original summand retained.

## Verification and status

The verifier reconstructs all168 ordered Cartan geometries and full annihilator identities, all possible G-activity paired point counts, and all70 outside support/kernel markers including units. The mathematical proof uses actual full tight/near matrix equality cases and the explicit earlier SEM12 and zero-mu bounds. It is not a conclusion from marker sampling or a solver result.

Run `python -B proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point10_rank2_two_G_transfer18/verify.py` after freezing. Independent review, Lean composition and production admission remain pending. The full tensor rank is still certified only in18–19.
