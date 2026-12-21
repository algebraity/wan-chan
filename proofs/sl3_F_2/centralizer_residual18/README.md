# Symmetric residual and full generic centralizer 13-plus-5 completion

This result strengthens the necessary conditions for the structured eighteen-term centralizer construction. It also supplies a compact query for all such constructions, without fixing the thirteen-term restricted algorithm. The exact full tensor rank remains unresolved; no new global rank premise is admitted here.

Use x=e0, W=ker τ(x,−,−), and the four complementary raw directions e2,e3,e4,e7. The complete conditional argument in `../centralizer13_diagonal_search/README.md` proves: assuming the already certified centralizer restriction rank13, any eighteen-term decomposition with exactly13 first factors live on W has thirteen opposite pairs β_t,γ_t vanishing at x and five additional terms p_s⊗b_s⊗c_s with p_s vanishing on W, b_s(x)=c_s(x)=1. The argument permits zero/repeated factors and derives all needed nonzero conclusions from minimality of the restriction and matrix rank.

The common-difference proof in `../centralizer_diagonal_compatibility18/README.md` further gives b_s=c_s+δ with one common δ, δ(x)=0, and

Σ_s p_s(v)c_s(y)=M(v,y)=τ(v,x,y).

## A necessary residual rank profile

Let

Q_v(y,z)=τ(v,y,z)+Σ_(t=1)^13 α_t(v)β_t(y)γ_t(z)+δ(y)M(v,z).

A full completion requires

Q_v(y,z)=Σ_(s=1)^5 p_s(v)c_s(y)c_s(z).   (1)

Indeed, substituting b_s=c_s+δ into the five added terms yields the displayed common-difference term δ(y)M(v,z), which cancels in characteristic two. Hence Q_v is symmetric in its opposite arguments.

Let P be the8×5 matrix of the p_s, and C the8×5 matrix of the c_s. The earlier proof gives rank(P)=4 and ker(P)=span(ones). Its row space is therefore exactly the four-dimensional even-weight subspace E of F2^5. The contraction identity rank(M)=4 implies that C maps E injectively into F2^8: the image of the transpose contraction is C(E), of dimension4. If Cλ=0 for any λ, evaluation at x gives Σλ_s=0 because c_s(x)=1. Thus λ∈E, and injectivity implies λ=0. All five c_s columns are independent.

For each v, equation(1) has matrix C diag(Pᵀv) Cᵀ. Injection of C and surjection of Cᵀ show that its rank equals the number of nonzero entries of Pᵀv. On the four-dimensional complement of W, the map v↦Pᵀv is a bijection onto E. The fifteen nonzero even-weight binary vectors of length5 consist of ten weight-two vectors and five weight-four vectors. Consequently the fifteen nonzero complementary slices Q_v must have exactly ten ranks2 and five ranks4. In particular no such slice can have rank6 or8.

The first verified necessary-compatible C13 model fails this test: its residual slices have eleven ranks6, three ranks4 and one rank8. This explains a failure of that chosen extension/δ. It does not by itself exclude all other extension choices for that fixed restricted algorithm; the separately verified full glue refutation supplies that broader exclusion.

## Compact generic completion equations

The frozen scratch encoder `.work/analytic/centralizer13_completion.py` begins with the generic necessary-compatible C13 query: all196 restricted coefficients and112 diagonal compatibility equations, with arbitrary thirteen restricted factors,52 first-factor extension bits and seven δ bits. It adds20 p_s coordinates on the complement of W and35 c_s coordinates away from x; each c_s(x) is fixed to one. The added opposite b_s is represented by c_s+δ, avoiding35 additional raw variables.

The added equations are:

* Four sum equations Σ_s p_s(e_i)=0 and28 contraction equations Σ_s p_s(e_i)c_s(e_j)=M(e_i,e_j), for i∈{2,3,4,7} and j=1,…,7.
* The84 upper off-diagonal equations(1), one for each complementary i and each 1≤j<k≤7.

These equations suffice for every512 full tensor coefficient. The four W rows already agree by the exact centralizer algorithm. The complementary coefficients involving x agree by the32 sum/contraction equations. Their diagonal coefficients agree by the112 existing compatibility equations and the contraction equations, using c_s(e_j)²=c_s(e_j). The upper off-diagonal coefficients are explicit. The existing off-diagonal compatibility coefficients ensure that the assembled tensor is symmetric in its opposite arguments, so the lower off-diagonal coefficients agree as well. This proves that any satisfying query model decodes to an exact eighteen-term tensor decomposition. The necessary direction follows directly from the preceding structural argument.

The actual query has35,834 variables and106,931 clauses, including348 raw factor/extension bits. `build()` returns the encoder, restricted factors, α-extension ids, δ ids, p ids, c ids and metadata. `decode()` returns all eighteen trace-coordinate factor triples. `verify()` directly checks all512 coefficients of the actual τ and must succeed before any upper bound is reported. Agent1 owns solver execution, bracket output conversion and result reporting.

## Positive control and scope

`positive_control()` uses the already verified compatible C13 model and its extension/δ. It sets p_1,…,p_4 to the four complement coordinate covectors, p_5 to their sum, c_i=e0*+M(e_i,−), and c_5=e0*. These five pairs share the same δ and reproduce the actual contraction M. Adding them to the thirteen fixed terms defines a synthetic full tensor with the actual restriction S and actual contraction M. Compatibility ensures this synthetic tensor is alternating and symmetric in its two opposite modes.

The control rebuilds only the84 residual equations using that synthetic target and fixes all348 raw bits. It has35,834 variables and107,279 clauses. A control model must satisfy every clause and decode to a direct512-coefficient decomposition of its synthetic tensor. `certificate.json` pins the compatible input and all eighteen synthetic control terms. `verify.py` independently reconstructs the actual matrix tensor, verifies all compatible equations, reports the actual residual-profile failure, and checks the control's actual S/M restrictions and exact ten2/five4 residual profile.

A verified UNSAT of the generic actual query would exclude exactly13-live-on-W eighteen-term decompositions, conditional on formal verification of its semantic composition. With the existing centralizer rank13 lower bound it would give live(W)≥14, but this conclusion must not be admitted until that composition and refutation are checked. A SAT model checked on all512 actual coefficients would settle the current rank interval at18. The binary diagonal and rank-profile arguments do not automatically lift to the algebraic closure.

## Separate ordered variant

The five added p columns are nonzero and distinct: a zero column would put a coordinate unit vector in kerP, while equality of two columns would put the sum of their two unit vectors there. Neither vector is the all-ones generator of the one-dimensional kernel. Permuting the five added (p,c) pairs leaves all contraction and residual sums unchanged and preserves their common δ. Therefore every completion has a unique increasing order of its five four-bit p columns, and imposing this order excludes no completed decomposition. The first thirteen restricted term labels and their existing sort are unaffected.

The separate frozen wrapper .work/analytic/centralizer13_completion_ordered.py adds the existing four-bit lexicographic comparator to each adjacent added pair. Its actual query has35,854 variables and107,019 clauses. Its positive control permutes all five p/c pairs together before fixing the348 raw bits; it has35,854 variables and107,367 clauses. Direct512-coefficient control verification passes. `ordered_input.json` pins the wrapper and both specifications. The already running unordered query is unchanged.
