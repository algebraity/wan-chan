# Canonical socle terms in both independent input slots

**Status:** Agent3 kernel and semantic approval complete for the field
construction, sorted existence normalization, exact28 unit predicates,
and fresh extensions of every prior packet. See the closed
[Packet.lean](../../../lean/T_6_2/bilateral_socle_normalization/Packet.lean),
[semantic explanation](../../../lean/T_6_2/bilateral_socle_normalization/semantics.md),
and [unchanged-source audit](../../../lean/T_6_2/bilateral_socle_normalization/verification.json).
The standalone residual-rank equivalence below is an analytical
consequence; it is not yet a separately closed formal theorem. This new
construction does not modify the frozen one-sided normalization.

Let A=F2[x]/(x^6), let H=span(1,x,x²,x³,x⁴), and put
lambda(a)=a5 and epsilon(a)=a0. An ordinary formula has independent scalar
covectors alpha_s,beta_s and actual output coefficient vectors c_s, with
ab=sum_s alpha_s(a) beta_s(b)c_s. Zero and repeated terms are allowed.

Start with the approved [canonical left-socle normalization](../canonical_socle_normalization/proof.md):

* index0 has masks (alpha,beta,c)=(32,1,32);
* every other alpha has coefficient5 equal to zero.

At this stage the other terms need not be ordered. We construct another
exact formula of the same length which has a second canonical term
(1,32,32), and whose remaining terms have coefficient5 zero in both input
covectors. This is an existence assertion, not a necessity claim for each
labeled original solution.

## Selecting a tail term for the right socle

The actual coefficient equation at (i,j,k)=(0,5,5) is

sum_s alpha_s(1) beta_s(x⁵) lambda(c_s)=1.

The summand at index0 is zero because alpha_0(1)=0. Since a binary sum is1,
some tail index t has alpha_t(1)=beta_t(x⁵)=lambda(c_t)=1. In particular
its second covector h=beta_t has top coefficient1.

Reverse h's six bits to obtain the polynomial z with z_i=h_(5-i). Then
z0=1, and for every b the actual truncated-product identity gives
h(b)=lambda(zb). Consequently z is a unit. Let u=z^-1, using the same
32-row actual unit/inverse table as the approved
[first-form normalizer](../unit_first_form_normalization/proof.md).

Apply the ordinary right-input/output isotopy

alpha'_s=alpha_s,
beta'_s(b)=beta_s(ub),
c'_s=z c_s.

It is exact because its total value is z[a(ub)]=(zu)ab=ab. The selected
second covector becomes beta'_t=lambda, hence mask32. This exchanges no
factors and imposes no symmetric-rank condition.

This isotopy preserves the entire canonical term at index0. Indeed
epsilon(ub)=epsilon(b), since u0=1, and z x⁵=x⁵, since z0=1. Its first
covector stays lambda. All other first covectors also stay unchanged, so
their top coefficients remain zero.

## Replacing the whole right-socle slice

Let d(b)=b-b5 x⁵ be deletion of the top coefficient; subtraction equals
addition over F2. Define a new same-length formula as follows:

* at the selected index t use (alpha'',beta'',c'')=(epsilon,lambda,x⁵),
  with masks (1,32,32);
* at every index s different from t retain alpha'_s and c'_s, and set
  beta''_s=beta'_s composed with d.

For b in H the selected old term vanishes, since beta'_t=lambda.
Every other old second covector agrees with its new one on H. Therefore
the new formula computes ab for all a in A and b in H, independently of
the replacement first covector and output at t.

For b=x⁵ every nonselected new term vanishes, while the selected new term
gives epsilon(a)x⁵=a x⁵. Every b decomposes as d(b)+b5 x⁵, so bilinearity
proves the new formula computes ab for all a,b in A.

Equivalently, at right basis indices j<5 the old selected term is zero
and all other coefficients are preserved. At j=5 the selected replacement
gives [i=0][k=5], and all other terms vanish. This is exactly T(i,5,k),
where T(i,j,k)=[i+j=k] without cyclic wrap. Thus all216 actual target
coefficient identities hold.

The index0 term is preserved again: its second covector epsilon has top
coefficient zero. Every tail first covector still has top coefficient
zero, including the replacement epsilon. At every nonselected tail the
second top coefficient is now zero. The selected second covector is32.

## Whole-term placement and existing sorting

Permute whole triples, fixing index0, to place the selected right-socle
term at index1. A permutation preserves all coefficient sums. The desired
new shape before sorting is

(alpha_0,beta_0,c_0)=(32,1,32),
(alpha_1,beta_1,c_1)=(1,32,32),
alpha_s(5)=beta_s(5)=0 for s=2,...,12.

The established full-formula support lower bound13 rules out a zero first
covector in any exact length13 formula: such a slot is inactive on
ker(a2), leaving at most12 active slots there. The approved
[ker(a2) exclusion packet](../ker_a2_exclusion_packet/proof.md) includes
this nonzero condition. Therefore every remaining first mask is at least1.
Sort the eleven whole triples at indices2,...,12 by unsigned first mask,
fixing both canonical terms. Since alpha_1=1, this also satisfies the
already-applied twelve-tail comparator relation
alpha_1<=alpha_2<=...<=alpha_12. Repeated first masks are allowed. This
placement depends on the approved nonzero-form theorem; without it one
can instead sort all twelve tails and assert only that some tail is the
right canonical term.

All existing necessary bounds and factor exclusions hold for the new
formula because it is an exact full formula. Exact comparator and coupled
support auxiliary assignments must still be supplied by the formal packet
extension theorem; this document does not claim they are inherited from
the original labeled assignment.

## Reduction to an eleven-term restricted tensor

Both canonical terms vanish on H x H. The remaining eleven triples
therefore give an exact ordinary length11 formula for

R:H x H -> A, R(a,b)=ab modulo x^6.

The input covectors in that formula are arbitrary independent five-bit
covectors; outputs remain arbitrary actual six-bit coefficient vectors.
The tensor entries are [i+j=k] for 0<=i,j<=4 and 0<=k<=5. This is neither
full degree-four polynomial multiplication nor T5 multiplication: the
coefficient of x^5 is retained and higher coefficients are discarded.

Conversely any length11 formula for R can be extended by deleting the top
coefficient in both input covectors and appending (32,1,32),(1,32,32).
For a=h+a5 x⁵ and b=g+b5 x⁵ the actual identity is

ab=hg+a5 b0 x⁵+a0 b5 x⁵,

because x^10=0. Thus a hypothetical13-term full formula exists if and only
if a length11 formula for this explicit 5x5x6 tensor exists. This
equivalence does not establish whether either formula exists.

## Exact approved unit-literal packet

Once the frozen left-socle conditions are present, the proposed additional
conditions at tail index1 are five low first bits forming mask1, all six
second bits forming mask32, and all six output bits forming mask32.
At each of eleven tail indices2,...,12 add second bit5=0. The existing
first top-bit zero conditions already cover these indices. Hence the
candidate has5+6+6+11=28 new unit literals and no new variables.

Agent3 has proved the closed existence-and-extension theorem preserving
the prior normalizer, all comparator clauses, coupled-support packet,
monomial counts, factor exclusions, and the new first-slot subspace pair
packet. These are fresh satisfying auxiliary extensions for the newly
constructed actual formula. The exact28 field-mask predicates are bound
to Boolean primary bits, and root independently compared every emitted
literal and its order; see the
[generator review](../../../lean/T_6_2/bilateral_socle_normalization/generator_review.json).
Root owns allocation and application. This approval does not resolve the
existence of an eleven-term residual formula or establish exact full rank.
