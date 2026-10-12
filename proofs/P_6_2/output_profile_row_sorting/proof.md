# Sort the thirteen rows of the standalone output profile

Status: complete analytic permutation and exact comparator-extension proof. Certified use requires formal verification of the eight-bit comparator and an independent emitted-literal audit. Zero and repeated profile rows are allowed, so the order is nondecreasing.

Use the standalone thirteen-by-eight Boolean profile of [output projection](../output_profile_projection/proof.md). Its constraints are the actual per-row eight-bit evaluations, their shared parity DAG, and all 255 positive cardinality families. Write the unsigned row word as \(X_s=\sum_{j=0}^{7}2^j(x_s)_j\), for the thirteen profile row indices.

Every permutation \(\pi\) of those indices preserves each mask's support count: the evaluations of \(m\) on the new rows are precisely the old evaluations reindexed by \(\pi\). The complete positive subset clause family is also preserved, because a permutation sends its subsets bijectively to all subsets of the same size. The per-row parity DAG has the same mask dependency structure on every row, so permute its whole row blocks together with the eight primary bits. All its old exact XOR gates remain true. Equivalently, reconstruct those states from the permuted row bits by the proved parity recurrence.

The thirteen unsigned words lie in a finite total order, so there is a permutation putting them in nondecreasing order. Applying that permutation to the primary rows and their parity-state blocks gives a sorted model of the same standalone profile constraints. This normalization concerns the projected output-code instance, whose variables have no retained input-factor coordinates. It gives no simultaneous ordering of a full tensor formula's independent input lists and outputs.

For each of the twelve adjacent sorted pairs, write its eight actual primary bits as \(x_7,\ldots,x_0\) and \(y_7,\ldots,y_0\). Define seven exact XOR states \(d_i=x_i\mathbin{\mathrm{xor}}y_i\), for \(i=1,\ldots,7\), and six exact conjunction states

\[
p_5=\neg d_7\land\neg d_6,\qquad
p_k=p_{k+1}\land\neg d_{k+1}\quad(k=4,3,2,1,0).
\]

Thus \(p_k\) is true exactly when the bits with indices greater than \(k\) agree. Require the eight comparator clauses

\[
(\neg x_7\lor y_7),\qquad
(d_7\lor\neg x_6\lor y_6),\qquad
(\neg p_k\lor\neg x_k\lor y_k)\quad(k=5,\ldots,0).
\]

If the words agree, all eight clauses hold. Otherwise take their largest differing coordinate. All higher coordinates agree, and the appropriate clause at this coordinate requires the bit pair to be \((0,1)\). Once that bit pair occurs, the larger-index difference makes every later comparison clause vacuous; equal higher bits satisfy the earlier clauses. Therefore the exact gates and these clauses are equivalent to the unsigned inequality \(X\leq Y\).

Choose every fresh comparator state from these recurrences. Since the rows are already sorted, all adjacent comparator clauses hold. Conversely, any model of the sorted instance projects to an unsorted profile model. Consequently the unsorted profile instance is satisfiable if and only if this sorted profile instance is satisfiable. Combining with [ordinary formula projection](../output_profile_projection/proof.md), a checked refutation of the sorted instance also rules out ordinary rank at most sixteen; with the [seventeen-term witness](../rank_17_upper_bound/proof.md), it would prove rank exactly seventeen. No such refutation is supplied here.

This exact comparator uses thirteen fresh states per adjacent pair: seven XOR states and six AND states. Its clauses are 28 ternary XOR clauses, eighteen AND clauses and eight final ordering clauses, totaling 54. Its signed literal count is \(7\cdot12+6\cdot7+2+7\cdot3=149\). Across twelve adjacent pairs, sorting adds 156 variables, 648 clauses and 1,788 signed literals. Under the complete profile allocation of the projection proof, the sorted profile therefore has 3,471 variables, 144,688 clauses and 1,246,317 signed literals. The variable intervals, singleton mappings, state recurrences, eight final clauses and complete cardinal families require independent literal calibration.
