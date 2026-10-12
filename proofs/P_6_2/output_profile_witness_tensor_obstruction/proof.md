# A tensor obstruction to the saved thirteen-row output profile

Status: complete analytic obstruction with six explicit actual-coordinate invertible minors. Formal verification is required for a checked tensor exclusion. The conclusion excludes the specified profile for an exact three-evaluation-shaped formula; it does not establish a global rank bound.

The [saved profile](../output_profile_witness/proof.md) has thirteen actual eight-coordinate tail output rows

\[
x=(2,35,53,73,107,112,131,168,184,187,205,223,247).
\]

For each eight-coordinate covector mask \(q\), let \(W(q)\) be the number of rows with actual binary dot product \(q\cdot x_s=1\). Direct counting gives

\[
W(48)=4,\qquad W(88)=3,\qquad W(104)=3.
\]

These are natural counts, not field sums. The masks satisfy \(48\mathbin{\mathrm{xor}}88=104\), which is addition of their actual covectors over \(F_2\).

## The prefix selects an actual contraction

Suppose an exact sixteen-slot full binary polynomial-product formula has the [three-evaluation shape](../three_evaluation_product_normalization/proof.md) and these tail output rows. Write its full output columns as \(w_s\in F_2^{11}\). The prefix outputs \(w_0,w_1,w_2\) are dual to the three output evaluations

\[
\eta_0(y)=y_0,\qquad \eta_\infty(y)=y_{10},\qquad
\eta_1(y)=\sum_{k=0}^{10}y_k.
\]

Every tail output is annihilated by all three evaluations. Extend \(q\) to the actual eleven-coordinate covector \(\widetilde q\) supported on output coordinates \(1,\ldots,8\), with mask \(q\ll1\). Set

\[
a=\widetilde q(w_0),\qquad b=\widetilde q(w_1),\qquad
c=\widetilde q(w_2),\qquad
p=\widetilde q+a\eta_0+b\eta_\infty+c\eta_1.
\]

The identity prefix evaluation matrix gives \(p(w_j)=0\) for each prefix \(j=0,1,2\). Tail outputs lie in the common evaluation kernel, so \(p(w_s)=\widetilde q(w_s)=q\cdot x_s\) on every tail. Contracting the exact tensor coefficient equations with \(p\) consequently gives the actual six-by-six Hankel matrix

\[
M(p)_{i,j}=p_{i+j}
=\sum_{s=3}^{15}(q\cdot x_{s-3})\,u_s(i)v_s(j).
\]

The right side is a sum of exactly \(W(q)\) rank-one products, each of matrix rank at most one. Therefore

\[
\operatorname{rank}M(p)\leq W(q).
\]

This argument keeps the prefix evaluation values. Taking the minimum of the eight possible adjusted contraction ranks discards information that is decisive for this particular profile.

## Three covectors force incompatible prefix evaluations

For each \(q\in\{48,88,104\}\), assume \(a=0\). The actual mask of \(p\) is then

\[
(q\ll1)\mathbin{\mathrm{xor}}(b\ll10)
\mathbin{\mathrm{xor}}(c\cdot2047),\qquad b,c\in\{0,1\}.
\]

The [certificate](certificate.json) gives the following invertible minors. Each minor uses actual input coordinates, listed in increasing order; each saved row mask and inverse mask uses the listed column coordinates in their listed order.

| Covector \(q\) | \(c\) | Input rows | Input columns | Minor row masks | Inverse row masks |
| --- | --- | --- | --- | --- | --- |
| 48 | 0 | 0,1,2,3,4 | 1,2,3,4,5 | 16,24,12,6,3 | 31,15,7,3,1 |
| 48 | 1 | 0,1,2,3,4 | 0,1,2,3,4 | 31,15,7,19,25 | 21,30,15,6,3 |
| 88 | 0 | 0,1,2,5 | 0,2,3,4 | 8,12,6,3 | 15,7,3,1 |
| 88 | 1 | 0,1,2,5 | 0,2,3,4 | 7,3,9,12 | 15,13,3,11 |
| 104 | 0 | 0,1,2,4 | 0,2,3,4 | 8,4,10,7 | 15,5,2,1 |
| 104 | 1 | 0,1,2,4 | 0,2,3,4 | 7,11,5,8 | 15,5,11,8 |

Every listed row-column degree is less than ten, so changing \(b\), which changes only coefficient ten, leaves the minor unchanged. Thus the six literal matrices cover all twelve actual contraction cases. Multiplication of each minor by its displayed inverse in either order yields the actual identity matrix over \(F_2\). Their respective sizes are five for \(q=48\) and four for \(q=88,104\). Since a submatrix cannot have larger rank than its ambient matrix, they imply

\[
\operatorname{rank}M(p)\geq5>W(48)
\quad\text{or}\quad
\operatorname{rank}M(p)\geq4>W(q),\quad q\in\{88,104\}.
\]

This contradicts the preceding contraction rank upper bound. Hence, in any hypothesized formula with this profile, each of the three covectors must satisfy

\[
\widetilde {48}(w_0)=\widetilde {88}(w_0)
=\widetilde {104}(w_0)=1.
\]

Actual covector linearity and \(48+88=104\) instead give

\[
\widetilde {104}(w_0)=\widetilde {48}(w_0)+\widetilde {88}(w_0)=1+1=0,
\]

a contradiction. No exact three-evaluation-shaped sixteen-slot formula has this output profile.

The conclusion depends only on the multiset of tail output rows, because every \(W(q)\) is invariant under a common permutation of complete tail triples. The proof uses no tail input order, prefix-product avoidance, Hankel factorization, matrix-rank-five premise, finite code classification or SAT refutation. In particular it also applies before the focused avoidance normalization.

[verify.py](verify.py) authenticates the saved profile bytes, decodes the actual coordinate convention, counts the three supports, checks all twelve adjusted covectors against the six saved minors, and verifies both inverse orders. The finite computation checks 228 inverse-product field entries and the mask-line identity. It performs no rank search and imports no minor-generation routine. The generic exact-formula-to-adjusted-contraction argument remains a separate formalization requirement.

This result proves that the pure support profile has no tensor realization in the specified normalized shape. Other satisfying output profiles have not been excluded by this result, so the ordinary full-product rank interval remains unresolved.
