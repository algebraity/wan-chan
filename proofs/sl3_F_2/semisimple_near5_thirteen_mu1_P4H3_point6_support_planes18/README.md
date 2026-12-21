# Two original-support plane necessities at own-six

In the precise binary P4/H3 form with selected `B(x)=6` and nonzero active opposite W lines a and gamma, the following necessary conditions hold:

* The active first line a differs from the outside H first line alpha.
* The span of gamma, lambda and mu has dimension at least two, where `lambda=(c+h1)|W` and `mu=(h1+h2)|W` are the original outside third differences.

These use original point supports and the actual nonzero matrix-rank floor four. After the precise full form and the stated active-line hypotheses, they add no FLAG, SEM-live, optimality or global minimum-six premise. They do not exclude the whole own-six branch. Every full lift, zero projection, repetition and individual selected B_K factor remains free.

## Three required supports do not fit four binary columns

Let K be the six selected-x-active G slots and R the four other G slots. All opposite G factors annihilate x. In the common quotient `U=W/<x>`, four arbitrary R covectors restricted to any two-dimensional input plane have total point weight at most eight across its three nonzero inputs. Each nonzero restricted covector contributes exactly two, and the zero covector contributes zero. Therefore those three weights cannot all be at least three. The verifier checks all 256 ordered four-column binary plane codes, including every zero and repetition.

Suppose a=alpha. In the quotient plane ker(alpha), choose each of the three nonzero u and its unique physical lift v in `{u,u+x}` at which the original common P4 first covector s vanishes. This is possible since s(x)=1. On v, all four P first factors `s+zeta_j*alpha` vanish. The original H first restrictions `(0,alpha,alpha)` and every K first restriction vanish as well. Only I0 and the four original R factors can be active in A.

Every such v is nonzero, so its actual matrix contraction has rank at least four. Thus at least three R A factors must evaluate one at each of these three u. Their values are unaffected by the choice of physical lift because all A_R(x)=0. That requires total R weight at least nine, contradicting the bound eight.

For the second assertion, suppose lambda and mu both lie in the line gamma. In the quotient plane ker(gamma), choose each nonzero u's physical lift v where c(v)=0; c(x)=1. The original I0 third factor lies in N and vanishes on W. The P4 third factors all have restriction c. The H1 and H2 restrictions are `c+lambda` and `c+lambda+mu`, so both vanish at v. Every K third factor vanishes through gamma. Only H0 and the four original R third factors can be active in C.

The same actual point floor requires all three R C weights at least three, again demanding nine when at most eight is available. Since gamma is nonzero, this excludes exactly the case `dim span(gamma,lambda,mu)=1` and proves the second assertion.

## Consequence for a supplied pair span of dimension five

The [complete binary P5 classifier](../alternating_three_rankone_superspaces_F2/README.md) says that in any rank-one-generated five-space containing Alt3, its six nonzero rank-one points are `(r,r+m)` for one nonzero m, with `r!=0,m`.

If the seven supplied own-six outer columns have such a five-space span, the nonzero K point gives `gamma=a+m`. The third support condition forces at least one of lambda and mu to be nonzero. Thus alpha is one of the six possible first factors, and there is a unique nonzero `kappa=alpha+m` with

`(lambda,mu) in {(0,kappa),(kappa,0),(kappa,kappa)}`.

The first support condition gives alpha!=a, so kappa!=gamma. The verifier checks all 630 ordered H/K contexts across the seven actual abstract P5 spaces. This is a complete necessary H/K description only: the four R products, their full coefficients and all unmentioned equations are retained. It makes no whole P5-stratum negative claim.

## Actual calibration and replay

The full point floor is checked through 255 explicit positive actual four-by-four minors. For all twenty-eight actual SEM radicals, seven quotient lines and eight point-one common-covector choices, the verifier checks all 4,704 original first-support lift identities and all 18,816 original third-support identities. These are physical inputs in the same W, with no independent GL change of the tensor.

The own-seven data dependency is used only for its frozen actual positive point-minor and radical records. No own-seven negative or rank-pair hypothesis is imported into this theorem. The source does not assume that the physical full factors are determined by their W restrictions.

Freeze and ordinary JSON round-trip replay passed in 0.506 and 0.497 seconds. Data SHA256 is `8e3f683827327e0e2f1888480f34c31e44bb3b2b2862524f7677e35daa1be8fb`; source SHA256 is `4b203273cdeacc5d2dc62c280a1c7cbb7f22222cd42f79b74fdb65ead8235a2b`.

Independent review passed in 0.340 seconds, with a separate actual tensor and all 256 codes, 196 physical planes, 4,704 first and 18,816 third identities, 75,264 complete full point-one preimages, 255 positive actual minors, and a fresh 651-plane classifier reconstructing the seven P5 spaces and exact 630 H/K context set. See [the independent review](INDEPENDENT_REVIEW.md). Audit source is `bc28dbf054d8c1f6c28f8a0c0917877fb7da6efd3de2e1aa4a07c6237b92684b`; receipt is `d68211c1e2b3804617754e2d53bc1d1774082e64b3d38d8a73e0adb4d152a3b8`. All primary bytes were preserved.

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. Root replay and Lean composition remain separate checks. The certified global interval remains 18–19.
