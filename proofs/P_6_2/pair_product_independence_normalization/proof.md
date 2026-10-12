# Normalize to sixteen independent pair products

Status: complete constructive analytic normalization and exact-rank consequence. Certified use requires formal verification of the construction, its joint reachability through the earlier constraints and the concrete new factor clauses. No lower-sixteen theorem is assumed.

Suppose an exact ordinary formula of length at most sixteen exists for full multiplication \(F_2[x]_{<6}\times F_2[x]_{<6}\to F_2[x]_{<11}\). Zero-pad it and apply [three-evaluation normalization](../three_evaluation_product_normalization/proof.md). Write its sixteen pair-product matrices as \(R_s=u_sv_s^T\in M_6(F_2)\) and its eleven-coordinate outputs as \(w_s\). The first three products are

\[
R_0=e_0e_0^T,\quad R_1=e_5e_5^T,\quad R_2=\mathbf1\mathbf1^T.
\]

Their outputs give identity evaluations for \(\eta_0(w)=w_0\), \(\eta_\infty(w)=w_{10}\), \(\eta_1(w)=\sum_kw_k\). Every tail output belongs to \(K=\ker\eta_0\cap\ker\eta_\infty\cap\ker\eta_1\). The three prefix matrices are independent: a middle off-diagonal coordinate detects the coefficient of \(R_2\), after which coordinates \((0,0)\) and \((5,5)\) detect those of \(R_0,R_1\).

## Eliminate dependencies using only tail positions

First, whenever a tail pair product is zero, replace both its factor rows and its output by zero. Its tensor contribution was zero already; all three output evaluations remain zero. Mark that tail slot vacant. Every remaining nonzero pair product has two nonzero factor rows.

If the nonzero pair products are dependent, choose a nonzero relation \(\sum_s\lambda_sR_s=0\), with coefficients supported on their nonvacant slots. The relation must involve a tail slot because the prefix products are independent. Choose such a slot \(i\geq3\) with \(\lambda_i=1\). Then

\[
R_i=\sum_{s\ne i}\lambda_sR_s.
\]

For each other nonvacant slot, set \(w'_s=w_s+\lambda_sw_i\). Vacate slot \(i\) by replacing both its factor rows and its output by zero. All other factor rows are unchanged. The full tensor sum is preserved because

\[
\sum_{s\ne i}R_s\otimes(w_s+\lambda_sw_i)
=\sum_{s\ne i}R_s\otimes w_s+R_i\otimes w_i.
\]

The eliminated output \(w_i\) lies in \(K\). Adding a multiple of it to any output preserves each of the three actual evaluation values. Thus all prefix output evaluations stay the identity and all other tail outputs remain in \(K\). Previously vacant slots have relation coefficient zero and stay vacant.

The number of nonzero products decreases by one, whereas their span stays unchanged. Iterate until the nonvacant pair products are independent. This terminates after at most thirteen eliminations. The three prefix products were never vacated or changed. Let the resulting independent family have size \(d\); its span is the original pair-product span.

## Complete the family with rank-one matrix units

For each output degree \(k=0,\ldots,10\), the actual contracted target matrix is \(H_k(i,j)=[i+j=k]\). The coefficient equations give \(H_k=\sum_s(w_s)_kR_s\), so the product span contains all eleven \(H_k\). They are independent because their nonzero anti-diagonals are disjoint. In particular \(d\geq11\).

If fewer than sixteen nonvacant products remain, their span is a proper subspace of the 36-dimensional matrix space. The 36 standard matrix units \(E_{a,b}=e_ae_b^T\) span that whole space, so at least one lies outside the current span. Fill a vacant tail slot with its two actual nonzero factor rows \(e_a,e_b\), and give it output zero. It contributes nothing to the tensor sum and its three output evaluations vanish. Its product extends the independent family by one.

Repeat until all sixteen pair products are independent. At each step the current dimension is below sixteen and hence below 36, so an outside standard matrix unit exists. The final formula has exactly sixteen independent pair products, nonzero first and second factor rows everywhere, the original three prefix products, identity prefix output evaluations and zero tail output evaluations. It still reconstructs the genuine full polynomial product. Zero outputs are permitted.

A common permutation of the thirteen complete tail triples may now sort the first input masks as in [tail sorting](../tail_sorting/proof.md). This preserves independence, the complete tensor sum and all field shape predicates. The independent second factors move with their whole triples. All baseline gates and the earlier input/output parity and comparator states can be reconstructed from this final formula. Necessary point-support and quotient-output support predicates apply to it because it is again an exact formula with the same approved shape.

This is an existence normalization. It need not preserve the original primary coordinates or their auxiliary values, and it does not assert that every previously normalized formula already has independent products. Its certified model theorem must construct one simultaneous final assignment satisfying the earlier approved constraints and the new condition, from every ordinary formula of length at most sixteen.

## The full Hankel quotient has rank exactly five

Let \(H\subset M_6(F_2)\) be the space of actual Hankel matrices, whose entries depend only on integer degree \(i+j\). It has dimension eleven, with basis \(H_0,\ldots,H_{10}\). Let \(Q:M_6(F_2)\to F_2^{25}\) be the [full equal-degree quotient](../hankel_rank_five_tail_factorization/proof.md), subtracting each degree's actual base entry from its nonbase entries. Over \(F_2\), subtraction is addition. Its kernel is precisely \(H\).

The final product span \(S\) has dimension sixteen and contains \(H\). Therefore the restriction \(Q|_S\) has kernel \(S\cap H=H\), and rank-nullity gives

\[
\dim Q(S)=16-11=5.
\]

The prefix products belong to \(H\), so their quotient columns vanish. The twenty-five-by-thirteen tail matrix \(D\), with columns \(Q(R_s)\), therefore satisfies

\[
\boxed{\operatorname{rank}D=5.}
\]

Consequently a factorization \(D=BZ\), with \(B\in F_2^{25\times5}\), \(Z\in F_2^{5\times13}\), exists with both matrices of rank five. Choose five actual tail columns forming a basis of \(Q(S)\) for \(B\), and use each tail column's coordinates for \(Z\). For any such five-column factorization of this final \(D\), the general inequalities \(\operatorname{rank}D\leq\min(\operatorname{rank}B,\operatorname{rank}Z)\leq5\) likewise force both factor ranks to equal five.

## Every normalized tail quotient column is nonzero

The only nonzero rank-one Hankel matrices over \(F_2\) are the three prefix products. Here is an elementary proof. If \(ab^T\) is nonzero and Hankel, it is symmetric. Choose \(a_i=1\). Symmetry gives \(b_j=a_jb_i\) for every \(j\); if \(b_i=0\), then \(b=0\), contrary to nonzero product. Thus \(b_i=1\) and \(b=a\).

If \(a_0=1\), equal-degree entries at \((0,j)\) and \((1,j-1)\), for \(j=1,\ldots,5\), give \(a_j=a_1a_{j-1}\). Hence \(a=e_0\) when \(a_1=0\), and \(a=\mathbf1\) when \(a_1=1\). If \(a_0=0\), let \(p\) be the first nonzero coordinate. Were \(1\leq p\leq4\), the equal-degree entries \((p,p)\) and \((p-1,p+1)\) would be respectively one and zero, a contradiction. Thus \(p=5\), giving \(a=e_5\). This proves the classification in actual input coordinates.

If a final tail column \(D_s\) were zero, its nonzero rank-one product \(R_s\) would belong to \(H\), and so equal one of the three prefix products. That would contradict independence of all sixteen products. Thus each tail quotient column is nonzero. In any factorization \(D=BZ\), a zero column of \(Z\) gives a zero column of \(D\). Therefore

\[
\boxed{(Z_{0,s},Z_{1,s},Z_{2,s},Z_{3,s},Z_{4,s})\ne0\in F_2^5.}
\]

Equivalently, every tail coordinate column of \(Z\) satisfies the five-positive-literal clause \(Z_{0,s}\lor Z_{1,s}\lor Z_{2,s}\lor Z_{3,s}\lor Z_{4,s}\). There are thirteen such clauses and no new variables. These clauses and any full-rank factor condition are justified by the present existence normalization; they are not consequences of tail first-row distinctness alone. Certified application requires the joint normalized-assignment theorem and the exact existing factor-coordinate mapping.
