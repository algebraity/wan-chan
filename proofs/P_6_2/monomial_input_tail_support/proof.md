# Binary monomial support in the thirteen-term normalized tail

Status: complete analytic field-to-clause implication for Agent 3 formalization and Root's exact emitter calibration. The necessary contraction proof is [six active positions at every nonzero input](../nonzero_input_contraction_weights/proof.md). No literature lower bound or assumed rank sixteen enters this packet.

Take an exact ordinary sixteen-slot full polynomial formula with the [three-evaluation shape](../three_evaluation_product_normalization/proof.md). Its first and second prefix rows at positions zero, one and two have masks \(1,32,63\), respectively. Each input coefficient at coordinate \(i\) therefore has two active prefix positions when \(i=0,5\), and one active prefix position when \(i=1,2,3,4\). Since multiplication by \(x^i\) has rank six in the actual full product, each independent input slot has at least six active positions at that coordinate.

It follows that each of the thirteen tail positions \(3,\ldots,15\) has an ordinary support lower count:
\[
\#\{s\text{ in tail}:u_s(i)=1\}\ge
\begin{cases}4,&i=0,5,\\5,&i=1,2,3,4,\end{cases}
\]
and likewise with \(v\) in place of \(u\). Removing the explicit prefix counts is a finite disjoint-cardinality identity, without identifying the two input rows.

For thirteen Boolean bits, at least \(k\) true values is equivalent to every subset of \(14-k\) positions containing a true bit. If \(k\) bits are true, at most \(13-k\) are false, so such a subset cannot be all false. Conversely, fewer than \(k\) true bits leave at least \(14-k\) false positions and hence a violating subset. With true meaning actual field coefficient one, the exact clauses are therefore the positive primary disjunctions over each ten-tail-position subset at coordinates zero/five and each nine-tail-position subset at the four middle coordinates, separately in the two input families.

The clause counts are
\[
2\left(2\binom{13}{10}+4\binom{13}{9}\right)
=2(2\cdot286+4\cdot715)=6864,
\]
with 1,144 ten-literal clauses and 5,720 nine-literal clauses, totaling 62,920 literal occurrences. No new variables or evaluation gates are required. The packet mentions the existing binary primary bits only. Literal numbering and deterministic subset/coordinate/slot order remain Root's independently calibrated implementation interface.

An equivalent less simplified family retains the selected prefix zero literals: use the eleven-position set consisting of one selected zero position plus ten tails at either endpoint coordinate, or both selected zero positions plus nine tails at a middle coordinate. The arbitrary exact sixteen-slot contraction theorem directly proves these positive eleven-literal clauses. In the three-evaluation shape the selected bits are false and the clauses reduce precisely to the shorter family above. An emitter must choose and calibrate one actual family rather than silently mixing the counts.

For the shorter packet, every model of the baseline and three-evaluation shape already satisfies these clauses on its identical primary and auxiliary values. Circuit soundness gives exactness, the selected shape gives the prefix counts, and the support theorem gives the residual counts. No formula reconstruction, new normalization, sorting or fresh auxiliary allocation occurs in this extension. Projection supplies the converse implication; compose with the earlier complete ordinary/genuine polynomial model bridge and zero padding. If tail sorting is already present it is preserved because the assignment is unchanged, and all previous parity/comparison gate values stay exactly those of the old model.
