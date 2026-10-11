# Strong support bounds on every monomial input plane

**Status:** Complete elementary analytic proof and explicit identity-minor
interface; pending Agent3 field/kernel and exact Boolean approval. No
solver packet is approved. The target is ordinary full6x6x11 polynomial
multiplication over F3, with independent input factors.

For0<=i<j<=5, put S_ij=span(x^i,x^j) in the first input space. In an
arbitrary exact ordinary formula of length r, count the positions active
on this plane:

I_ij={s:alpha_s(i)!=0 OR alpha_s(j)!=0}.

The claim is

|I_ij|>=6+j-i.

The same bound holds for the independent second forms beta. These
statements concern supports of arbitrary full formulas, allowing zero
and repeated factors; no restricted-rank extension is needed.

## Output span of the actual restricted products

Products x^i*x^k for k=0,...,5 give all monomials with degrees i,...,i+5.
Products x^j*x^k give all degrees j,...,j+5. Since j-i<=5, these two
intervals overlap. Their union is the complete interval i,...,j+5, of
size q=6+j-i. Those q actual output monomials are independent.

Every term outside I_ij vanishes on the entire first plane. Thus every
restricted product belongs to the span of actual output vectors
{c_s:s in I_ij}. Its dimension is at most |I_ij| and at leastq because
it contains the q independent monomials above. This proves the claim.

Input exchange proves the second-slot bound, without imposing equality
of the factor families. The proof works over any field; the Boolean
implementation below must use genuine ternary nonzero predicates.

## A direct identity minor for the formal bridge

Flatten the actual restricted tensor as an11 by12 matrix whose columns
are the two first basis vectors x^i,x^j paired with the six right basis
vectors1,...,x^5. Select q output rows i,...,j+5 and these q columns:

* for offsets t=0,...,5, choose the pair(x^i,x^t);
* for offsets t=6,...,q-1, choose the pair(x^j,x^(i+t-j)).

For the second family, the right exponent ranges6-(j-i),...,5, hence
is between1 and5. Each selected product is exactly x^(i+t). Therefore
the selected q by q minor is the identity, with no omitted higher degree.
All output rows are between0 and10.

The ordinary restricted flattening factors through the active positions,
using columns c_s and rows alpha_s(x^i)*beta_s(x^k) or
alpha_s(x^j)*beta_s(x^k). Terms with both first evaluations zero vanish.
The identity minor has rankq, and a factorization through |I_ij|
positions has rank at most |I_ij|. This gives a direct matrix-rank formal
interface if more convenient than output-span inclusion.

## The cheapest strongest pair: endpoint plane

For(i,j)=(0,5), q=11. Thus at least11 of fourteen positions have
alpha_s(0)!=0 OR alpha_s(5)!=0, and independently at least11 have
beta_s(0)!=0 OR beta_s(5)!=0. At most three terms may be inactive in
either family, so every four-position subset contains an active term.

In a valid one-hot ternary representation let Z_(s,i) mean the actual
coefficient is zero. For each four-element subset J of the fourteen
positions, the first-slot clause is

OR_(s in J)(NOT Z_(s,0) OR NOT Z_(s,5)),

and similarly for the second slot. These are eight-literal clauses on
existing primary zero atoms, no support flags or evaluator auxiliaries.
There are2*C(14,4)=2002 clauses for both endpoint families. They are
mathematically necessary for every exact full formula; they do not use
the projective factor normalization or a lower14 assumption.

## Optional complete fifteen-plane packet

For a general gap d=j-i, the minimum is q=6+d, so every subset of size
15-q=9-d among fourteen positions must contain a nonzero i or j
coefficient. Its clause is the disjunction of the two negative zero
atoms for every position in that subset. Each gap has6-d monomial pairs.

All fifteen first-slot planes would emit

sum_(d=1)^5 (6-d)*C(14,9-d)=42757

clauses, and both independent slots85514, with no auxiliary variables.
The endpoint-only packet is a sound cheaper subfamily. Root decides
which family to implement after formal approval.

For any actual Boolean representation Agent3 must prove that its zero
atoms mean coefficient0 and that the valid ternary domain makes their
negation equivalent to coefficient1 OR2. The symbolic cardinality and
actual emitted subsets/indices also need exact closure. This analytic
proof alone approves no clause numbers or solver injection.
