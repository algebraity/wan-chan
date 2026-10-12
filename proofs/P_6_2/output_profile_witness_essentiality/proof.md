# Every row of the saved output profile is essential

Status: complete analytic implication with a direct actual-coordinate finite certificate. Formal verification is required before using it to interpret a restricted tensor search. This implication concerns the specified output profile; it gives no global rank bound.

Let an exact sixteen-slot formula for the full binary polynomial product have the [three-evaluation shape](../three_evaluation_product_normalization/proof.md). The prefix input products are the three matrices

\[
Q_0=e_0e_0^T,\qquad Q_1=e_5e_5^T,\qquad Q_2=\mathbf1\mathbf1^T.
\]

All first and second input rows are nonzero. The three prefix output evaluations are the identity, and each of the thirteen tail outputs belongs to their common kernel. Let \(x_s\in F_2^8\) consist of the actual tail output coordinates \(1,\ldots,8\), in the order of the thirteen tail slots. For an actual covector \(q\in F_2^8\), define the natural support count

\[
W_x(q)=\#\{s:q\cdot x_s=1\}.
\]

The [quotient-output support theorem](../output_quotient_tail_support/proof.md) applies to every such exact shaped formula and gives \(W_x(q)\geq L_q\) for each nonzero mask \(q\). In particular, this statement also applies after any exact shape-preserving change of the formula.

## General active tight-bound implication

Suppose for a particular tail slot \(s\) there is a nonzero covector \(q\) such that

\[
q\cdot x_s=1,\qquad W_x(q)=L_q.
\]

Then its input product cannot equal any \(Q_j\). Indeed, assume \(u_sv_s^T=Q_j\). Over the actual binary field this implies \(u_s=v_s=h_j\), where \(h_j\) is the corresponding prefix input row: an entry with \((h_j)_i=1\) forces \((u_s)_i=(v_s)_i=1\), and row and column \(i\) of the product recover the two complete rows.

Apply the one-tail absorption construction from [prefix-product avoidance](../tail_prefix_product_avoidance/proof.md). Add \(w_s\) to the matching prefix output \(w_j\), set \(w_s\) to zero, and replace the two tail input rows by \((e_1,e_0)\). The former contribution \(Q_j\otimes w_s\) is exactly transferred to the prefix, so the full product tensor remains unchanged. Since \(w_s\) belongs to the common evaluation kernel, the three-evaluation shape persists. Both replacement input rows are nonzero. Every other tail output remains unchanged.

Consequently the new quotient output profile \(x'\) differs only by replacing \(x_s\) with zero. The chosen dot product was one, so the actual natural count satisfies

\[
W_{x'}(q)=W_x(q)-1=L_q-1<L_q.
\]

This contradicts the necessary support theorem for the new exact shaped formula. Therefore the original tail product already avoids all three prefix products. This argument uses a temporary formula solely to derive a contradiction; it does not replace or renormalize the output profile whose tensor feasibility is being considered.

If every tail slot has an active tight covector, all thirteen original tail products avoid the prefixes. The rank-one Hankel classification in the linked avoidance proof then implies that every original twenty-five-coordinate Hankel-quotient column \(D_s\) is nonzero. Every factorization \(D=BZ\) therefore has a nonzero \(Z_s\). These are consequences for the original primaries, rather than conclusions about a different normalized profile.

## The explicit profile

For the [saved satisfying profile](../output_profile_witness/proof.md), take the following aligned rows and covectors:

| Tail index | Row mask \(x_s\) | Tight covector mask \(q_s\) | \(W_x(q_s)=L_{q_s}\) |
| --- | --- | --- | --- |
| 0 | 2 | 7 | 4 |
| 1 | 35 | 43 | 5 |
| 2 | 53 | 4 | 4 |
| 3 | 73 | 7 | 4 |
| 4 | 107 | 27 | 5 |
| 5 | 112 | 20 | 4 |
| 6 | 131 | 41 | 4 |
| 7 | 168 | 27 | 5 |
| 8 | 184 | 20 | 4 |
| 9 | 187 | 20 | 4 |
| 10 | 205 | 4 | 4 |
| 11 | 223 | 4 | 4 |
| 12 | 247 | 4 | 4 |

Here masks decode the actual eight binary coordinates, and \(q\cdot x\) is the parity of the bitwise intersection. The [certificate](certificate.json) records the literal rows, these thirteen actual active dot products, the actual support counts, and the lower values from the unchanged source certificate. [verify.py](verify.py) checks the two source byte hashes, all 255 profile support bounds, every active tight equality, and each single-row deletion. Its finite calculations contain no input-factor or tensor-feasibility claim.

Thus every exact three-evaluation-shaped formula with this specified output profile already satisfies the focused prefix-product exclusions and the consequent nonzero \(D\) and \(Z\) column conditions. The statement is invariant under a common permutation of the thirteen complete tail triples, with the tight covector assigned to the corresponding permuted row. Such a permutation preserves the actual tensor sum. It does not permit independently permuting either input family, and it need not preserve a previous first-input sorting condition.

A fixed-profile CNF may use this implication to justify the focused exclusions without changing its fixed output rows, once the implication and the emitted assignment bridge are formally checked. Fixing a particular parity-check factor or selector assignment additionally requires the separate [output-kernel factor normalization](../hankel_output_parity_check_factorization/proof.md), including any coordinate conventions or pivot conditions used by that branch. An UNSAT result for one fixed profile still excludes only that specified profile under its verified normalization conditions; it does not exclude all rank-sixteen formulas.
