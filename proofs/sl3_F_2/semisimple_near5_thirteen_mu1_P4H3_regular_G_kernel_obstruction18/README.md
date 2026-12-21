# No regular common G kernel in the point-seven P4/H3 form

In the precise reviewed mu-one SEM13 point-seven P4/H3 full-coordinate form, **no regular actual input can annihilate all ten full selected G factors**. This is a full-tensor completion obstruction, with every opposite full lift retained. It does not assume that the full G span has rank seven.

Together with the separately reviewed full-G-rank-at-least-seven theorem, it leaves twelve rank-four kernel hyperplanes or the full rank-eight alternative. Neither remaining alternative is excluded here. The global ordinary F2 interval remains 18–19; no extension-field classification or global rank claim follows.

## Setup and frozen ancestors

Use the [full P4/H3 form](../semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/README.md), its [regular-kernel image-plane condition](../semisimple_near5_thirteen_mu1_P4H3_regular_G_kernel18/README.md), and revision two of the [full-G domain theorem](../semisimple_near5_thirteen_point7_P4H3_diagonal_domains18/README.md). The last theorem supplies D contained in span(B_G) and full radical span(B_G restricted to W) of dimension four. Consequently a nonzero common full-G kernel v lies in D perp outside W.

At the canonical SEM input x=64, W has ordered basis [1,4,64,128], N=Ann(W) has basis [2,8,16,32], and D has basis [1,4,128]. Write I=[i0,P1,P2,P3,P4] and H=[H0,H1,H2]. All full B_G(v) are assumed zero, and v is regular, of actual matrix rank six.

The full outside B frame B0,...,B4 has rank four, with B1+B2+B3+B4=0. Its actual dual columns U0,...,U3 are defined by

`M_x = sum_(j=0..3) Uj tensor Bj`.

Put u0=U0, U_sum=U1+U2+U3, and q=u0+U_sum. These full covectors belong to N. The full form gives

`A_H=[u0,a,a+u0]`,

`B_H=[b+du,b+dv,b]`,

`du=B0+sum epsilon_j Bj`, `dv=sum zeta_j Bj`,

`C_I=[u0,c+U1,c+U2,c+U3,c]`,

`A_i0=e0`, `A_P4=s`,

`A_Pj=s+Uj+epsilon_j*u0+zeta_j*a` for j=1,2,3.

Here e0,s,c are arbitrary full covectors with value one at x; a annihilates x and has nonzero W restriction alpha; zeta is nonzero. Every C_H column is also an arbitrary full covector with value one at x. These formulas retain the original full coordinates. No projected equality is substituted for a full equality.

The previous regular-kernel theorem forces every B_I(v)=1. It leaves exactly 216 of the 840 physical outside frames, one alpha per retained frame and the two actual inputs v,v+x. The present verifier binds those immutable records and checks their required actual matrix identities anew.

## All three H terms act at v

Let m be the number of H selected factors evaluating one at v. Since G vanishes, the selected point support has size 5+m.

For m=0 the matrix rank is at most five, below the actual rank six. For m=1 this is a tight six-term expression, so every active C column annihilates the actual radical W_v. The C_I span contains N. Since v belongs to W_v, this would force N(v)=0 and hence v in W, a contradiction.

For m=2 the full active C span again contains N. Any two of the three full H A columns span their full two-plane. Thus the active A span contains all A_IH, in particular the image N of the actual C=x contraction. Because v is outside W, both opposite active radical restrictions are nonzero. The near rank-six slice on seven terms has total radical defect at most one, which cannot accommodate both positive restrictions.

Therefore m=3: B_H(v)=[1,1,1]. The full H formulas and B_I(v)=[1,1,1,1,1] now imply

`b(v)=1`, `du(v)=dv(v)=0`,

`epsilon in {1,2,4,7}`, `zeta in {3,5,6}`.

These are exactly the odd epsilon and nonzero even zeta choices. No full lift has been fixed in making this deduction.

## The requested full-span and single-product consequences

Both full opposite IH spans contain N and the actual image Ann(W_v). The literal radical intersection W intersect W_v is the line spanned by a nonzero actual rank-four input t. Thus N+Ann(W_v)=Ann(t) has dimension seven. The rank-six contraction on eight terms has total radical defect at most two; both opposite restrictions are positive, so each has rank one. Consequently

`span(A_IH)=span(C_IH)=N+Ann(W_v)=Ann(t)`.

This is a statement about full covectors. In particular both opposite families have the same unique IH input kernel t.

The reviewed full double-W identity is

`Phi = alpha tensor dv tensor (c_W+h1) + alpha tensor b tensor (h1+h2)`,

where hi=C_Hi restricted to W. Since v is in D perp, the actual tensor on W by v by W is zero. Substituting dv(v)=0 and b(v)=1 gives h1=h2. Therefore the outside IH double-W contribution is the single product

`Phi = alpha tensor dv tensor (c_W+h1)`.

Only the restrictions h1 and h2 are equal: the full difference C_H1+C_H2 remains an arbitrary member of N. Similarly, no full equality between c and a H column is claimed.

The data record all sixteen full lifts of a for each retained frame, eight representatives paired by a exchanged with a+u0, both regular input normal forms and the exact seven-dimensional common span. Each c satisfying c(x)=1,c(t)=0 has all 64 full preimages; the two previously forced restrictions of e0 and s each have 32 full preimages. For every one of the seven nonzero beta restrictions, all eight full b lifts satisfying b(v)=1 are retained. These 79,488 memberships are calibration of the necessary normal form, not a claim that its parameters give an algorithm.

## A full affine slice contradiction

A stronger relaxation now excludes every retained case. The preceding common-span and projected H equalities need not be imposed for this last step.

For odd epsilon and even zeta, expand the five outside opposite products as ordinary polynomials. Put U_epsilon=sum epsilon_j Uj and U_zeta=sum zeta_j Uj. Then

`sum_I A_i tensor C_i`

`= e0 tensor u0 + s tensor U_sum + q tensor c`

`  + sum_(j=1..3) Uj tensor Uj`

`  + u0 tensor U_epsilon + a tensor U_zeta`.

The four common s tensor c terms cancel. The a tensor c terms cancel because zeta is even, and the u0 tensor c coefficient is one because epsilon is odd. This is an ordinary polynomial identity, retaining repeated-variable monomials; no Boolean square reduction is used.

All H terms act at v, so add

`u0 tensor C_H0 + a tensor C_H1 + (a+u0) tensor C_H2`.

Absorb the two known N shifts by replacing C_H0 with C_H0+U_epsilon and C_H1 with C_H1+U_zeta. These remain completely arbitrary full point-one covectors, since N annihilates x. Thus the necessary actual matrix M_v belongs to an affine space with six arbitrary full point-one covectors

`e0, s, c, C_H0+U_epsilon, C_H1+U_zeta, C_H2`.

Each has seven free bits, giving 42 bits with no additional restrictions. Enlarging to all these possibilities preserves every original full factor and makes the obstruction stronger.

Using the physical covector x=64 as an origin for each point-one covector, the affine origin is

`K = x tensor q + q tensor x + sum_(j=1..3) Uj tensor Uj`.

For the physical seven-vector basis n of Ann(x), the 42 homogeneous generators are precisely

`n tensor u0`, `n tensor U_sum`, `q tensor n`,

`u0 tensor n`, `a tensor n`, `(a+u0) tensor n`.

For every retained frame, each of its two regular inputs and each of its eight full a representatives, the data give an explicit 64-bit linear functional L such that

`L(M_v+K)=1`, while `L(g)=0` for every homogeneous generator g.

There are exactly 216 times 2 times 8 = 3,456 such positive separator witnesses. The verifier also checks every generator for the partner a+u0, so all sixteen full a lifts are covered without trusting a quotient argument. The 290,304 zero generator pairings and the 3,456 positive target pairings directly prove inconsistency. Gaussian elimination is used only to find the separators during initial generation; negative rank computations or Gaussian completeness are not premises of replay.

## Physical coverage and status

All twenty-eight actual SEM forward/inverse transports are retained. The verifier checks every inverse input and all 14,336 actual tensor coefficients. Full covectors transform bijectively, so the canonical contradiction covers every actual SEM input. All whole-term frame permutations come from the previously reviewed full form; no arbitrary mode GL4 or input GL8 normalization is introduced.

The verifier also checks the outside expansion in all twelve epsilon/zeta cases, coefficient by coefficient in eight full formal vectors, for 768 ordinary scalar polynomial identities. Repeated-variable products are explicitly preserved.

Data SHA256: `a2deecffe5bed18e814e3ed97eddbcf957c705978f1546e3e1e9fbeaa64d3ebf`.
Verifier SHA256: `60cfd98532aa3633e7337fdba5fddb34b5d8b05ce6906e6b8fed15d5f57712bf`.

Run `PYTHONDONTWRITEBYTECODE=1 python -B proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P4H3_regular_G_kernel_obstruction18/verify.py`.

Initial freeze and subsequent ordinary JSON-round-trip replay pass in 2.367 and 2.100 seconds. Independent review passes in 4.918 seconds; see [the independent review](ANALYTIC_INDEPENDENT_REVIEW.md). Its audit source is `fcdf09226b75a21d9c070df2b1aac0af1443366281eb05bf319a739a97b2fde4` and receipt is `1d7699ff93f4b53a81cc4264392a32f46db68a1d626403e3df183ff14a438cf0`. Lean composition remains pending. This package makes no solver or production change. The reviewed rank-seven lower bound combined with this theorem leaves only rank-four kernel inputs or full G rank eight; the rest of the P4/H3 branch remains open.
