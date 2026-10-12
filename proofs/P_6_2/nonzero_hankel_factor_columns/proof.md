# Nonzero actual Hankel quotient and selected factor columns

Status: complete same-assignment analytic implication from the focused tail normalization and the actual-column selector packet. Formal verification and the old-literal audit are required for certified use. No finite output-code classification, lower-sixteen bound or rank-five equality is assumed.

Use an exact three-evaluation-shaped formula with the [focused tail-product avoidance](../tail_prefix_product_avoidance/proof.md). Its thirteen actual tail product matrices are nonzero and avoid the three prefix rank-one Hankel matrices. That proof classifies every nonzero rank-one binary Hankel matrix and proves that every actual column \(D_s\) of the twenty-five-row Hankel quotient is nonzero. Thus

\[
 \forall s\in\{0,\ldots,12\},\qquad
 \exists r\in\{0,\ldots,24\}:D_{r,s}=1.
\]

The [Hankel factor packet](../hankel_rank_five_tail_factorization/proof.md) already fixes its first XOR state \(q_{1,r,s}\) to the actual quotient entry \(D_{r,s}\), using the two exact old baseline pair-product atoms. Therefore every satisfying assignment with the focused normalization satisfies the thirteen positive clauses

\[
 \bigvee_{r=0}^{24}q_{1,r,s}\qquad(s=0,\ldots,12).
\]

These clauses state a necessary property of the already forced actual entries, rather than imposing new free representatives of the quotient.

The [actual-column selector packet](../hankel_column_basis_selection/proof.md) gives exactly one selected actual tail index \(\kappa_d\) for each factor column \(d=0,\ldots,4\), and its guarded equalities give

\[
 B_{r,d}=D_{r,\kappa_d}\quad\text{for every }r.
\]

The selected actual column is nonzero, so each \(B_d\) is nonzero. Hence the same old assignment satisfies the five positive clauses

\[
 \bigvee_{r=0}^{24}B_{r,d}\qquad(d=0,\ldots,4).
\]

Repeated selections are allowed and create no issue: repeated factor columns are copies of the same nonzero actual column. No independence of the selected columns is used.

Together the exact consequence has no new variables, eighteen twenty-five-literal positive clauses and 450 signed literals. Every old primary, baseline product atom, quotient XOR state, selector, factor coordinate and dependent auxiliary is retained. The old gates and selector guards already prove the required values, so this is a same-assignment implication, not a new normalization or factor-coordinate reselection. Projection immediately preserves the old clauses.

For the existing literal allocation, quotient row \(r\) and tail position \(s\) have first-XOR identifier \(17959+10(13r+s)\), and factor coordinate \(B_{r,d}\) has identifier \(17764+5r+d\). The intended clause scopes are therefore the thirteen lists over the first expression with fixed \(s\), followed by five lists over the second expression with fixed \(d\). Certified use must authenticate these intervals against the unchanged factor emitter and match the existing twenty-five-row order and thirteen actual tail positions. The implication depends on focused avoidance and actual-column selection already being jointly available for the assignment; it is not a consequence of arbitrary rank-at-most-five factorization alone.
