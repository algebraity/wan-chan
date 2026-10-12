# Actual representative indices 1600–1663

[Group025.lean](Group025.lean) proves
`no_saved_graphs_group025 : SavedGraphsExcludedOn 1600 1664` without mathematical
arguments. Thus, for every natural index `j` with `1600 ≤ j < 1664`, no linear
coefficient map satisfies the necessary output-weight graph conditions for
that actual saved representative. The coefficient labels remain fixed.

Each leaf of the balanced natural-number dispatch proves its exact index by
`omega`, applies the [actual-getter transport](Base.lean), and invokes
`SplitCase1600.no_ordered_weight_graph` through
`SplitCase1663.no_ordered_weight_graph` at the corresponding leaf. Transport
uses the accepted literal representative getter equality and the original
labelled weight equality; it does not assume new row or graph acceptance.
The [common analytic proof](../../../proofs/P_6_2/saved_graph_case_dispatch/proof.md)
and [base correspondence](semantics.md) describe those implications.

The [original interval audit](../../../results/P_6_2/output_graph_branch_cover_verification/split_group025_kernel_verification.json)
accepts all 666,830 original rows for these 64 cases. The predicates include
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
| [Part 0](../output_graph_branch_cover_verification/LargeGroup025Part000.lean) | 1600–1607 | 13,532 |
| [Part 1](../output_graph_branch_cover_verification/LargeGroup025Part001.lean) | 1608–1615 | 22,876 |
| [Part 2](../output_graph_branch_cover_verification/LargeGroup025Part002.lean) | 1616–1623 | 96,956 |
| [Part 3](../output_graph_branch_cover_verification/LargeGroup025Part003.lean) | 1624–1631 | 152,184 |
| [Part 4](../output_graph_branch_cover_verification/LargeGroup025Part004.lean) | 1632–1639 | 173,372 |
| [Part 5](../output_graph_branch_cover_verification/LargeGroup025Part005.lean) | 1640–1647 | 15,404 |
| [Part 6](../output_graph_branch_cover_verification/LargeGroup025Part006.lean) | 1648–1655 | 105,350 |
| [Part 7](../output_graph_branch_cover_verification/LargeGroup025Part007.lean) | 1656–1663 | 87,156 |

The [actual-getter compiler record](../../../results/P_6_2/saved_graph_case_dispatch/scoped_verification_split_group025.json)
authenticates the published source bytes, its accepted object, and all 1,643
actual loaded project source/object pairs. These inputs were fixed as regular
immutable files before compilation and checked again afterward. The printed
theorem axioms use only `propext`, `Classical.choice`, and `Quot.sound`.

This record covers exactly these 64 actual indices. It does not claim a new
complete recursive dependency audit or acceptance of the other intervals.
The [complete interval composition](generic_interval_semantics.md) still
requires all 38 interval proofs to construct `FinalCodeCover.SavedGraphsExcluded`.
