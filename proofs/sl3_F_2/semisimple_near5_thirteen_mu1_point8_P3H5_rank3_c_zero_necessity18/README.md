# The full outside lift vanishes at the common first point

In the precise binary mu-one, semisimple thirteen-live, other-point-eight P3/H5 active-(1,2) form with full original A_H rank three, let t be the unique physical common kernel of the original I/H first factors. Then the original full outside lift satisfies **c(t)=0**. This necessity holds for every possible rank-four t, including both semisimple and FLAG points. It does not assume either value of the projected P5 offset or a particular point weight at t.

All covectors below are original full factors. No projected factor or full lift is replaced. This is a local necessity; the global certified ordinary rank interval remains 18–19.

## The original full form supplies two physical subspaces

Use the [complete rank-three kernel form](../semisimple_near5_thirteen_mu1_point8_P3H5_rank3_kernel_form18/README.md). At the semisimple center x, put W=W_x and N=Ann(W). The original H first factors span a three-space S in N. The full I/H first span has unique physical kernel t in W, with t different from x and M_t of rank four. The full middle G span F has dimension six, contains the actual three-dimensional middle image D of the double-W restriction, and restricts to all four dimensions on W. Since G alone supplies the full A=t contraction, N_t=im(M_t) is contained in F.

Consequently the physical common kernel K=Ann(F) has dimension two, is disjoint from W except at zero, and lies in

`R=W_t intersect Ann(D)`.

For every actual rank-four t in W different from x, the literal actual R has dimension three and intersects W in the line span(x). Hence K is one of its four two-dimensional complements of that line. These are complete physical possibilities, independently of any G factor assignment.

The original P3 full formulas are

`C_P=[c+U2,c+U3,c]`,

`A_P=[c+d+U2+s0,c+d+U3+s1,c+d]`,

where s0,s1 are in S, U0,U1 belong to S, and U0,U1,U2,U3 span N. The full middle P columns sum to zero. In particular the last original A_P factor annihilates t, giving c(t)=d(t).

## Alternation uses the same original d at every kernel input

Fix v in K and restrict both outer physical inputs to Ann(S). The G terms vanish because their original middle factors kill v. The H terms vanish in the first input, and the two L terms vanish in the third input because their original third factors U0,U1 belong to S. Only P remains.

The three original middle P evaluations have weight zero or two. If their weight is zero the actual restricted matrix M_v is zero. Otherwise let p,q be the two active positions, write z=[U2,U3,0], a=c+z_p and k=z_p+z_q. Modulo the full S the original expression is exactly

`(a+d) tensor a + (a+k+d) tensor (a+k)`.

Its formal diagonal is k(k+d). The actual tensor is alternating, so this polynomial is zero. If k is nonzero modulo S, the polynomial ring is a domain and d=k modulo S. Since k and S lie in N, this forces the original full d into N, hence d(t)=0. Therefore a proposed c(t)=1, together with c(t)=d(t), forces k=0 modulo S at every v in K.

Equivalently M_x(v) belongs to S for every v in K: the two omitted outside coefficients only add U0,U1, already in S. When k=0 modulo S the two original displayed products coincide and cancel. Thus the same proposed c(t)=1 forces

`tau(v,a,b)=0 for all v in K and a,b in Ann(S)`.

This is a necessity of the full original decomposition, rather than an assumption about projected G products. The one original d is retained throughout. The formal polynomial argument can also be checked directly: two nonzero binary linear forms have a common input at which both equal one. No reduction of polynomial squares is used.

## Every physical candidate has a positive coefficient

The verifier reconstructs the physical possibilities from the literal tensor, without importing a previously filtered middle-span list. At canonical x=64 there are nine allowable rank-four t points. For each, R has dimension three, its intersection with W is precisely span(x), and all four K complements are enumerated. The map v to M_x(v) is injective on K because K intersects W trivially. Its image is therefore a plane in the four-dimensional N.

There are exactly three S hyperplanes of N containing that plane. Thus all candidates consistent with the proposed c(t)=1 are exactly

`9 times 4 times 3 = 108`.

For each candidate the data gives actual physical inputs v in K and a,b in Ann(S) with literal coefficient tau(v,a,b)=1. These positive coefficients contradict the necessary zero restriction above. The complete cover includes 72 semisimple-t and 36 FLAG-t cases. It retains all fifteen possible S hyperplanes before the M_x(K) containment cut, for 540 raw contexts.

All twenty-eight exact simultaneous tensor transports are verified on every one of the 512 coefficients, and every positive witness is transported and recalibrated literally. This yields 3,024 actual center/t/K/S positive witnesses. Every full original configuration lies in this cover; the cover may include configurations ruled out by other normal-form facts.

Hence c(t)=1 is impossible and **c(t)=0** is necessary. Offset and point-weight exclusions are composed separately.

## Replay and scope

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. The checker also calibrates the eight scalar diagonal identities and all 961 pairs of nonzero five-variable binary linear forms, retaining a positive common-input witness for each. Independent semantic review, root replay, actual Lean composition and production admission remain separate gates. No solver, CNF, proof history, extension-field rank or global rank-nineteen claim is made.
