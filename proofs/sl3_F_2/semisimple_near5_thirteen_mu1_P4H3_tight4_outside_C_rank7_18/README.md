# P4/H3 own-four: the outside C span has rank seven

In the reviewed precise P4/H3 mu-one form, suppose the selected B(x) weight is four. This supplement excludes the previously retained outside C_IH rank-eight branch. Consequently both outside A_IH and C_IH have rank seven, their common kernel is the same actual rank-four input y in W other than 0,x, and all three full six-column remainder spans are the same physical five-space S_y.

This statement covers the entire precise own-four branch. It does not assume a selected-G rank, a particular central-hyperplane profile, FLAG-no-five, nonzero original factors, preliminary optimality, or equality of the independent radical lines alpha and beta. The remaining rank-seven outside branch is retained. No full point-seven exclusion is claimed.

## Previously proved full-coordinate premises

The pinned tight4_remainders18 theorem gives the partition I5,H3,K4,R6, where G10=K4 union R6. Its consequences used here are:

- Every K opposite factor belongs to N=Ann(W).
- All three R families annihilate x, have full span dimension at most five, and contain the full actual three-space D. The common kernel of D inside W is exactly span(x).
- A_H=(u0,a,u0+a), with u0 in N nonzero and a|W=alpha nonzero.
- B_H has one common nonzero restriction beta on W; beta(x)=0.
- C_I has W restrictions (0,c,c,c,c). The full outside C span contains N. Write C_H|W=(h0,h1,h2); each hi(x)=c(x)=1.
- The full outside A span has rank seven and kernel y, and full B_R=C_R=S_y. If the full outside C span has rank seven, its kernel is the same y and full A_R=S_y as well.

All statements concern original ordinary factors and full eight-dimensional output spaces. There is no replacement of a slot by a general matrix in this supplement.

## Ordinary repeated-input identity

Let S_A be the full span of the six A_R columns, so dim(S_A)<=5 and D is contained in S_A. Repeat the selected B input and the outer C input as the formal vector w in W. Alternation gives a vector polynomial equal to zero. I vanishes because B_I|W=0, K vanishes because C_K|W=0, and the R contribution takes values in S_A. The remaining H contribution is

    beta(w) [(h0+h2)(w) u0 + (h1+h2)(w) a].

Pass to the quotient of the FULL output space by S_A. If the outside full C span has rank eight, then its restrictions c,h0,h1,h2 are four independent forms on W: its kernel on restriction is exactly the already contained four-space N. Hence lambda=h0+h2 and mu=h1+h2 are independent nonzero forms. All beta,lambda,mu annihilate x, so the identity is an ordinary polynomial in three quotient variables.

Multiplication by the nonzero polynomial beta is injective. Independence of lambda and mu therefore forces the two full quotient vectors [u0] and [a] to vanish. Equivalently u0,a belong to S_A, and every full A_H column belongs to S_A.

The verifier retains squares. It checks all 294 triples of nonzero beta and ordered independent lambda,mu on the binary three-space, with explicit positive two-by-two coefficient minors for beta*lambda and beta*mu. It also checks all 20,160 independent four-form quadruples in dimension four. It never reduces X^2 to X or argues from values only at binary points.

## A full outside input gives the contradiction

Since dim(S_A)<=5, its full input annihilator has dimension at least three. Since D is contained in S_A, its intersection with W is contained in the one-space span(x). Choose a nonzero v in this full annihilator outside W.

At A=v, with C input restricted to W, the R terms vanish by the choice of v; the H terms vanish because A_H is contained in S_A; and the K terms vanish because C_K belongs to N. Thus only the I terms remain. All their C restrictions are multiples of the single form c. The actual matrix M_v restricted to W must therefore have rank at most one.

For every one of the 28 actual SEM centers and every v outside its radical W, the actual restricted matrix has rank at least two. The verifier reconstructs all 6,720 cases from the literal three-by-three matrix bracket. Each stores two actual output columns and an explicit two-by-two output-coordinate minor equal to one. No negative rank algorithm is trusted for this contradiction: the positive minors alone supply the lower bound. It also checks the exact D-annihilator intersection with W.

This contradiction excludes outside C rank eight. The existing lower bound seven gives rank exactly seven, and the pinned common-kernel argument now applies throughout this branch: all three R spans equal the same S_y.

## Coverage and status

The calculation ranges over every actual SEM input and every full input outside W. All N lifts of the original factors, all zero or repeated projected values, and both independent alpha/beta choices remain free. It uses only the previously proved own-four remainder theorem and the precise full form; it adds no global live or optimality premise. Earlier ancestors retain their documented hypotheses.

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. Own freeze and ordinary replay passed. Independent review passed (audit `70d410b89d5256cab74a3e0ccf55b66bbbad6b3ea704936423cf4bf2f1d017b8`); Lean composition is pending. No solver is used. The certified global rank remains 18--19.
