# Actual representative indices 2048–2111

[Group032.lean](Group032.lean) proves
`no_saved_graphs_group032 : SavedGraphsExcludedOn 2048 2112` without mathematical
arguments. Thus, for every natural index `j` with `2048 ≤ j < 2112`, no linear
coefficient map satisfies the necessary output-weight graph conditions for
that actual saved representative. The coefficient labels remain fixed.

Each leaf of the balanced natural-number dispatch proves its exact index by
`omega`, applies the [actual-getter transport](Base.lean), and invokes
`SplitCase2048.no_ordered_weight_graph` through
`SplitCase2111.no_ordered_weight_graph` at the corresponding leaf. Transport
uses the accepted literal representative getter equality and the original
labelled weight equality; it does not assume new row or graph acceptance.
The [common analytic proof](../../../proofs/P_6_2/saved_graph_case_dispatch/proof.md)
and [base correspondence](semantics.md) describe those implications.

The [original interval audit](../../../results/P_6_2/output_graph_branch_cover_verification/split_group032_kernel_verification.json)
accepts all 143,162 original rows for these 64 cases. The predicates include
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
| [Part 0](../output_graph_branch_cover_verification/LargeGroup032Part000.lean) | 2048–2055 | 44,296 |
| [Part 1](../output_graph_branch_cover_verification/LargeGroup032Part001.lean) | 2056–2063 | 26,488 |
| [Part 2](../output_graph_branch_cover_verification/LargeGroup032Part002.lean) | 2064–2071 | 4,336 |
| [Part 3](../output_graph_branch_cover_verification/LargeGroup032Part003.lean) | 2072–2079 | 52,912 |
| [Part 4](../output_graph_branch_cover_verification/LargeGroup032Part004.lean) | 2080–2087 | 12,898 |
| [Part 5](../output_graph_branch_cover_verification/LargeGroup032Part005.lean) | 2088–2095 | 328 |
| [Part 6](../output_graph_branch_cover_verification/LargeGroup032Part006.lean) | 2096–2103 | 952 |
| [Part 7](../output_graph_branch_cover_verification/LargeGroup032Part007.lean) | 2104–2111 | 952 |

The [actual-getter compiler record](../../../results/P_6_2/saved_graph_case_dispatch/scoped_verification_split_group032.json)
authenticates the published source bytes, its accepted object, and all 1,390
actual loaded project source/object pairs. These inputs were fixed as regular
immutable files before compilation and checked again afterward. The printed
theorem axioms use only `propext`, `Classical.choice`, and `Quot.sound`.

This record covers exactly these 64 actual indices. It does not claim a new
complete recursive dependency audit or acceptance of the other intervals.
The [complete interval composition](generic_interval_semantics.md) still
requires all 38 interval proofs to construct `FinalCodeCover.SavedGraphsExcluded`.
