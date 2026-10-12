# Point weights strengthen binary three-space supports

Status: complete analytic strengthening argument with additive finite actual-input witnesses and refined averaging sums. Formal verification of the generic count lemmas, finite witnesses and unconditional assembly remains required for certified use. The original [averaging certificate](../support_averaging_lower_bound/certificate.json) and all its embeddings remain unchanged. No outside rank number or backtracking trace is used.

The target is ordinary full multiplication \(F_2[x]_{<6}\times F_2[x]_{<6}\to F_2[x]_{<11}\). First and second input covectors are independently arbitrary and outputs retain all eleven degrees. For an exact ordinary formula of any length, let \(S(E)\) count its first positions active on an explicit input list \(E\).

## Seven actual restricted-form multiplicities

Let \(E=(E_0,E_1,E_2)\) be an independent three-vector input list. The certificate checks an explicit three-by-three coordinate minor with left inverse, so every nonzero coordinate combination \(E(p)=\sum_i p_iE_i\) is an actual nonzero input polynomial. The [point contraction theorem](../nonzero_input_contraction_weights/proof.md) therefore gives at least six active positions at every \(p\in F_2^3\setminus\{0\}\).

At each formula position, the three evaluations on \(E\) give one actual binary row \(h\in F_2^3\). Let \(m_h\) count positions with that row, for the seven nonzero rows \(h=1,\ldots,7\). Positions with zero row vanish on \(E\) and are excluded from these seven counts. Consequently
\[
S(E)=\sum_{h=1}^7m_h,
\qquad W(p):=\sum_{h\cdot p=1}m_h\ge6
\quad(p=1,\ldots,7).
\]
Here \(h\cdot p\) is the actual binary dot product of the three coefficient bits.

For the canonical coordinate plane \(K_h=\ker h\), every nonzero restricted row except \(h\) is active; row \(h\) and row zero are inactive. This follows either from the explicit two-vector kernel basis or from the complete 56-case field check over seven kernels and eight rows. Thus
\[
S(K_hE)=S(E)-m_h.
\]
Let \(A_h\) be its existing lower bound obtained from the unchanged original plane reference and its explicit field inclusion into \(K_hE\). Let \(R\le S(E)\) be the existing averaged bound on the three-list. To strengthen it to \(R+1\), suppose \(S(E)\le R\); then \(S(E)=R\). The plane bounds give \(m_h+A_h\le R\), hence
\[
0\le m_h\le C_h:=R-A_h,
\qquad\sum_hm_h=R.
\]
All subtraction here is ordinary nonnegative integer subtraction, justified by \(A_h\le R\) in the finite witness. No deletion or reindexing of the full tensor formula is needed.

## Two short contradictions

Define a capacity point weight \(C(p)=\sum_{h\cdot p=1}C_h\).

For a **point-cap witness**, the certificate selects a nonzero coordinate point \(p\) with \(C(p)<6\). The coordinate bounds imply \(W(p)\le C(p)<6\), contradicting the actual point contraction lower bound. This proves \(S(E)\ge R+1\).

For a **critical-deficit witness**, the finite data have \(\sum_hC_h>R\), and give a list of nonzero coordinate points with capacity weight exactly six. Every row \(h\) with \(C_h>0\) is nonzero at at least one listed critical point. At such a point, \(6\le W(p)\le C(p)=6\), so the weighted sum is saturated. Because each \(m_h\le C_h\), every contributing count must equal its capacity: otherwise this integer sum would be at most five. Therefore \(m_h=C_h\) for every positive-capacity row, while zero capacities also force equality. Summing gives \(R=\sum_hm_h=\sum_hC_h>R\), a contradiction.

Equivalently, since the counts have smaller total than their capacities, some positive-capacity row must have a deficit. Its designated critical point would then have point weight at most five. Both arguments use only seven integer counts and actual point supports. No exhaustive count-vector enumeration is required.

## Additive finite data and refined hyperplane bounds

[certificate.json](certificate.json) binds the unchanged original certificate by SHA-256 and retains, for each improved original three-list index, its exact original basis and member references, an actual three-by-three input identity minor, the seven \(A_h\) values, \(R\), seven capacities, all capacity point weights and the selected contradiction witness. The complete finite scope has 258 improvements: 222 point-cap witnesses and 36 critical-deficit witnesses. Each improves its existing lower bound by one.

All other original three-list bounds are retained. The resulting distributions, using exactly the original indices and canonical embeddings, are:

| List length | Records | Refined lower-bound distribution |
| ---: | ---: | --- |
| 3 | 1,395 | 132 with 11, 496 with 12, 767 with 13 |
| 4 | 651 | 7 with 12, 101 with 13, 543 with 14 |
| 5 | 63 | 3 with 14, 60 with 15 |

For every original four-list, insert the proved refined three-list bounds into its unchanged fifteen-member averaging family, with activity cap fourteen. The additive strict sum \(14(L-1)<\sum A\) gives its refined bound. For every original five-list, do the same with its unchanged thirty-one four-list members and activity cap thirty. Every actual member inclusion remains the original checked field identity; only the independently proved lower number consumed by the average changes.

The original sixty-three hyperplane links then give, in every exact full formula,
\[
S(\ker h)\ge
\begin{cases}
14,&h\in\{1,32,63\},\\
15,&h\notin\{1,32,63\}.
\end{cases}
\]
These are precisely the three rational evaluation words at zero, infinity and one. The kernel support sum is now \(3\cdot14+60\cdot15=942>15\cdot62=930\), again proving ordinary lower sixteen, without a literature premise. The improved bound still does not exclude length sixteen.

At length sixteen, any nonevaluation first row can occur at most once, since all its occurrences are inactive on a support-fifteen kernel. Every evaluation row can occur at most twice by its support-fourteen kernel. The same statements apply to the independent second slot by exchanging inputs.

In the three-evaluation normalized formula, each evaluation row already occurs once in the selected prefix, so its tail multiplicity is at most one. Every nonevaluation row also has tail multiplicity at most one. Thus all thirteen first rows in the tail are pairwise distinct; the same independent second-row statement holds. Only the first tail list is numerically sorted. The stronger necessary field fact justifies a first-slot strict tail order or exact adjacent-equality exclusions after their own Lean/Boolean and literal audits. No independent permutation of the two lists is allowed.

The read-only verifier checks source hashes, actual input minor identities, every original index/basis/member binding, all point-cap or critical-cover conditions, the unchanged/refined three lower array, all 651 refined four sums, all 63 refined five sums and the complete hyperplane map. Its native success is corroboration rather than a formal premise. Certified use requires formal verification of all those actual field and finite-scope interfaces.

There is a clear limit to this route: each three-list bound is at most thirteen, so fifteen such bounds sum to at most 195; they cannot exceed \(14\cdot14=196\) to prove a four-list support fifteen by this average. A fourteen-column first-form profile consisting of all fifteen nonzero four-coordinate covectors except one satisfies point support at least seven, every plane support at least eleven and every three-list support at least thirteen. Those count inequalities alone therefore cannot exclude fourteen active positions on a four-list. A further rank-seventeen argument needs additional actual tensor structure or a different global obstruction.
