# A rank-four common G kernel activates exactly two circuit slots

In the precise reviewed mu-one point-seven P4/H3 form, let an actual rank-four input v annihilate all ten full selected G factors. Then **exactly two of the four selected outside circuit factors B_P evaluate one at v**. The selected factor at the fifth outside slot i0 may evaluate zero or one. Equivalently the full outside selected support has size two or three, with its P part always of size two.

This is a necessary full-completion support condition. It does not exclude these remaining supports or the full-rank-eight G alternative. It assumes no G-rank-seven premise, global minimum six or FLAG-no-five theorem. Every original full factor lift remains covered. The global ordinary F2 rank interval remains 18–19.

## Precise setup

Use the immutable [P4/H3 full-coordinate form](../semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/README.md) and revision two of its [independent-alpha/beta full-domain theorem](../semisimple_near5_thirteen_point7_P4H3_diagonal_domains18/README.md). They give D contained in the full selected span B_G and rank(B_G restricted to W)=4. Therefore a nonzero common G kernel lies in D perp outside W.

Canonical x=64 has radical W=[1,4,64,128], N=Ann(W)=[2,8,16,32] and actual full output D=[1,4,128]. There are twelve actual rank-four inputs in D perp outside W: six FLAG and six SEM. For every one of them, W intersects W_v in a two-plane, so

`dim(N+Ann(W_v))=6`.

Order I=[i0,P1,P2,P3,P4], H=[H0,H1,H2]. The selected outside columns B0,...,B4 have rank four and B1+B2+B3+B4=0. Their actual full dual columns U0,...,U3 form a basis of N. Put u0=U0, U_sum=U1+U2+U3. The full form is

`A_H=[u0,a,a+u0]`,

`B_H=[b+du,b+dv,b]`,

`du=B0+sum epsilon_j Bj`, `dv=sum zeta_j Bj`,

`C_I=[u0,c+U1,c+U2,c+U3,c]`,

`A_i0=e0`, `A_P4=s`,

`A_Pj=s+Uj+epsilon_j*u0+zeta_j*a` for j=1,2,3.

Here a is any full vector in Ann(x) outside N, e0,s,c have value one at x, zeta is nonzero, and the three original C_H columns are arbitrary full point-one covectors. Their full lifts are independent. The W restrictions alpha=a restricted to W and beta=b restricted to W remain independent choices.

## The possible outside supports

Because v is outside W and the selected outside columns span N, at least one B_I evaluates one. The P circuit has even evaluation sum, so its support has size zero, two or four. If the P support is zero, only i0 can act in I. The entire matrix M_v would then be a sum of one I product and H products whose full A span has dimension two. Its rank is at most three, below the actual rank four. Thus the P support is nonzero.

It remains to rule out P support four, with delta=B0(v) equal to zero or one. The active outside support is P4 or all I5, respectively. All G terms vanish at v by hypothesis.

## All three H factors must act when all P factors act

The four full A_P columns span a four-space disjoint from the full H two-plane span(u0,a). Indeed s has value one at x. The three differences A_Pj+s have independent U1,U2,U3 components; no nonzero combination belongs to span(u0,a), because U0,...,U3 are a basis of N and a is outside N. Adding one H column therefore gives A rank at least five; adding any two gives rank at least six.

If delta=0, every active C span contains L=span(U1,U2,U3), since all four C_P columns act. Its span also contains the actual image Ann(W_v). As L is a three-space in N and N intersects Ann(W_v) in dimension two, the active C span has dimension at least five.

If delta=1, every active C span contains the full C_I span, hence N, and also Ann(W_v). Its dimension is at least six. Thus the two cases have the uniform lower bound rank(C_active)>=5+delta.

Let m be the number of H selected factors acting at v. If m=0, the active C span has at most 4+delta columns, below the preceding 5+delta lower bound. If m=1, active A rank is at least five and C rank at least 5+delta, on 5+delta terms. Sylvester gives matrix rank at least five. If m=2, active A rank is at least six and C rank at least 5+delta, on 6+delta terms. Sylvester again gives rank at least five. All contradict actual rank four.

Hence m=3 and B_H(v)=[1,1,1]. Since B_P(v)=[1,1,1,1], the full H formulas imply

`b(v)=1`, `du(v)=dv(v)=0`,

`parity(epsilon)=delta`, `zeta in {3,5,6}`.

Every possible original epsilon and zeta satisfies exactly these necessary parity conditions; no branch is omitted.

## An affine full-matrix relaxation excludes both supports

Put q=delta*u0+U_sum=M_x(v), U_epsilon=sum epsilon_j Uj, and U_zeta=sum zeta_j Uj. Expanding the active outside products as ordinary polynomials gives

`sum_(active I) A_i tensor C_i`

`= delta*e0 tensor u0 + s tensor U_sum + q tensor c`

`  + sum_(j=1..3) Uj tensor Uj`

`  + u0 tensor U_epsilon + a tensor U_zeta`.

The verifier checks all 1,536 scalar coefficient identities, covering both delta values, all four admissible epsilon values, all three zeta values and every full matrix entry. Repeated-variable monomials remain separate; no Boolean square reduction is used.

All H terms act, contributing

`u0 tensor C_H0 + a tensor C_H1 + (a+u0) tensor C_H2`.

Absorb U_epsilon and U_zeta into C_H0 and C_H1. Both shifts are in N and preserve value one at x. Therefore M_v must lie in an affine space with five arbitrary full point-one covectors if delta=0 and six if delta=1. They have 35 or 42 independent bits. No additional radical, common-span or live constraint is imposed in this relaxation.

With physical covector x=64 chosen as the point-one origin, the affine origin is

`K = x tensor q + q tensor x + sum_(j=1..3) Uj tensor Uj`.

For each of the seven physical basis vectors n of Ann(x), the homogeneous generators are

`delta*(n tensor u0)`, `n tensor U_sum`, `q tensor n`,

`u0 tensor n`, `a tensor n`, `(a+u0) tensor n`.

The first family is omitted for delta=0. The ordinary full M_v equation imposes membership of M_v+K in the span of these 35 or 42 matrices.

For every physical frame/input/full-a case, the frozen data provide an explicit 64-bit linear functional taking value one on M_v+K and zero on every generator. Replay checks those positive pairings directly; it does not infer inconsistency from a Gaussian negative rank result. Initial generation uses elimination only to find the witnesses.

There are 672 outside-frame/input cases for each delta. For every one of these 1,344 cases all seven alpha values and all sixteen full N lifts of a are retained. The eight representatives exchange a with a+u0; replay separately checks both partners against the same separator. Altogether there are 75,264 positive separators, 150,528 full-a memberships and 5,795,328 zero generator pairings. No earlier image-plane filter or partial control is used to prune this cover.

Both P4 and I5 outside supports are therefore impossible. The P support must have size two, completing the stated necessary support reduction.

## Exact coverage and status

The verifier reconstructs the entire twelve-point actual rank-four kernel set, all 840 full outside B frames and all selected evaluation supports. Their sizes one through five occur 672, 4,032, 4,032, 672 and 672 times. The first size is ruled out by the rank-three argument; the last two by the static affine certificates. The middle two are retained.

All twenty-eight actual SEM forward/inverse transports are checked on every inverse input and all 14,336 full tensor coefficients. Full factor pullback is bijective, so the canonical proof applies to every actual SEM input. No arbitrary physical GL change or outside-source correctness premise is used.

Data SHA256: `0304fadd65a5f7670a061bd3c39ea9720fcea75a891b46ec07927910685d805a`.
Verifier SHA256: `6ad0170c76ed82748d68c9109352c9ff69ca588a60d913f3efbf2604027b8881`.

Run `PYTHONDONTWRITEBYTECODE=1 python -B proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P4H3_rank4_G_kernel_support18/verify.py`.

Initial freeze and ordinary JSON-round-trip replay pass in 13.856 and 13.460 seconds. Independent review passes in 12.679 seconds; see [the independent review](ANALYTIC_INDEPENDENT_REVIEW.md). The audit source is `ef608d1f494aec9d1234d64a5210b4f0b26c247c3012adf22c50e7c99fb38586` and receipt is `eff679809683ebd516840bfeebff73cf1f48c8a0830243041bfe71416f82ee9e`. Lean composition remains pending. No solver, production or global-rank change is included. The remaining rank-four kernel supports and full G rank eight remain open.
