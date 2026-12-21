# A six-term action lower bound excludes zero-mu point weight nine

In the precise SEM13 zero-`mu` branch, the opposite point weight cannot be nine. This closes the remaining `(p,q)=(1,4)` weight-nine profile in the [large-support normal form](../semisimple_near5_thirteen_zero_mu_large_support18/README.md). The proof uses a complete small binary lower bound:196 actual restrictions of format `3 x 4 x 4` all have ordinary rank at least six, while this profile represents one of them with only five original terms.

The action lower bound itself is a statement about the actual tensor and uses no decomposition length, FLAG exclusion, SEM12 closure, optimality or minimum-six assumption. Applying it to the weight-nine profile explicitly inherits the earlier analytic SEM12 closure and FLAG chain from the reviewed large-support normal form. Lean composition and independent review are pending at initial freeze. There is no solver premise or global rank-nineteen conclusion.

## The actual action restrictions

For each of the twenty-eight actual SEM inputs `x`, let `W=ker(M_x)` and let

`D=span{tau(a,b,-): a,b in W}`.

This is a three-dimensional space of full eight-coordinate output covectors. Its restriction to `W` has common kernel exactly `span(x)`. Thus `ker(D)` has dimension five and meets `W` in `span(x)`. Choose a four-dimensional subspace `O` inside `ker(D)` complementary to `W`; the verifier constructs it directly from actual binary inputs, rather than assuming a normal form or an input automorphism.

Let `alpha` be any nonzero covector on `W` annihilating `x`, and put `E=ker(alpha)`. There are seven choices. The tensor

`Q_(x,alpha)=tau|E x O x O`

has format `3 x 4 x 4`. The full data covers all28 times7=196 physical cases, each with its actual input bases and all48 coefficients. No quotient action is identified with untwisted matrix multiplication, and no abstract congruence is used as a physical normalization.

## A complete five-term obstruction

Every such action has one of two point-matrix rank censuses on its seven nonzero first inputs:

| slice rank census | action cases | sum of seven slice ranks |
|---|---:|---:|
|five rank2, two rank4|84|18|
|three rank2, four rank4|112|22|

An ordinary term with a nonzero first covector is active at exactly four of those seven inputs. Therefore an expression with `m` terms has total first point weight at most `4m`, and must have `4m` at least the sum of actual slice ranks. This excludes expressions with fewer than five terms in every case. It immediately excludes five terms in the112 cases with rank sum22.

Suppose one of the remaining84 tensors had an expression of length at most five. There must be exactly five nonzero first covectors after deleting any zero first terms. The nonzero covectors on a three-dimensional binary first space are the seven masks1–7. Sorting them moves whole terms and gives exactly462 multisets of length five, with all repetitions retained. The verifier lists this complete set once and records, for every action and every multiset, a point where its selected weight is below the actual matrix rank, or zero if all point floors hold.

Exactly four multisets survive for each of these84 tensors. In a first point where the selected weight equals the actual matrix rank, the two active opposite column spans are exactly the actual row and column images. Here the matrices are alternating and symmetric, so both domains are the same actual image. Intersect these full four-coordinate image spaces over all tight active points. Every original opposite factor is retained in its resulting slot domain, including zero vectors. No near-tight orientation or nonzero-column premise is needed.

For each of the336 surviving action/multiset pairs, relax every ordinary slot product to an arbitrary matrix in the tensor product of its two slot domains. The data gives a48-bit functional `f` with

`f(Q)=1` and `f(g)=0`

for every basis generator `g` of that full slot-matrix span. These336 coefficientwise linear contradictions exclude all five-term expressions. The replay checks3,696 generator pairings and the full sixteen-element vector membership set of every slot domain. No rank-one minors, polynomial reduction, Gaussian negative certificate or solver refutation is trusted.

For example the canonical `x=64`, `alpha=1` restriction has `E` basis `[4,64,128]` and `O` basis `[2,8,16,32]`. Its only point-valid first lists are `[1,2,2,6,7]`, `[1,2,3,6,6]`, `[2,2,3,5,6]` and `[2,5,6,6,7]`; each fails the stated tight-domain linear span. The other195 cases are checked literally, without using this example as a transport premise.

Consequently every `Q_(x,alpha)` has ordinary binary rank at least six. This is a lower bound, not a claimed exact rank or extension-field classification. The complete first-covector enumeration is specifically over `F2`.

## Application to the zero-mu weight-nine profile

Use the precise earlier branch: an at-most-eighteen expression has `A_x` support `I5`, the selected `B` family is thirteen-live on `W` with zero set `I`, and `C_I(x)=0`. Let `H=support(C_x)` have size nine, and `G=J minus H` have size four. The previously reviewed large-support proof excludes the `B_H|W` rank-three cases, leaving

`rank(A_H|W)=1`, `rank(B_H|W)=4`.

Let `alpha` be the active `A_H` line and `E=ker(alpha)`. It annihilates `x`, since all `A_J(x)=0`. On `E_A x W_B x V_C`, the original `I` terms vanish in `B`, and the `H` terms vanish in `A`, so only the four `G` terms remain.

The actual restricted tensor there is the alternating three-dimensional volume tensor with one first plane. Its ordinary rank is at least four by the coefficientwise formal determinant proof in the small-support package. These four `G` terms therefore form a minimum-length expression. Their first-two pair products are independent: a dependence would absorb one term and lower the ordinary rank below four. Projecting the full third space modulo its actual flattening image `D` then forces **each original full `C_g`, `g in G`, to lie in `D`**. This is the reviewed full-output argument, not an assertion merely about their restrictions to `W`. In particular every `C_g` annihilates the physical four-space `O` above.

Now restrict the full original tensor to `E_A x O_B x O_C`:

- Every `H` term vanishes in mode `A`.
- Every `G` term vanishes in mode `C`, since its full factor lies in `D`.
- Only the five original `I` terms can remain.

This is an ordinary expression of length at most five for the actual `Q_(x,alpha)`, contradicting the lower bound six. All full outside factors remain arbitrary; restricting their evaluations does not normalize or discard any full lift. Zero restrictions only shorten the impossible five-term expression.

Thus `C(x)=9` is impossible in this precise zero-`mu` SEM13 orientation. Combined with the previous small-support result, the remaining possible opposite weights are eight or10–13. The weight-eight orientation transfer and nonzero-`mu` branches retain their separate status. This package does not close all SEM13 cases.

## Replay and immutable inputs

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/verify.py`.

The source uses the pinned owned flat actual tensor implementation and directly reconstructs every action coefficient, point matrix, domain membership and linear dual. The complete196 times462 first-profile cover has90,216 explicit point failures and336 explicit linear leaves. The data pins only immutable mathematical sources/data, including the parent large-support profile and the analytic SEM12 master. It changes no frozen earlier files or operational receipts.

Data SHA256: `c6e0b36963b2690f3770d1800c8e6ae46469f85fe28c6aab8a8bea9e8d4905bb`.
Verifier SHA256: `26ef0eef2ced5f0ccdae91235c0c3198e7caa7d42c1093f4f89a90a5d3d2ea75`.
Primary freezing passes; ordinary replay is recorded separately. The global certified interval remains18–19, and no production action is performed here.
