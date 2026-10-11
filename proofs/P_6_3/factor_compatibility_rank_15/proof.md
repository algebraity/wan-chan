# A finite factor-compatibility obstruction to rank fourteen

Status: complete analytic implication with native finite support and graph candidates. The compact hyperplane inference has passed independent analytic/native review. The complete four-space labels and graph clique bound are undergoing independent verification; all remain pending Lean. Exact rank fifteen is not yet certified by this document.

Let an ordinary length-fourteen formula compute the genuine full product of degree-below-six polynomials over F3. First and second input functionals are independent and outputs have eleven actual coefficients. Normalize each nonzero first functional up to scalar to its projective word, highest nonzero trit one. We use only the first slot in this obstruction; no selected evaluation-product normalization or simultaneous ordering is required.

The [compact support argument](../compact_support_averaging_lower_bound/proof.md) establishes the following necessary conditions on such a formula:

* every first factor is nonzero;
* each of the 360 nonevaluation projective classes occurs at most once;
* each of the four evaluation classes, words 1,243,364,455, occurs at most twice.

These conditions arise from support at least thirteen on every nonevaluation five-dimensional hyperplane and at least twelve on the four evaluation hyperplanes. They are not outside literature premises.

Consider two distinct nonevaluation projective classes h,l that occur among first factors. Their common kernel S=ker h∩ker l is four-dimensional, because the functionals are independent. Both selected positions are inactive on S. Thus the full formula has at most twelve active positions on S. Every four-space support-thirteen theorem therefore rules out that pair.

Define a graph on the 360 nonevaluation projective classes: an edge is allowed if the computed support lower bound on their common four-dimensional kernel is at most twelve. Allowing such an edge does not claim existence of a formula; it conservatively retains every pair not ruled out by this support test. Every set of distinct nonevaluation factors in a hypothetical formula is necessarily a clique in this graph.

The finite support labels are produced by the same coordinate-kernel inference as the compact proof. For each actual four-space, enumerate its forty coordinate kernel three-spaces; each three-space has thirteen coordinate kernel planes. Give each plane lower bound max(8,q), where q is the rank of its actual eleven-by-twelve full-product coefficient matrix. The dimension-eight bound uses four nonzero contraction counts; the q bound uses an invertible field minor. Round the thirteen-plane sum upward after dividing by twelve, then round the forty-three-space sum upward after dividing by thirty-nine. These are support lower bounds on arbitrary full formulas, with zero restrictions contributing zero to all counts.

All 11011 four-dimensional ambient subspaces have unique reduced-row-echelon bases. The resulting lower-bound distribution is thirteen spaces with bound eleven, 492 with bound twelve, and 10506 with bound thirteen. Only the 505 spaces in the first two groups can produce allowed edges. Their two-dimensional annihilators each have four projective points, and any two of those points have exactly that four-space as common kernel. Connecting all pairs from each such four-point dual line, then discarding the four evaluation vertices, therefore constructs exactly the conservative graph. There is no transfer from a cyclic, quotient, or symmetric tensor.

The native graph has 360 vertices and 1584 edges. Ordered clique enumeration produces:

360 singletons, 1584 pairs, 628 triples, 37 quadruples, and zero five-cliques.

Every larger clique contains a five-clique, so the graph has clique number four. This conclusion must be closed by an actual finite completeness theorem: merely listing some maximal cliques or observing a search failure is insufficient. A checked recursive clique enumeration, a complete 37-quadruple cover with no common extending vertex, or a proved proper four-coloring would each suffice if accompanied by the appropriate generic graph theorem.

A proper four-coloring has now been found natively and is retained with the graph certificate. Every one of the 360 vertices has a color in {0,1,2,3}, and all 1584 graph edges join different colors. This supplies the shortest formal route: colors inject any clique into a four-element set. The exhaustive clique counts are corroboration only; they need not be a premise once the full edge list and proper coloring have been checked.

It follows that at most four nonevaluation factor classes occur. Their multiplicities are at most one. The four evaluation classes have multiplicities at most two, accounting for at most eight further positions. There are no zero first factors. Thus the entire supposed fourteen-term list has at most 4+8=12 positions, a contradiction.

The compact support theorem already excludes all lengths below fourteen. Alternatively any shorter ordinary formula could be padded by zero-output terms to length fourteen; the obstruction applies to that exact padded formula as well. Therefore closing these finite premises proves that every ordinary formula has length at least fifteen. The independently checked literal fifteen-term upper witness then gives exact ordinary rank fifteen.

The remaining finite trust boundary is substantial and explicit. Agent3 must validate the output-minor bounds and both nested finite count rules for the complete four-space scope, verify the conservative graph construction for every pair, prove the exhaustive no-five-clique statement, and compose these with the already described projective multiplicity and zero-factor consequences. The current Python data is evidence for these finite facts, not a Lean proof. This argument uses no UNSAT result from the live rank-fourteen CDCL search; either route must receive its own completed verification before a final exact rank claim.
