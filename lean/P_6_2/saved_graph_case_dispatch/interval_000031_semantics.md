# Actual representative indices 1984–2047

[Group031.lean](Group031.lean) proves
`no_saved_graphs_group031 : SavedGraphsExcludedOn 1984 2048` without mathematical
arguments. Thus, for every natural index `j` with `1984 ≤ j < 2048`, no linear
coefficient map satisfies the necessary output-weight graph conditions for
that actual saved representative. The coefficient labels remain fixed.

Each leaf of the balanced natural-number dispatch proves its exact index by
`omega`, applies the [actual-getter transport](Base.lean), and invokes
`SplitCase1984.no_ordered_weight_graph` through
`SplitCase2047.no_ordered_weight_graph` at the corresponding leaf. Transport
uses the accepted literal representative getter equality and the original
labelled weight equality; it does not assume new row or graph acceptance.
The [common analytic proof](../../../proofs/P_6_2/saved_graph_case_dispatch/proof.md)
and [base correspondence](semantics.md) describe those implications.

The [original interval audit](../../../results/P_6_2/output_graph_branch_cover_verification/split_group031_kernel_verification.json)
accepts all 73,016 original rows for these 64 cases. The predicates include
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
| [Part 0](../output_graph_branch_cover_verification/LargeGroup031Part000.lean) | 1984–1991 | 5,140 |
| [Part 1](../output_graph_branch_cover_verification/LargeGroup031Part001.lean) | 1992–1999 | 6,244 |
| [Part 2](../output_graph_branch_cover_verification/LargeGroup031Part002.lean) | 2000–2007 | 14,032 |
| [Part 3](../output_graph_branch_cover_verification/LargeGroup031Part003.lean) | 2008–2015 | 10,804 |
| [Part 4](../output_graph_branch_cover_verification/LargeGroup031Part004.lean) | 2016–2023 | 7,360 |
| [Part 5](../output_graph_branch_cover_verification/LargeGroup031Part005.lean) | 2024–2031 | 6,988 |
| [Part 6](../output_graph_branch_cover_verification/LargeGroup031Part006.lean) | 2032–2039 | 14,608 |
| [Part 7](../output_graph_branch_cover_verification/LargeGroup031Part007.lean) | 2040–2047 | 7,840 |

The [actual-getter compiler record](../../../results/P_6_2/saved_graph_case_dispatch/scoped_verification_split_group031.json)
authenticates the published source bytes, its accepted object, and all 1,354
actual loaded project source/object pairs. These inputs were fixed as regular
immutable files before compilation and checked again afterward. The printed
theorem axioms use only `propext`, `Classical.choice`, and `Quot.sound`.

This record covers exactly these 64 actual indices. It does not claim a new
complete recursive dependency audit or acceptance of the other intervals.
The [complete interval composition](generic_interval_semantics.md) still
requires all 38 interval proofs to construct `FinalCodeCover.SavedGraphsExcluded`.
