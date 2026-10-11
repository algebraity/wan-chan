# Ordinary rank twelve for cyclic convolution C_6(2)

**Status:** Approved in Lean for ordinary rank exactly twelve, including the
actual polynomial quotient, arbitrary formula lengths, and independent input
and output factors. See [semantic verification](../../../lean/C_6_2/rank_12_lower_bound/semantics.md)
and the [checked source/object audit](../../../lean/C_6_2/rank_12_lower_bound/verification.json).

Let A=F_2[x]/(x^6+1). We prove rank_F2(A)=12. The explicit rank-twelve witness
in `../rank_12_upper_bound/proof.md` and `witness.json` gives the upper bound.
For the lower bound use the explicit CRT isomorphism

A = D_2 x B,

where D_2=F_2[delta]/delta^2 and B=F_4[epsilon]/epsilon^2.
The multiplication tensors are ordinary tensors over F_2 in every step.
Use the ordered product basis (1,delta; 1,theta,epsilon,theta epsilon),
with theta^2=theta+1. The polynomial variable maps to
(1+delta, theta+epsilon). For a coefficient vector in the cyclic monomial
basis (1,x,x^2,x^3,x^4,x^5), the six binary coordinate rows of this map
are the masks

[63,42,45,54,10,40].

Thus each target coordinate is the dot product with its indicated row,
using bit zero for the constant coefficient. The inverse map's six basis
columns, written as cyclic polynomial coefficient masks, are

[21,63,20,5,45,27].

These two matrices multiply to the identity in both orders. The image of
x satisfies x^6=1, and multiplication on the product coordinates consists
of the independent native D_2 and B products. Equivalently, every one of
the 6^3=216 monomial multiplication coefficients agrees with the indicated
coordinate transport; bilinearity then proves the identity on all inputs.
[CRT.lean](../../../lean/C_6_2/rank_12_lower_bound/CRT.lean) checks both
matrix inverses and those actual-field coefficient identities. This gives
an explicit algebra correspondence without any presumed direct-sum rank
additivity.

## First, the four-dimensional factor B has rank nine

The tensor-product Karatsuba formula gives rank(B)<=3*3=9, as described in
the rank-twelve construction. We prove rank(B)>=9.

Write J=F_4 epsilon, and encode forms in the basis
(1,theta,epsilon,theta epsilon). Suppose a multiplication formula for B has
at most eight terms, padding by zero terms if necessary. The product
 epsilon*1=epsilon is nonzero, so some first input form h is nonzero on J.
Its mask therefore is one of 4,...,15.

Every such form can be carried to mask 4 by precomposition with unit
multiplication. The following complete finite table gives a unit u for each
mask h, directly in the native basis, satisfying h(u*x)=bit2(x):

| h | u |
|---|---|
| 4 | 1 |
| 5 | 5 |
| 6 | 9 |
| 7 | 13 |
| 8 | 3 |
| 9 | 11 |
| 10 | 15 |
| 11 | 7 |
| 12 | 2 |
| 13 | 14 |
| 14 | 6 |
| 15 | 10 |

Every listed u has nonzero residue and is a unit. The identity on linear
forms can be checked on the four basis vectors; it is finite exact arithmetic.
[verify_normalization.py](verify_normalization.py) independently checks these
identities, inverse units, and every input pair under the isotopy. The actual
field-valued covector and tensor identities are checked in
[Native.lean](../../../lean/C_6_2/local_hyperplane_rank_8_direct/Native.lean)
and [Wrapper.lean](../../../lean/C_6_2/rank_12_lower_bound/Wrapper.lean).

Evaluate the original formula at (u*x,y), and multiply its outputs by u^{-1}.
The identity (u*x)y=u(xy) yields another formula for B of the same length,
whose chosen first form is mask 4. Restrict its first input to the kernel
H=span{1,theta,theta epsilon}. The chosen summand vanishes, leaving at most
seven summands. This contradicts rank(H x B -> B)>=8, proved in
`../local_hyperplane_rank_8_direct/proof.md` using all seven first-form
profiles and the explicit 904-case certificate.
Therefore rank(B)>=9 and hence rank(B)=9.

## Explicit native nine-term local upper witness

For completeness, the following triples give an ordinary length-nine formula
for B, in basis (1,theta,epsilon,theta epsilon). The first two masks are
covectors and the third is the output vector:

| First | Second | Output |
|---|---|---|
| 1 | 1 | 15 |
| 4 | 4 | 12 |
| 5 | 5 | 12 |
| 2 | 2 | 5 |
| 8 | 8 | 4 |
| 10 | 10 | 4 |
| 3 | 3 | 10 |
| 12 | 12 | 8 |
| 15 | 15 | 8 |

To derive it, in F_4 let theta^2=1+theta. For two field inputs with
coordinates (a,b) and (c,d), form ac, bd, and (a+b)(c+d). Their output
vectors are respectively 1+theta, 1, and theta: the constant coefficient is
ac+bd, and the theta coefficient is ad+bc+bd. In the binary dual numbers,
form ac, bd, and (a+b)(c+d) with output vectors 1+epsilon, epsilon,
and epsilon; the constant coefficient is ac and the epsilon coefficient
is ad+bc. Tensoring these two complete bilinear formulas gives the nine
triples above in the displayed ordered basis of B. Each tensor product of
scalar covectors is again a scalar covector in that basis.

Thus the table reconstructs every product by bilinearity. The accompanying
native coefficient check verifies all 4^3=64 tensor entries directly in the
actual field F_2. The theorem `LocalNineWitness.exact_native` in
[LocalUpper.lean](../../../lean/C_6_2/rank_12_lower_bound/LocalUpper.lean)
checks that exact native coefficient table. This upper witness has no role
in the global lower-bound argument; it supplies the upper half of the
optional exact local rank-nine statement.

## Now exclude length eleven for the six-dimensional product

The three restricted-subspace code obstructions in
`../pure_crt_factor_constraints/proof.md` already imply that rank(A)>=11.
Suppose a length-eleven formula existed. The pure CRT first-input support theorem
says every first form is nonzero and supported entirely on one CRT factor.
Let I_1 be the summands whose first forms are supported on D_2, and I_2
those whose first forms are supported on B. These two sets partition the list.

Restrict both inputs to D_2 and project the output to D_2. Every term outside
I_1 vanishes, so retaining the terms indexed by I_1 gives a valid formula
with |I_1| slots and arbitrary restricted second forms and outputs. Some
retained factors may be zero; the lower bound permits such slots.
Therefore |I_1|>=3. Here is the complete elementary lower-three argument: the
three nonzero first inputs 1, delta, and 1+delta have multiplication
matrix rank lower bounds 2, 1, and 2. The contraction inequality requires their total
active-term count to be at least 2+1+2=5. Every first covector on a
2-dimensional binary space takes value one on at most two of those inputs,
so a length-r formula has total count at most 2r. Thus 5<=2r and r>=3.
[CRT.lean](../../../lean/C_6_2/rank_12_lower_bound/CRT.lean), theorem
`DualNumbers.formula_length_at_least_three`, checks the actual matrices,
inverses, contraction weights, and this inequality. Similarly, restricting
both inputs to B and
projecting the output to B gives |I_2|>=rank(B)=9. The sets I_1 and I_2 are
disjoint, so their total is at least twelve, exceeding the length eleven.
This final counting argument requires no purity theorem for second forms or
outputs: restriction and projection simply give arbitrary valid local formulas.
This contradiction proves rank(A)>=12.

Together with the explicit upper witness, rank_F2(F_2[x]/(x^6-1))=12. QED.

## Verification boundary

The upper witness was independently checked on all 216 tensor coefficients
and all 4096 ordered products and formalized in Lean. The complete lower-bound
chain is also kernel checked: the first-input pure-support theorem, actual H
contraction ranks, seven-profile classification and whole-summand permutation,
complete output normalization, all 904 surviving configurations, twelve-unit
normalization, selected-term deletion, zero padding, and the exact CRT coordinate
and subset-extraction bridges. `Final.ordinary_rank_exact_twelve` combines
existence of the upper witness with the arbitrary-length lower bound;
`Final.genuine_quotient_lower_bound` explicitly concerns multiplication in the
requested quotient. `Final.support_counts` is the exact original-mask condition
used by the separate checked CNF packet. No external published rank theorem is
needed, and no symmetric-decomposition assumption is introduced. All final
axiom audits use only standard Lean/mathlib axioms. The separate CaDiCaL result
record reports the solver and streamed proof verification.
