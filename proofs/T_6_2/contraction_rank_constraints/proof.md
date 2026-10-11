# First-input contraction and invertible-minor certificates for T_6(2)

This document states the first-input and minor fragment only. The object and ordinary coefficient semantics are proved in [encoding semantics](../encoding_semantics/proof.md).

For a first input a, let M_a have output row k and right-input column j:

M_a[k,j] = sum_i a_i T(i,j,k) = a_(k-j) if k>=j, and zero otherwise.

Therefore M_a is the actual six-by-six matrix of quotient multiplication by a. For every b, its matrix-vector product is the truncated product ab by expansion of these entries.

Suppose arbitrary independent u_s,v_s,w_s satisfy all ordinary coefficient identities. Put E_s=sum_i u_s(i)a_i and let S_a be the indices where E_s=1. Substitution and interchange of finite sums give

M_a[k,j] = sum_s E_s v_s(j) w_s(k).

Every F_2 scalar is zero or one, so terms outside S_a vanish. Let C have the output columns w_s for s in S_a and B the second-covector rows v_s for those same indices. The entry identity gives M_a=CB. Hence

rank(M_a)=rank(CB)<=rank(C)<=|S_a|.

This is a necessary weight inequality for the first covectors. It does not impose equality of the input factors or restrictions on the other covectors and outputs; zero and repeated terms remain allowed.

For any six-by-six matrix M, suppose a selected n-by-n submatrix P has an explicitly supplied right inverse N, so PN=I_n. Then

n=rank(I_n)=rank(PN)<=rank(P)<=rank(M).

An exact inverse equation is enough; no independent injectivity premise for the row/column selectors is required. This general lower-rank certificate and the contraction factorization turn actual quotient-matrix minors into verified first-form weight inequalities.

The matching formal module is [Contraction.lean](../../../lean/T_6_2/contraction_rank_constraints/Contraction.lean), namespace `TanukiT62.Contraction`, with `contraction_entries`, `contraction_rank_bound`, `mulVec_is_truncatedProduct`, and `minor_rank_lower`. Agent 3 owns the separate kernel/semantic audit. No published rank bound, exact valuation-rank formula, other-slot constraint, or solver normal form is assumed here.
