# A regular full-G kernel fixes the P4/H3 frame and radical line

In the precise mu-one point-seven P4/H3 full-coordinate normal form, suppose a regular actual input v has every full selected G factor zero. Also assume v belongs to D perp outside W, where D is the three-dimensional full output image of tau(W,W,-). Then all five selected outside factors evaluate one at v, and the radical line alpha of A_H is uniquely determined by an actual image-plane equation whenever it is possible at all.

Among the 840 full outside B frames, only 216 can have any such regular kernel. Each permits only one alpha and at most the pair v,v+x. The other 624 frames have no regular kernel in D perp outside W. This does not exclude a full G span of smaller dimension, a nonregular kernel, or the remaining P4/H3 completion branch. No global rank or minimum-six assertion follows.

## Precise retained setup

Use the [reviewed full-coordinate form](../semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/README.md). At canonical x=64, W has ordered basis [1,4,64,128], N=Ann(W) has basis [2,8,16,32], and D has basis [1,4,128]. The full input kernel D perp has 32 points; its 30 points outside W consist of six FLAG, six SEM and eighteen regular inputs.

Order the outside I5 as [i0,P1,P2,P3,P4]. Its selected factors B0,...,B4 span N, with the unique relation B1+B2+B3+B4=0. Let U0,...,U3 be the actual full dual columns for the basis B0,...,B3 in M_x. The full C outside factors are

`C_I=[U0,c+U1,c+U2,c+U3,c]`.

The A_P restrictions are `s+zeta_j*alpha` for j=1,2,3 and `s` for j=4, where s is the restriction of c+d and s(x)=1. The A_i0 factor e0 also has e0(x)=1. All A_H restrictions are multiples of the nonzero alpha, and their full span has dimension two. Here alpha(x)=0. No full N lift is discarded.

The present theorem assumes v in D perp outside W. A separate proof that D is contained in span(B_G) can supply that premise for an arbitrary common G kernel; this package does not assume or depend on that forthcoming domain-cover theorem. Consequently there is no dependency cycle.

## All five outside factors must act

Contract the full tensor in selected B mode at v. The G terms vanish by hypothesis. The H contribution has matrix rank at most two, because its full A columns span a two-plane. If p outside I factors act, the complete contraction has rank at most p+2. The actual regular contraction has rank six, so p>=4.

The P4 relation forces an even number of the four P factors to evaluate one at v. The only possible supports of size at least four are therefore P4 itself and all I5. Suppose only P4 acts.

Let H_alpha be ker(alpha) inside W. It has dimension three and contains x. On H_alpha all four A_P restrictions coincide with s, while all A_H factors vanish. Thus the actual matrix restricted in A mode to H_alpha is

`s|H_alpha tensor (C_P1+C_P2+C_P3+C_P4)`

and has rank at most one.

For all eighteen actual regular v in D perp outside W, the literal radical intersection rad(M_v) intersect W has dimension one. Therefore its intersection with H_alpha has dimension at most one, and the restricted map on the three-space H_alpha has rank at least two. This contradicts the preceding rank-one bound. Hence all five B_I factors evaluate one.

No positivity of an unexamined full factor, optimality, SEM global-live bound or local rank-ten classification is used after the precise full-form hypotheses.

## The full actual image plane is forced

When all I5 acts, the same restricted contraction is exactly

`M_v|H_alpha = e0|H_alpha tensor U0 + s|H_alpha tensor (U1+U2+U3)`.

The two displayed full output columns are independent. The actual restricted map has rank at least two, and this expression has rank at most two. Its full image is therefore

`M_v(H_alpha)=span(U0,M_x(v))`.

The equality uses full covectors: M_x(v)=U0+U1+U2+U3. It is not an equality of their projections on W.

For a fixed frame, all five B_I values one fix v modulo W. In D perp this leaves exactly a pair v0,v0+x. The verifier computes both physical inputs directly and checks that their actual ranks agree. There are 336 frames for which the pair is rank four, so none can supply a regular v. Of the other 504 frames, 288 have no alpha satisfying the full image-plane equation and 216 have exactly one. Both members of an allowed pair have the same action on W, since M_x vanishes there.

The uniqueness also has a dimension explanation. The actual map M_v on W has rank three with a one-dimensional kernel. A specified rank-two image plane has a unique three-dimensional full preimage in W. If this preimage contains x, its annihilating W line alpha is unique.

## Additional full-lift-safe linear restrictions

In each of the 216 retained cases, the independent full columns U0 and U1+U2+U3 uniquely determine the two restrictions e0|H_alpha and s|H_alpha by the actual matrix equation. The data record all eight values of both restrictions. Each restriction has exactly 32 complete full eight-bit covector lifts, all with the required value one at x. Thus the new condition leaves each full covector five free bits: four N-lift bits and one extension bit off H_alpha. It never replaces full equality by projected equality or fixes arbitrary extensions.

All full G selected factors, G opposite factors and remaining tensor equations are otherwise untouched. Passing the image-plane condition is only a necessary test, not a local or global algorithm.

## Exact calibration and status

The verifier checks all 30 physical candidate points, all eighteen regular radical intersections and all 126 actual H_alpha images. It uses all 840 retained full outside frames, all outside evaluation masks, every allowed pair v0,v0+x, and all seven possible W lines. There are 1,728 explicit forced-restriction truth entries. The actual twenty-eight SEM transports are checked on all 256 inverse inputs and 14,336 full tensor coefficients; no arbitrary physical GL4 normalization is used.

Data SHA256: `1118385630789ad276d57bd6f8a8d4b22e509822db6b1ed9ba7b4326deb225a7`.
Verifier SHA256: `b744f0edad32810962755e29dbdf509cff1cdc014e55f79381357d964506a884`.

Run `PYTHONDONTWRITEBYTECODE=1 python -B proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P4H3_regular_G_kernel18/verify.py`.

Initial freezing and ordinary JSON round-trip replay pass. Independent review and Lean formalization are pending. No production or solver action is included. The certified full ordinary F2 rank interval remains 18–19.
