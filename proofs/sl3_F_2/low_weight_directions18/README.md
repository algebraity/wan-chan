# Low-weight directions in an eighteen-term ordinary decomposition

This is a new analytic necessary condition, pending Lean verification.
The independently certified global interval remains18–19. The result
does not exclude an eighteen-term decomposition on its own.

For each factor family of an actual eighteen-term ordinary decomposition
of the binary sl3 bracket, at least four nonzero input directions have
family weight at most six. More generally, if every nonzero direction
has family weight at least five, at least twelve directions have weight
five or six. If every nonzero direction has weight at least six, at
least sixteen directions have weight exactly six. Consequently no
family in an eighteen-term decomposition can have minimum weight seven.

The exact rational certificates are in
[certificates.json](certificates.json). Their inequalities can be replayed
by [verify.py](verify.py) using integer arithmetic and rational fractions;
no optimizer is needed. The proof uses no distinctness assumption.

## Reduction to an injective binary factor code

Write the trace tensor as

`tau(x,y,z) = sum_(t=1..18) a_t(x)b_t(y)c_t(z)`.

In each family every factor is nonzero. Otherwise one term vanishes;
removing it gives a decomposition of length at most seventeen,
contradicting the certified unconditional lower bound eighteen.
For a selected family f, the evaluation map

`E_f : F2^8 -> F2^18, x |-> (f_t(x))_t`

is injective. If its value at x were zero, the corresponding actual
tensor contraction would vanish. Every nonzero physical direction
has contraction rank at least four, so x must be zero. Tensor symmetry
gives this conclusion in all three modes. Equivalently the family code
has dimension eight. Set w(x)=weight(E_f(x)); then w(0)=0, every other
w(x) is at least four, and there are exactly256 inputs.

The nonzero factors and the dimension eight premises are essential and
are stated explicitly. A padded decomposition of a tensor of smaller
rank need not satisfy either premise.

## Nonnegative Krawtchouk moments

For0<=j,i<=18 define

`K_j(i) = sum_s (-1)^s binom(i,s) binom(18-i,j-s)`.

The sum ranges over the indices for which both binomial coefficients
are defined. Put epsilon_t(x)=(-1)^(f_t(x)). Expanding the elementary
symmetric polynomial gives the integer identity

`K_j(w(x)) = sum_(S subset {1..18}, |S|=j) product_(t in S) epsilon_t(x)`.

For each S the product is the additive character associated with the
binary linear functional sum_(t in S) f_t. Its sum over x is256 if
that functional is zero, and zero otherwise. In the nonzero case,
translation by an input on which the functional is one pairs terms
of opposite sign. Therefore

`sum_x K_j(w(x)) >= 0`

for every j. For j=1 every singleton functional f_t is nonzero, so
the same sum is exactly zero. These are the only moment facts used
below; in particular no dual minimum distance or pairwise distinctness
is required.

## A polynomial lower bound for the number of short words

Fix d in{4,5,6} and suppose w(x)>=d for x!=0. Each certificate specifies

`P_d(i) = mu_0 + mu_1 K_1(i) + sum_(j>=2) lambda_j K_j(i)`

with every lambda_j nonnegative, and checks the nineteen concrete
values of this polynomial. For d<=i<=18 the certificate satisfies

`P_d(i) <= 1` if i<=6, and `P_d(i) <= 0` if i>=7.

Let L_d be the number of nonzero x with d<=w(x)<=6. The pointwise
inequalities, injectivity and nonnegative moments give

`P_d(0) + L_d >= sum_x P_d(w(x)) >= 256 mu_0`.

Hence `L_d >= 256 mu_0 - P_d(0)`. The three exact bounds are

| d | 256 mu_0 - P_d(0) | Integer consequence |
|---|---:|---:|
|4|256/77|L_4>=4|
|5|12|L_5>=12|
|6|46/3|L_6>=16|

For clarity, the third polynomial can be written entirely with
integer coefficients:

`6144 P_6 = 1088 + 666 K_1 + 272 K_2 + 95 K_3 + 16 K_4 + K_15 + 102 K_17 + 496 K_18`.

Here P_6(0)=30 and P_6(6)=1; for7<=i<=18 every P_6(i)<=0.
If the family minimum were seven, the d=6 conclusion would count
zero words of weight six, contradicting L_6>=16.

## Retaining the repeated-column contribution

Let p be the number of unordered index pairs {s,t} with f_s=f_t.
The same character expansion used above, now at j=2, gives the exact
identity `sum_x K_2(w(x))=256p`. The coefficient of K_2 in P_6 is
272/6144=17/384, so retaining this contribution strengthens the
minimum-six bound to

`L_6 >= 46/3 + (17/384)*256p = (46+34p)/3`.

Thus any repeated column forces at least27 weight-six directions.
This refinement itself needs no upper bound on p. The separate
[minimum-six column capacity proof](../minimum6_column_capacity18/README.md)
shows p is either zero or one for the injective nonzero-column
minimum-six family considered here. That structural result remains
a separate formalization premise; it is not needed for the refined
polynomial inequality.

## Consequences and scope

Every actual eighteen-term family has at least four inputs of weight
four, five or six. The checked class27 weight8 floor excludes all
twenty-four order-seven directions from this low-weight set. A
universal minimum-seven proof in even one mode would therefore
exclude rank eighteen by this certificate. Excluding only flag
weights four and five does not supply such a minimum.

The character argument and the finite weight certificate are specific
to F2. They cannot be applied to an arbitrary decomposition over the
algebraic closure merely because its target tensor is binary. No new
solver packet has been admitted.
