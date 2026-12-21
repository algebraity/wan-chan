# Offset-zero common-point weight five is impossible

The precise binary mu-one point-seven P3/H4 form cannot have offset m(t)=0 and original first point weight A(t)=5 at its unique physical I/H first-kernel point. This closes the entire weight-five case, without assuming a zero-P or nonzero-P old stratum and without transferring to an open target. Whole-P3/H4 composition is a separate gate, and the certified global rank interval remains 18–19.

All arguments use original full ordinary factors. Projected zero products in either orientation, repeated projected products and arbitrary radical lifts remain included.

## Both inactive projected groups must be occupied

Let K5 be the original A(t)-active G slots and Z4 their original complement in G9. The [offset-zero active-rank theorem](../semisimple_near5_thirteen_mu1_P3H4_offset_zero_high_point_obstruction18/README.md) gives full B_K rank four. Its actual contraction image is N_t, also of dimension four, so the two spaces coincide. Every original B_K consequently annihilates both t and the old x.

The full P5 group theorem writes every occupied projected pair as (r,r+m), with full original middle group sum delta(r)+tau. At offset zero, exactly two of the six possible first points are inactive at t and four are active. Any occupied active group lies entirely in K, so its full group sum has t evaluation zero. Since delta(r)(t)=r(t)=1 there, tau(t)=1.

If five points are occupied, their common full parameter is delta(r0) for the missing point r0. The equation tau(t)=1 forces that missing point to be active. Thus in both the five- and six-group cases, both inactive projected points are occupied. Their nonzero first factors are distinct, hence independent over F2, and their third factors r+m are nonzero as well. Each occurs in an original Z slot. Zero-product slots cannot remove these two positive original witnesses.

## The original selected middle point has weight at most seven

Every original B_I annihilates W_x and hence x. Every original B_K also annihilates x, as just proved. Therefore B(x) is supported on the original H4 and Z4. The original nonzero H point word is a full relation of the four first factors [v,v+u,u,u], whose nonzero relation weights are two, three and three. Thus H contributes two or three point slots, and

`4 <= B(x) <= 7`.

The lower bound is the actual matrix rank four. At least one active original H slot is present in every case, and each such third factor has C_H(x)=1. It lies outside N_x=Ann(W_x), because x belongs to W_x.

If B(x)=4, tightness would put that active third factor in N_x. This is impossible.

If B(x)=5, Sylvester forces one active opposite span to have dimension four and equal the actual image N_x. The active third span contains an odd C_H and therefore has dimension at least five. Thus every active first factor lies in N_x. At least two original Z slots are active, since at most three H slots are active. These two original A_Z radical zeros, together with the four original A_H radical zeros, contradict the semisimple live-thirteen floor for the original A family. Therefore B(x)=5 is impossible as well.

## Weight six forces a positive inactive third factor to vanish

If B(x)=6, at least three of the four original Z slots are active. At most one Z slot is inactive. Since the two occupied inactive P5 groups have original witnesses in distinct Z slots, at least one such witness is active. Its projected first and third factors are both nonzero.

The active full first span contains the intrinsic image N_x of dimension four and this witness's first covector outside N_x. Hence its dimension is at least five. The active full third span contains N_x and an active C_H with C_H(x)=1, so it too has dimension at least five. For six terms expressing the actual rank-four matrix, Sylvester gives the sum of these two dimensions at most ten. Both dimensions must therefore be exactly five.

The active third span is N_x plus an odd C_H direction. Its evaluation-zero subspace at x is exactly N_x. Every original C_G, including the active positive witness, has C_G(x)=0. Thus that witness's full C factor belongs to N_x and its projected third factor on W_x is zero. This contradicts its positive occupied P5 third factor.

## Weight seven gives the same contradiction

If B(x)=7, exactly three original H slots and all four Z slots are active. Both occupied inactive P5 first factors occur in the active expression. They are independent after restriction to W_x. Together with the intrinsic full image N_x, they force the full active first span to have dimension at least six.

The active third span again has dimension at least five, containing N_x and an odd C_H. Sylvester for the seven-term rank-four expression gives its dimension at most five. It is exactly N_x plus one odd direction. Every active C_Z, having value zero at x, lies in N_x. Either of the two occupied inactive P5 third factors now contradicts this conclusion.

All four possible original middle point weights fail. This excludes the assumed offset-zero weight-five case.

## Complete calibration and scope

The verifier pins the complete original P3/H4 form, full group/code theorem, original active-rank theorem and semisimple live-thirteen theorem. It checks all 17,640 full multiplicity/offset-zero point contexts: 5,292 missing-inactive contexts are incompatible with tau(t)=1, and all remaining 12,348 contexts contain both independent inactive projected groups. It separately records all 105 occupied-support contexts, all 48 original H/Z middle point support cases, all 108 positive active-slot witnesses for weight six, all 24 positive independent-slot witnesses for weight seven, and all 252 actual N_t image calibrations. The Sylvester implications are checked for every possible numerical span rank.

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. No solver, CNF, retained proof history, global minimum-six premise or extension-field assertion enters this proof. Independent review, root replay and Lean composition remain separate gates.

Independent semantic and complete original-factor review: PASS. See [the full independent review](INDEPENDENT_REVIEW.md) and the separate `independent_audit.py` / `independent_audit.json`. Frozen primary source, data and original verification receipt were preserved.
