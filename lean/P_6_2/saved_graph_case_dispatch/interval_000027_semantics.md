# Actual representative indices 1728–1791

[Group027.lean](Group027.lean) proves
`no_saved_graphs_group027 : SavedGraphsExcludedOn 1728 1792` without mathematical
arguments. Thus, for every natural index `j` with `1728 ≤ j < 1792`, no linear
coefficient map satisfies the necessary output-weight graph conditions for
that actual saved representative. The coefficient labels remain fixed.

Each leaf of the balanced natural-number dispatch proves its exact index by
`omega`, applies the [actual-getter transport](Base.lean), and invokes
`SplitCase1728.no_ordered_weight_graph` through
`SplitCase1791.no_ordered_weight_graph` at the corresponding leaf. Transport
uses the accepted literal representative getter equality and the original
labelled weight equality; it does not assume new row or graph acceptance.
The [common analytic proof](../../../proofs/P_6_2/saved_graph_case_dispatch/proof.md)
and [base correspondence](semantics.md) describe those implications.

The [original interval audit](../../../results/P_6_2/output_graph_branch_cover_verification/split_group027_kernel_verification.json)
accepts all 262,272 original rows for these 64 cases. The predicates include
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
| [Part 0](../output_graph_branch_cover_verification/LargeGroup027Part000.lean) | 1728–1735 | 18,616 |
| [Part 1](../output_graph_branch_cover_verification/LargeGroup027Part001.lean) | 1736–1743 | 21,176 |
| [Part 2](../output_graph_branch_cover_verification/LargeGroup027Part002.lean) | 1744–1751 | 6,488 |
| [Part 3](../output_graph_branch_cover_verification/LargeGroup027Part003.lean) | 1752–1759 | 45,464 |
| [Part 4](../output_graph_branch_cover_verification/LargeGroup027Part004.lean) | 1760–1767 | 67,736 |
| [Part 5](../output_graph_branch_cover_verification/LargeGroup027Part005.lean) | 1768–1775 | 22,904 |
| [Part 6](../output_graph_branch_cover_verification/LargeGroup027Part006.lean) | 1776–1783 | 25,800 |
| [Part 7](../output_graph_branch_cover_verification/LargeGroup027Part007.lean) | 1784–1791 | 54,088 |

The [actual-getter compiler record](../../../results/P_6_2/saved_graph_case_dispatch/scoped_verification_split_group027.json)
authenticates the published source bytes, its accepted object, and all 1,427
actual loaded project source/object pairs. These inputs were fixed as regular
immutable files before compilation and checked again afterward. The printed
theorem axioms use only `propext`, `Classical.choice`, and `Quot.sound`.

This record covers exactly these 64 actual indices. It does not claim a new
complete recursive dependency audit or acceptance of the other intervals.
The [complete interval composition](generic_interval_semantics.md) still
requires all 38 interval proofs to construct `FinalCodeCover.SavedGraphsExcluded`.
