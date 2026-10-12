# Actual representative indices 1792–1855

[Group028.lean](Group028.lean) proves
`no_saved_graphs_group028 : SavedGraphsExcludedOn 1792 1856` without mathematical
arguments. Thus, for every natural index `j` with `1792 ≤ j < 1856`, no linear
coefficient map satisfies the necessary output-weight graph conditions for
that actual saved representative. The coefficient labels remain fixed.

Each leaf of the balanced natural-number dispatch proves its exact index by
`omega`, applies the [actual-getter transport](Base.lean), and invokes
`SplitCase1792.no_ordered_weight_graph` through
`SplitCase1855.no_ordered_weight_graph` at the corresponding leaf. Transport
uses the accepted literal representative getter equality and the original
labelled weight equality; it does not assume new row or graph acceptance.
The [common analytic proof](../../../proofs/P_6_2/saved_graph_case_dispatch/proof.md)
and [base correspondence](semantics.md) describe those implications.

The [original interval audit](../../../results/P_6_2/output_graph_branch_cover_verification/split_group028_kernel_verification.json)
accepts all 180,256 original rows for these 64 cases. The predicates include
exact active and partial block sizes, original parent bindings, the bounded
depth-zero and zero-span roots, and the full root stabilizer. The graph
exclusions quantify over arbitrary linear coefficient maps with every saved
weight label unchanged.

The interval is the exact union of eight disjoint original-case pieces.
Each accepted piece preserves the complete root, parent, row and labelled
weight predicates. The [split-interval argument](../../../proofs/P_6_2/saved_graph_case_dispatch/split_intervals.md)
explains the union without adding a graph hypothesis.

| Accepted piece | Actual indices | Original rows |
| --- | --- | --- |
| [Part 0](../output_graph_branch_cover_verification/LargeGroup028Part000.lean) | 1792–1799 | 49,592 |
| [Part 1](../output_graph_branch_cover_verification/LargeGroup028Part001.lean) | 1800–1807 | 7,928 |
| [Part 2](../output_graph_branch_cover_verification/LargeGroup028Part002.lean) | 1808–1815 | 17,720 |
| [Part 3](../output_graph_branch_cover_verification/LargeGroup028Part003.lean) | 1816–1823 | 53,048 |
| [Part 4](../output_graph_branch_cover_verification/LargeGroup028Part004.lean) | 1824–1831 | 5,912 |
| [Part 5](../output_graph_branch_cover_verification/LargeGroup028Part005.lean) | 1832–1839 | 23,480 |
| [Part 6](../output_graph_branch_cover_verification/LargeGroup028Part006.lean) | 1840–1847 | 12,152 |
| [Part 7](../output_graph_branch_cover_verification/LargeGroup028Part007.lean) | 1848–1855 | 10,424 |

The [actual-getter compiler record](../../../results/P_6_2/saved_graph_case_dispatch/scoped_verification_split_group028.json)
authenticates the published source bytes, its accepted object, and all 1,386
actual loaded project source/object pairs. These inputs were fixed as regular
immutable files before compilation and checked again afterward. The printed
theorem axioms use only `propext`, `Classical.choice`, and `Quot.sound`.

This record covers exactly these 64 actual indices. It does not claim a new
complete recursive dependency audit or acceptance of the other intervals.
The [complete interval composition](generic_interval_semantics.md) still
requires all 38 interval proofs to construct `FinalCodeCover.SavedGraphsExcluded`.
