# Own-seven cannot have two active radical lines in the precise P4/H3 form

In the precise binary mu-one point-seven P4/H3 form, suppose selected `B(x)=7`. The two active opposite W restriction ranks cannot both equal one. This excludes the `(1,1)` rank pair only. The pairs `(1,2)` and `(2,1)` remain separate; no whole own-seven or global rank exclusion is claimed.

The proof uses the original factors and point supports. After the precise form and the stated rank-pair hypothesis it introduces no additional FLAG or SEM live-floor, global optimality, minimum-six or solver premise. All original full N lifts and possible zero weighted coefficients remain covered.

## Six supplied outer columns

Keep the original supports I5, H3 and G10 from the [full form](../semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/README.md). Let K7 be selected-x-active and R3 the remaining G slots. On `W_A x V_B x W_C`, I/H contributes exactly

`alpha tensor dv tensor lambda + alpha tensor b tensor mu`,

with `lambda=(c+h1)|W`, `mu=(h1+h2)|W`, full `dv!=0` in N, and `b|W=beta!=0`. Every displayed outer covector annihilates x. If both K restriction ranks are one, its exact compression is

`a tensor Q tensor gamma`,

where Q is the full original weighted sum of the active B columns. Both a and gamma are nonzero lines on `U=W/span(x)`. Q is initially allowed to vanish. The three original R products are retained.

Thus there are six supplied rank-one outer columns, including zero or repeated columns. Their span contains actual Alt3 and has rank at least five by the [ordinary alternating-volume rank-five bound](../alternating_three_rank5_F2/README.md). Their full middle coefficient span contains actual D3 and the supplied nonzero `dv in N`, so has dimension at least four. The target flattening rank is three. The rank inequality through six columns gives equality: the supplied pair span has dimension five and the full supplied coefficient span has dimension four.

## The seven binary five-spaces

The complete [rank-one superspace classifier](../alternating_three_rankone_superspaces_F2/README.md) has seven rank-one-generated five-spaces containing Alt3. In each, for a unique nonzero covector m, the six nonzero rank-one points are exactly

`(r, r+m)`, for `r in U*\{0,m}`.

Every five of these points are a basis. The present verifier reconstructs all 651 quotient two-planes and the exact seven positives, checks the coefficient-quotient kernel is Alt3, and checks every six-point description and every five-subset rank.

There is one nonzero relation among the six supplied outer columns. The dv coefficient forces its first H coordinate to be one. Deleting that first H column leaves the five essential columns H_b, K, R1, R2, R3 as a basis. None is zero or repeated.

The P5 points have distinct first factors. Therefore the two H columns, which share alpha, satisfy either `lambda=0, mu=kappa` or `lambda=mu=kappa`, with kappa nonzero. In either case `c_W=h1_W` or `c_W=h2_W`. Label the essential H point `(alpha,kappa)` and K point `(a,gamma)`; then `kappa=alpha+m` and `gamma=a+m`. Let t be the missing first factor, so `t+m` is the missing third factor. The three remaining points are the three original R products.

## A first kernel point forces the missing first factor

Let u be the unique nonzero quotient input annihilating the distinct first factors alpha and a. Choose one of its two physical lifts `v,v+x` with `s(v)=0`, where `s=c+d` is the original common P4 first-factor base and `s(x)=1`.

On W the original P4 first factors are `s+zeta_j*alpha` and s; hence all four vanish at v. The original H first factors `(0,alpha,alpha)` and every K first factor also vanish there. Only the original I0 factor and the three original R first factors can be active. Their total A point weight is at most four.

If at most two R first factors evaluate one, the support is at most three and contradicts the actual nonzero matrix rank floor four. Otherwise all three R first factors evaluate one. The point is then tight with exactly four products; every active full C factor must evaluate zero at v. Consequently all three R third factors evaluate zero there.

The R third restrictions are `r+m`, so these two necessary evaluations give `m(u)=1`. The covector `alpha+a` annihilates u, differs from alpha,a,m, and is therefore one of the six available first factors. It cannot be an R factor, all of which evaluate one at u. It must be the missing factor:

`t=alpha+a`.

This derivation includes all possible values of the original I0 factor. It makes no changes to the full factors or the unused equations.

## The third kernel point is then too small

Let u' annihilate the two distinct third factors kappa and gamma. Choose a physical lift v' with `c(v')=0`, possible since `c(x)=1`.

All original I third factors vanish there. Both H1,H2 vanish because their differences are zero or kappa and `kappa(u')=0`. H0 contributes at most one product. Every K third factor vanishes through gamma. Only H0 and the three R third factors remain.

But `kappa+gamma=alpha+a=t`. In the six-point third-factor set, t differs from kappa, gamma, m, and the missing factor `t+m`. Thus t is one of the three R third factors. It vanishes at u'. At most two R third factors are active, so the original C point support is at most three, contradicting the actual matrix rank floor four.

This closes the double-line active-rank pair.

## Complete finite and actual cover

The frozen data includes every one of the 5,040 **ordered** essential point assignments across the seven spaces. No quotient by the original R slot order is needed. The census is 3,024 first-point supports of size at most three, 1,008 first-point tightness contradictions, and 1,008 remaining third-point supports of size at most three.

The actual calibration reconstructs all twenty-eight SEM radicals and common quotient bases, with 2,016 full middle coefficients establishing actual Alt3 and D3. For every nonzero physical input an explicit positive four-by-four actual minor is checked, together with the fact that its matrix kills its own input. The argument therefore uses the same original physical point for its support and tightness statements. No arbitrary physical mode normalization is assumed.

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. Freeze and ordinary JSON round-trip replays pass. Data SHA256: `066f2263c4c2422a408279aa01a30b4b60028406f679f9771dd62d2e0fdf5192`; verifier SHA256: `4dd76b148975c602b78499fdd3ba642d81d5ec75c07c3684142e4f8e3853196a`.

Independent review passed with a separate packed actual-tensor reconstruction, complete quotient-space and ordered-case replay, and original point-support checks; see [the independent review](INDEPENDENT_REVIEW.md). Lean composition remains a separate obligation. The remaining own-seven rank pairs and the full exact-rank question stay open.
