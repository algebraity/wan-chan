# Project the full formula to a thirteen-row binary output profile

Status: complete analytic necessary-projection proof and exact Boolean extension. Certified use requires the checked quotient-support bounds, exact profile gates and an independent emitted-literal audit. This proof adds no input-coordinate conditions to the projected profile and declares no output-profile infeasibility result.

Suppose an exact ordinary formula for full multiplication \(F_2[x]_{<6}\times F_2[x]_{<6}\to F_2[x]_{<11}\) has at most sixteen terms. Append zero terms to obtain exactly sixteen slots. The constructive [three-evaluation normalization](../three_evaluation_product_normalization/proof.md) gives another exact sixteen-slot formula whose first three products are the evaluations at zero, infinity and one. Their output columns have identity evaluations for \(\eta_0(w)=w_0\), \(\eta_\infty(w)=w_{10}\), and \(\eta_1(w)=\sum_kw_k\); all three evaluations vanish on the thirteen tail outputs. This construction preserves arbitrary ordinary, independently chosen input factor rows. Sorting any factor list is unnecessary for the present projection.

At each tail slot \(s=3,\ldots,15\), define an eight-bit row \(x_s\) by the actual output coordinates

\[
(x_s)_j=(w_s)_{j+1},\qquad j=0,\ldots,7.
\]

These are Boolean values under the usual bijection between \(F_2\) and \(\{0,1\}\). They are exactly actual output coordinates one through eight. Tail coordinates zero and ten vanish, and the zero full evaluation forces \((w_s)_9=\sum_{j=1}^{8}(w_s)_j\). Thus these eight coordinates determine the complete tail output without discarding the original polynomial product's highest coefficient.

For every nonzero eight-bit mask \(m=1,\ldots,255\), write

\[
\operatorname{ev}_m(x_s)=\sum_{j=0}^{7}m_j(x_s)_j\in F_2.
\]

The [quotient-support theorem](../output_quotient_tail_support/proof.md), using the actual saved eight-member Hankel-minor certificate for each mask, proves

\[
\#\{s=3,\ldots,15:\operatorname{ev}_m(x_s)=1\}\geq L_m.
\]

The lower numbers are exactly those in the unchanged [certificate](../output_quotient_tail_support/certificate.json): six masks have bound two, twenty have bound three, eighty-one have bound four, one hundred forty-seven have bound five and one has bound six. The support argument adjusts an output covector by the three evaluation covectors so that it kills the prefix, while retaining its tail evaluations. All eight possible adjusted actual Hankel matrices have saved invertible minors of the stated size. This is why the displayed inequalities hold for the projected rows without retaining any first-factor, second-factor, prefix-output or baseline circuit variable in the projected instance.

Use the 104 entries of these thirteen eight-bit rows as the projected Boolean primary variables. At each row, reuse its eight singleton evaluations as those same primary bits. For every nonsingleton mask \(m\), remove its least set bit \(b\), let \(q=m-2^b\), and allocate a fresh exact XOR state

\[
z_{s,m}=z_{s,q}\mathbin{\mathrm{xor}}(x_s)_b.
\]

A singleton predecessor is its actual row primary bit. The predecessor is nonzero and strictly smaller than \(m\), so increasing mask order is a valid dependency order. By induction on that order and exactness of the XOR clauses, these states are exactly \(\operatorname{ev}_m(x_s)\), under the Boolean-to-field map. There are 247 nonsingleton states per row, hence 3,211 fresh states and 12,844 XOR clauses.

For each mask \(m\), add every positive \((14-L_m)\)-element subset clause on the thirteen row evaluations of that mask. As proved in the quotient-support result, this complete family is equivalent to the support bound \(L_m\). The projected rows supplied by the formula satisfy all such clauses. The mask bound classes produce respectively 78, 1,560, 23,166, 105,105 and 1,287 cardinality clauses, totaling 131,196. The unsorted profile instance therefore has 3,315 variables, of which 104 are primary, and 144,040 clauses, with 1,244,529 signed literals.

This constructs a model of the standalone unsorted profile instance from every exact normalized sixteen-slot formula. Combining it with zero padding and three-evaluation normalization constructs a profile model from every ordinary formula of length at most sixteen. No converse reconstruction of the tensor formula is asserted: a profile model is only a necessary output-coordinate condition. Zero or repeated profile rows are permitted by this projection unless additional separately verified conditions are imposed.

Consequently, a checked refutation of precisely this profile instance would imply that no ordinary full polynomial formula of length at most sixteen exists. With the [checked seventeen-term upper witness](../rank_17_upper_bound/proof.md), that would establish ordinary rank exactly seventeen. The current proof is the mathematical implication required for such a use; it does not itself provide a refutation.
