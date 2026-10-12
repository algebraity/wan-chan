Let a cached branch row have node depth \(d\), packed prefix \(p\), projected-span index \(s\), and stabilizer mask \(h\). Define its child summary by
\[
\sigma(r)=(r.\mathrm{node.depth},r.\mathrm{node.packedPrefix},
           r.\mathrm{spanIndex},r.\mathrm{stabilizerMask}).
\]
For an arbitrary original `BranchLookup` \(c\), suppose a natural-indexed summary getter \(S\) satisfies, for every \(j\in\mathbb N\),
\[
S(j)=((c.\mathrm{node}(j)).\mathrm{depth},
      (c.\mathrm{node}(j)).\mathrm{packedPrefix},
      c.\mathrm{spanIndex}(j),c.\mathrm{stabilizerMask}(j)).
\tag{1}
\]
Then replacing those four child fields by the corresponding fields of \(S(j)\) leaves the original edge predicate exactly equal as a Boolean value.

To prove this, inspect the [original edge predicate](../../../lean/P_6_2/output_graph_branch_cover_verification/NatRows.lean) and its [parent-payload form](../../../lean/P_6_2/output_graph_branch_cover_verification/PayloadRows.lean). The child is used only for its depth, packed prefix, span index, and stabilizer mask. All ten conjuncts are retained: candidate and child-index bounds, earlier-child order, child depth and prefix, transition-index bound, the three transition fields, and the stabilizer recurrence. Substitution using (1) proves equality of each conjunct, hence equality of their conjunction. This applies to every natural index and candidate, without a validity or reachability hypothesis.

One implementation reuses the original payload predicate with a temporary lookup whose node getter returns the summary depth and prefix, with empty node arrays, and whose span and stabilizer getters return the other two summary fields. Its remaining lookup fields are unchanged. The parent payload still supplies its complete original node, selected tests, children, transition references, and descriptor reference. Thus the parent checks and query array are unchanged; the preceding edge equality gives exact equality of every payload row predicate and every `zipIdx` block predicate. A true summary-evaluated block therefore gives the original true block. The existing original `ParentBinding` and block-size theorems then yield the original `rowCheck` statements and their existing semantic consequences.

The required equality (1) can be certified without repeatedly evaluating individual child indices. Let \(A_b\) be an original literal array of cached rows and let \(T_b\) be its literal summary array. Check
\[
T_b=A_b.\mathrm{map}(\sigma)
\tag{2}
\]
for each actual block. Use the same balanced block dispatch and the same empty-array fallback for both families. These block equalities, together with the inspected dispatch intervals, give (2) for every natural block index. Projection preserves array size, and
\[
(A.\mathrm{map}(\sigma)).\mathrm{getD}(i,\sigma(r_0))
 =\sigma(A.\mathrm{getD}(i,r_0))
\]
for every natural \(i\), by the in-range array-map identity and the out-of-range default case. Here the actual default cached row \(r_0\) has zero summary, equal to the default summary constructor. Applying this identity at block \(j/64\) and offset \(j\bmod64\) proves (1), including partial final blocks and all indices beyond the case length. Every original record and edge remains in the checked scope.

This result establishes an equality of evaluation methods. It introduces no additional rank constraint or finite exclusion premise.
