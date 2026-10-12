# Strict adjacent order using the existing comparator states

Status: complete elementary analytic proof; the finite input-support lower bounds and this literal interface require kernel verification for certified use.

Consider the actual ordinary sixteen-slot full polynomial formula over \(\mathbb F_2\), with the approved three-evaluation prefix and thirteen complete tail triples. Assume the joint normalized and sorted baseline assignment from [tail sorting](../tail_sorting/proof.md), together with the refined hyperplane support bounds in [point-count strengthening](../three_space_point_count_strengthening/proof.md). The first input tail masks are pairwise distinct: for every non-evaluation mask \(h\), support on its kernel is at least fifteen, so at most one of the sixteen first factors equals \(h\); for each of the three evaluation masks \(1,32,63\), kernel support is at least fourteen, so its multiplicity is at most two, and the fixed prefix already contains one occurrence. The first factors are all nonzero. Thus each tail mask occurs at most once. The same conclusion holds separately for second factors, but no separate permutation of the second factors is permitted.

For an adjacent first-input pair, write its six primary bits \(x_5,\ldots,x_0\) and \(y_5,\ldots,y_0\), with unsigned words \(X=\sum_i2^i x_i\) and \(Y=\sum_i2^i y_i\). The existing comparator uses the exact XOR gates \(d_i=x_i\mathbin{\mathrm{xor}}y_i\) for \(i=1,\ldots,5\), and the exact conjunction gates

\[
p_3=\neg d_5\land\neg d_4,\quad
p_2=p_3\land\neg d_3,\quad
p_1=p_2\land\neg d_2,\quad
p_0=p_1\land\neg d_1.
\]

Consequently, every satisfying old assignment has \(p_0=1\) exactly when its five high primary bits agree. This conclusion concerns the actual old comparator auxiliary and does not rely merely on the existence of another canonical auxiliary. The old final comparator clauses already imply \(X\leq Y\).

Add the following two binary clauses, using that same existing \(p_0\):

\[
(\neg p_0\lor\neg x_0),\qquad(\neg p_0\lor y_0).
\]

If \(p_0=0\), the high five-bit words differ. The old inequality already makes the first high word smaller, so \(X<Y\) regardless of the low bits, and both added clauses hold. If \(p_0=1\), all high bits agree and the two added clauses demand \((x_0,y_0)=(0,1)\), which is exactly strict inequality in this case. Therefore, under the old exact comparator constraints, these two clauses are equivalent to \(X<Y\).

For the approved normalized and sorted formula, its adjacent first tail masks satisfy \(X\leq Y\) and \(X\ne Y\), hence \(X<Y\). Every old satisfying assignment belonging to this formula therefore already satisfies the two new clauses: all primary coordinates and all baseline, evaluation-parity, and comparator auxiliaries are retained unchanged. This is stronger than reconstruction of an existential assignment; it gives direct extension by no new variables. Conversely, projecting a strengthened assignment retains the old sorted baseline assignment.

There are twelve adjacent pairs among the thirteen tail positions. Emit exactly twenty-four new binary clauses, with no fresh variables and forty-eight signed literals. The comparator's \(p_0\) for each pair must be the existing state for equality of coordinates five through one, and \(x_0,y_0\) must be the actual low first-input primary bits of that pair. This does not sort the independent second input factors. Whole triples were already permuted together by the earlier sorting construction.

Certified use requires a verified binding from the finite refined-support certificate to tail distinctness, a formal proof of this exact old-auxiliary implication in the same joint assignment, and an independent literal allocation audit. An unverified native certificate alone supplies no certified constraint.
