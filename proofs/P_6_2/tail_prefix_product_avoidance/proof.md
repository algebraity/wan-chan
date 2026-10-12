# Normalize every tail product away from the three prefix products

Status: complete constructive analytic normalization and its direct Boolean clause consequences. Certified use requires formal verification of the joint normalized assignment, actual rank-one Hankel classification and emitted-literal mapping. No lower-sixteen theorem or pair-product independence premise is used.

Consider an exact ordinary sixteen-slot formula for full binary polynomial multiplication, with the approved [three-evaluation shape](../three_evaluation_product_normalization/proof.md). All first and second input factor rows are nonzero. The three prefix row pairs are \((h_j,h_j)\), where \(h_0=e_0\), \(h_1=e_5\), \(h_2=\mathbf1\), with masks \(1,32,63\). Write \(Q_j=h_jh_j^T\) for their product matrices. Let \(w_s\in F_2^{11}\) be the actual output columns. The prefix outputs give the identity matrix for \(\eta_0(w)=w_0\), \(\eta_\infty(w)=w_{10}\), and \(\eta_1(w)=\sum_kw_k\); every tail output lies in their common kernel \(K\).

## Absorb every duplicate prefix product in one step

For each prefix index \(j=0,1,2\), define the tail set

\[
G_j=\{s\in\{3,\ldots,15\}:u_s=v_s=h_j\}.
\]

These three sets are disjoint. They are exactly the sets where the rank-one product \(u_sv_s^T\) equals \(Q_j\). For the latter direction, choose a coordinate \(i\) with \((h_j)_i=1\). The equal product's \((i,i)\) entry is one, so both \((u_s)_i\) and \((v_s)_i\) are one. Its row \(i\) gives \(v_s=h_j\), and its column \(i\) gives \(u_s=h_j\). This uses the actual binary field; there is no nontrivial scaling factor.

Define new prefix outputs by

\[
w'_j=w_j+\sum_{s\in G_j}w_s.
\]

At every tail in \(G_0\cup G_1\cup G_2\), set its new factor rows to \((e_1,e_0)\) and its output to zero. Leave every other tail's two factor rows and output unchanged, and keep the three prefix factor pairs unchanged. The replacement product is the standard matrix unit \(E_{1,0}=e_1e_0^T\). Both replacement factor rows are nonzero.

The new formula reconstructs the same actual tensor:

\[
\begin{aligned}
\sum_s u'_s(v'_s)^T\otimes w'_s
&=\sum_{j=0}^{2}Q_j\otimes\left(w_j+\sum_{s\in G_j}w_s\right)
 +\sum_{s\notin G_0\cup G_1\cup G_2,\ s\geq3}u_sv_s^T\otimes w_s\\
&=\sum_su_sv_s^T\otimes w_s.
\end{aligned}
\]

Every summed output \(w_s\) in a \(G_j\) belongs to \(K\), so the prefix evaluation matrix remains the identity. The replaced zero tail outputs belong to \(K\), and the other tail outputs remain there. Thus the full three-evaluation shape and all input nonzero predicates persist.

The replacement \(E_{1,0}\) differs from every \(Q_j\): its entries at \((1,0)\) and \((0,1)\) are respectively one and zero, while each \(Q_j\) is symmetric. Every good tail already avoided all three products. Therefore every final tail avoids the three prefix product matrices.

Sort the thirteen complete tail triples by their first input masks as in [tail sorting](../tail_sorting/proof.md). This common permutation preserves the full tensor sum, all three output evaluations, all nonzero input rows and the new product-avoidance predicate. Reconstruct the old baseline and parity/comparator auxiliaries from that final formula. Every previously approved necessary point-support and quotient-output-support predicate applies to this exact shaped formula, and its gate states can likewise be reconstructed. This is one simultaneous existence construction; it does not require the previous primary assignment or auxiliary values to survive the absorption step.

## Direct primary exclusion clauses

For each actual tail slot \(s\) and \(h\in\{1,32,63\}\), exclude the simultaneous first- and second-row pattern \(u_s=v_s=h\). For each of the twelve primary coefficient bits, put its positive literal in the clause when the corresponding bit of \(h\) is zero, and its negative literal when that bit of \(h\) is one. The resulting twelve-literal clause is false exactly on that forbidden simultaneous pattern. There are \(13\cdot3=39\) such clauses, no new variables, and 468 signed literals.

Each ordinary formula of length at most sixteen can be zero-padded, given the approved three-evaluation nonzero-input shape, transformed by the displayed absorption construction, and sorted with these exclusions true. Projection preserves the earlier assignment conditions. The exact clause indices must refer to both independent input rows at the same tail slot; no independent permutation of either factor family is permitted.

## Every tail Hankel-quotient column is nonzero

The only nonzero rank-one Hankel matrices over \(F_2\) are \(Q_0,Q_1,Q_2\). For completeness, suppose \(ab^T\) is nonzero and Hankel. It is symmetric, so choosing \(a_i=1\) gives \(b_j=a_jb_i\) for all \(j\). If \(b_i=0\), then \(b=0\), a contradiction; hence \(b_i=1\) and \(b=a\).

If \(a_0=1\), equal-degree entries at \((0,j)\) and \((1,j-1)\), for \(j=1,\ldots,5\), give \(a_j=a_1a_{j-1}\). Therefore \(a=e_0\) if \(a_1=0\), and \(a=\mathbf1\) if \(a_1=1\). If \(a_0=0\), let \(p\) be its first nonzero coordinate. For \(1\leq p\leq4\), the equal-degree entries \((p,p)\) and \((p-1,p+1)\) would be one and zero, a contradiction. Thus \(p=5\), giving \(a=e_5\). This proves the actual-coordinate classification.

The [full twenty-five-row quotient](../hankel_rank_five_tail_factorization/proof.md) has the Hankel space as its kernel. All final tail products are nonzero and avoid \(Q_0,Q_1,Q_2\); hence their quotient columns \(D_s\) are all nonzero. The previously proved necessary rank bound \(\operatorname{rank}D\leq5\) still applies, so a factorization \(D=BZ\), with \(B\) twenty-five-by-five and \(Z\) five-by-thirteen, exists. For any such factorization, a zero column of \(Z\) produces a zero column of \(D\). Thus every \(Z\) column is nonzero.

Accordingly the final formula and factorization satisfy thirteen five-positive-literal clauses

\[
Z_{0,s}\lor Z_{1,s}\lor Z_{2,s}\lor Z_{3,s}\lor Z_{4,s},\qquad s=3,\ldots,15.
\]

These use no new variables and 65 signed literals once the factor coordinates already exist. Their certified assignment theorem must compose the focused normalization with the earlier necessary constraints and the verified factorization packet; it does not follow from first-row tail distinctness alone. The factor matrix need not have rank exactly five for this focused consequence.
