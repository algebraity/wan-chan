# Full orientation sums when a SEM12 six-slot remainder has rank five

Use the ordinary SEM12 point-six notation of the [full remainder-rank bound](../semisimple_minimal12_six_remainder_ranks18/README.md): selected B is twelve-live on W at semisimple x; K6 is selected x-active; R6 is its complement in J12. Opposite A_K has active radical line alpha. Put H=ker(alpha) in W, with center x. The six full C_R columns have rank at most five.

This supplement treats the conditional branch **rank(full C_R)=5**. The rank-at-most-four branches remain open. It makes no assumption on the full A_R rank, on outside factor profiles, or on equality of the two active lines.

Let lambda be the unique nonzero six-slot relation among the full C_R columns. There exist two distinct nonzero linear forms u,v on H/span(x) such that the R slots split into:

- zero-product slots, where at least one of B_j|H and A_j|H is zero;
- an orientation group G_uv, where B_j|H=u and A_j|H=v;
- an orientation group G_vu, where B_j|H=v and A_j|H=u.

Both orientation groups are nonempty. Their union is exactly the support of lambda. Their **full eight-dimensional column sums** are both one fixed actual covector:

`sum_(G_uv) C_j = sum_(G_vu) C_j = eta_alpha`.

Choose any h1,h2 in H independent modulo x. Then `eta_alpha=tau(h1,h2,-)`. It is nonzero, annihilates H, and its restriction to W is exactly alpha. No full-coordinate part of either column sum is omitted. The analogous statement with A and C exchanged holds for rank(full A_R)=5, using the active C_K line gamma.

## Proof from raw formal coefficients

Every B_R and A_R factor annihilates x. In the formal diagonal identity on H, all I and K terms disappear as in the preceding proof, giving

`sum_R [(B_j|H)(Z)(A_j|H)(Z)] C_j=0`.

Retain all three homogeneous quadratic coefficients on H/span(x), including squares. Because the full C_R column map has a one-dimensional kernel spanned by lambda, every coefficient row equals either zero or lambda. Thus there is one homogeneous quadratic f with

`(B_j|H)(Z)(A_j|H)(Z)=lambda_j f(Z)`

for every j. If f were zero, all individual products would vanish, hence the actual H x H x W restriction would vanish, contradiction. Thus f is nonzero and every lambda-active slot has two nonzero linear factors.

If f is a square l^2, uniqueness of linear factorization forces both factors on every lambda-active slot to equal l. The entire H x H x V restriction would then be `l tensor l tensor sum_(lambda) C_j=0`, again a contradiction. Therefore f has two distinct factors u,v, unique up to exchange. Over F2 their nonzero scalar multipliers are one. A lambda-active slot has precisely one of the two displayed orientations; a lambda-inactive slot has a zero factor and contributes zero on H x H x V.

Write D1 and D2 for the two full orientation sums. The column relation gives D1+D2=0. Hence the actual restriction is

`(u tensor v + v tensor u) tensor D1`.

The actual semisimple restriction on H x H x V is the same nonzero alternating two-form tensored with eta_alpha. Evaluating at inputs dual to u,v gives D1=eta_alpha, and then D2=eta_alpha. This pins every full coordinate, not merely its W restriction. It also proves both groups nonempty.

## Exact finite calibration

The verifier reconstructs all twenty-eight semisimple radicals and all seven active lines in each. It chooses h1,h2 independent modulo x, computes all eight coordinates of eta_alpha directly, and verifies the whole 3 x 3 x 8 restricted tensor table together with eta_alpha|W=alpha.

All sixteen products of two binary two-variable linear forms are stored with unreduced homogeneous square coefficients. Each square has one ordered factorization, and each of the three realizable nonsquares has exactly the two exchanged distinct-factor orientations. The irreducible quadratic has no factor pair. The zero product retains all seven ordered zero-factor cases. The proof does not use Boolean square reduction, discard zero projected factors, select a preferred absorption, or assume a chosen extension of any full factor.

This is a conditional necessary normal form for rank-five remainders, not a classification of all local SEM12 algorithms or a full point-six exclusion. It uses no FLAG-five, global minimum-six or global lower-eighteen premise. Independent review and Lean composition are pending. No solver or production action is involved.

Independent review passes (1.241s; full eta coordinates, raw factorization fibres, arbitrary kernel-row preimages and orientation-sum identities). Frozen primary data/source and original receipts are unchanged. Lean composition remains pending.
