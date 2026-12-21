# FLAG point-weight profile (5,6,5) is impossible in a full eighteen-term decomposition

An ordinary binary decomposition of the actual trace tensor with at most
eighteen terms cannot have factor-family weights `(5,6,5)` at a FLAG input,
in any mode order. The proof uses a complete cover of 57,071 projected
seven-slot lists and scalar certificates excluding a required alternating
slice in every list. It uses no solver, global minimum-six hypothesis or
classification of full decomposition algorithms. [Independent analytic
review](ANALYTIC_INDEPENDENT_REVIEW.md) passed with a separate complete
replay. Lean composition is pending. The certified ordinary interval stays 18–19.

This strengthens the necessary near-five profile, rather than excluding
the entire near-five branch. A genuine thirteen-term centralizer restriction
remains valid. No claim is made that such a restriction has rank fourteen,
or that a rank-nineteen global lower bound follows.

## Necessary three blocks and radical lines

Normalize the FLAG input to `x=1=E12` by actual conjugation and label the
weight-five modes A,C and the weight-six mode B. Put

`W=ker M_x=span[1,2,32,64]`, `U=span[2,32,64]`, `W=<x> directsum U`.

The reviewed [near-five profile](../flag_near5_live_profile18/README.md)
forces exactly eighteen terms. B has exactly thirteen W-live factors,
and A,C each have at least fourteen. Its five W-zero slots I are the
common x-active support of A and C. Their B columns form a rank-four
frame in `Ann(W)` with unique all-ones relation. Their A and C restrictions
to W are each one common covector evaluating to one at x.

Let J be B's thirteen W-live slots, K its six x-active slots and R the
remaining seven slots in J. Because x belongs to W, K is contained in J.
A and C vanish at x on all J. In particular their K restrictions to W
are covectors on U.

Each opposite family has at most four W-zero factors, so at least two
of its six K restrictions are nonzero. The radical-defect inequality
for the rank-four contraction gives

`rank(A_K|W)+rank(C_K|W) <= 6-4=2`.

Both ranks are positive and hence both equal one, precisely the
[weight-six radical-line theorem](../flag_slack_lines18/README.md).
Write the respective nonzero line covectors on U as alpha and gamma.
Their individual K restrictions are zero or that line. No relation
between the two lines, their full lifts or their indicator supports is
assumed here. B's R restrictions are nonzero and annihilate x, so their
U covectors are nonzero.

All restrictions of the full tensor in any two modes to W receive zero
contribution from I: a restricted B factor is zero, while for the A,C
pair the two common I restrictions factor out the sum of the five B
frame columns, which is zero. Thus every such restriction is represented
solely by K and R, for every choice of the full factors outside W.

## Actual alternating slice space and the three-dimensional B span

The actual tensor is zero on `W cubed`. In U's displayed basis, its
two-U/full-V restriction has independent bracket covectors `[4,16,8]`,
and therefore the matrix slice space

`S=Alt3=span[10,68,160]`.

The [binary Alt3 rank-five proof](../alternating_three_rank5_F2/README.md)
says that any rank-one-spanned matrix space containing S has dimension
at least five. These are restrictions of the actual tensor, not abstract
rank estimates for the projected slots. The verifier rebuilds them from
3-by-3 multiplication and also checks that every nonzero contraction
of S has a two-dimensional covector image.

Let H_B be the span of B's seven R covectors on U. The projected BA
pair-product space is contained in

`H_B tensor U_A + U_B tensor span(alpha)`.

Indeed R contributes to the first summand, and the A restriction of
every K slot lies on alpha. If H_B were proper, choose a nonzero input
v annihilating H_B. Evaluation in the B mode would put the image of
every matrix in this pair space into `span(alpha)`. But evaluation of
S at any nonzero v has dimension two. Since the actual BA pair space
must contain S, this is impossible. Consequently the seven B_R
covectors span the full three-dimensional space. This proof does not
require any R covector in A or C to be nonzero.

## The augmented AC map is a six-point dimension-five space

Set `e=alpha tensor gamma`. Every K AC product is zero or e. Its B_U
coefficient sums to some arbitrary vector d, so the zero U-cube gives

`sum_(t in R) (a_t tensor c_t) tensor b_t + e tensor d = 0`.

Consider the map with eight columns: the seven R AC products and e.
The three coordinate rows of `(b_R,d)` lie in its kernel. They are
independent because their restrictions to the first seven coordinates
already have rank three. The augmented map therefore has rank at most
five. Its span contains S because the actual AC two-W restriction uses
only R and K. It is rank-one spanned, so the lower bound for S forces
rank exactly five.

The complete binary [dimension-five superspace classification](../alternating_three_rankone_superspaces_F2/README.md)
has seven such spaces. Each has exactly six rank-one points

`a tensor (a+m)`, for `a in F2^3 minus {0,m}`,

for one nonzero m. All six sum to zero and every five are independent.
The present verifier independently reconstructs all 651 dimension-five
superspaces containing S through the six formal-quadratic coordinates;
it checks the six-point formula and all five-point independence claims.
Since e belongs to such a space, gamma equals alpha+m. In particular
alpha and gamma are distinct.

For completeness, the K products cannot all be zero. Otherwise the
seven R columns alone would contain S, while the same three independent
B_R rows in their kernel would force rank at most four. This already
contradicts rank five. Thus the augmented direction e also occurs in
the actual K contributions.

There must be all six distinct points among the augmented columns. If
there were only five, they would be independent. Group the tensor equation
by these five products. Every group other than e would then have B sum
zero. There are four such groups, each represented in R. A group with
only one R slot has nonzero B covector and cannot sum to zero. Therefore
these four groups would require at least eight R slots, contrary to seven.

With all six points present, grouping the same equation puts their six
B aggregate coefficient rows into the unique all-ones kernel. Every
non-e group consequently has the same B sum h. If h were zero, the five
non-e groups would each require at least two slots, again impossible.
Hence h is nonzero, all five non-e products occur in R, and only two R
slots remain beyond the five required groups. No constraint is imposed
on the aggregate e coefficient, since it also receives the arbitrary
K vector d. R slots with zero AC product are retained explicitly.

## Complete canonical projection cover

Apply one simultaneous GL3 change to all three projected covector modes
to put the ordered distinct pair `(alpha,gamma)` at `(1,2)`. Simultaneous
congruence preserves S, and all transformed factors remain binary.
This is a coordinate change in the necessary projection, with no claim
that it is an actual global tensor automorphism. No physical point floor
is used in the following enumeration. The data supplies an explicit
transport for all 42 ordered distinct line pairs, and the verifier
checks S preservation for all 168 GL3 maps.

Now m=3, and the five required non-e AC products have factor pairs

`(2,1),(4,7),(5,6),(6,5),(7,4)`.

For h in 1 through 7, choose the multiplicity of each required group
between one and three. Their total is at most seven. In each group
enumerate every multiset of nonzero B covectors having XOR h. The
remaining zero, one or two slots may be e slots with arbitrary nonzero
B covectors, or zero AC slots. A zero AC slot has one of all fifteen
pairs `(a,c)` with a=0 or c=0, including `(0,0)`, and any of the seven
nonzero B covectors. Thus possible vanishing A or C restrictions are
included without a live-count shortcut.

Terms within an identical AC group are sorted only by their projected
B values; zero AC terms are sorted by their full projected triples.
These are whole-term permutations, preserving all mode pairing and
all unspecified full factor lifts. The deterministic cover has exactly
57,071 lists. It covers all possible seven-slot projected data proved
necessary above. It imposes no symmetry between A,C and no independent
sorting of factor families.

## Static quotient negatives

Quotient A's covector space by alpha. This kills every K BA product,
so the seven R BA products must contain S projected in that factor.
Similarly, after quotienting C by gamma, the seven R BC products must
contain the corresponding projected S. Both matrix ambient spaces
have dimension six. The canonical quotient maps are

`a modulo span(1): a >> 1`,

`c modulo span(2): (c bit0) + 2*(c bit2)`.

Each list has an explicit six-bit dual covector annihilating its seven
products in one of these two quotients and evaluating to one on a
specified projected alternating basis matrix. These eight scalar
identities prove that the required slice does not belong to that pair
span. They do not trust a rank-completeness calculation or a negative
search result.

There are 56,975 BA-quotient negatives. The remaining 96 lists satisfy
the complete BA-quotient requirement; their certificates exclude a
required BC-quotient slice instead. They are kept as partial controls,
with their BA containment independently checked during replay. All
57,071 lists are excluded, giving the claimed full-decomposition
contradiction.

## Frozen scope and replay

Run `PYTHONDONTWRITEBYTECODE=1 python
proofs/sl3_F_2/flag_near5_six_obstruction18/verify.py`.
The script checks the pinned inputs, actual tensor projections, all
651 dimension-five superspaces, all 42 line-pair transports and all
57,071 necessary lists, with 456,568 dual scalar identities. It invokes
no solver and writes only its verification report. The primary data
and verifier pins are in `verification.json`.

Data SHA-256:
`0d2a9ed88bbc984b64338abc23cf34e72dec1087d99e77db191288c5d2b70b99`.
Verifier SHA-256:
`874c45bae11d130fa6edb13a7e8a71335f89ab38d3c93b5a4f9653ddc936aba3`.
Successful replay: 1.429879 seconds.

The near-five profile has reviewed exclusions for middle weights four
and six. The separate [line-block proof](../flag_near5_line_block18/README.md)
excludes middle weight seven. Later reviewed
[eight-weight](../flag_near5_eight_obstruction18/README.md) and
[nine-weight](../flag_near5_nine_obstruction18/README.md) obstructions
exclude eight and nine. The reviewed
[four-pencil count](../flag_minimal_live13_high_count18/README.md)
also excludes thirteen, leaving ten, eleven and twelve open. Every finite classification and coefficient choice
in this package is binary; no algebraic-closure bound is inferred.
Formal semantics and production admission remain separate pending
steps, and no global tensor-rank claim is made.
