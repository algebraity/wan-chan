# Actual representative indices 1536–1599

[Group024.lean](Group024.lean) proves
`no_saved_graphs_group024 : SavedGraphsExcludedOn 1536 1600` without mathematical
arguments. Thus, for every natural index `j` with `1536 ≤ j < 1600`, no linear
coefficient map satisfies the necessary output-weight graph conditions for
that actual saved representative. The coefficient labels remain fixed.

Each leaf of the balanced natural-number dispatch proves its exact index by
`omega`, applies the [actual-getter transport](Base.lean), and invokes
`SplitCase1536.no_ordered_weight_graph` through
`SplitCase1599.no_ordered_weight_graph` at the corresponding leaf. Transport
uses the accepted literal representative getter equality and the original
labelled weight equality; it does not assume new row or graph acceptance.
The [common analytic proof](../../../proofs/P_6_2/saved_graph_case_dispatch/proof.md)
and [base correspondence](semantics.md) describe those implications.

The [original interval audit](../../../results/P_6_2/output_graph_branch_cover_verification/split_group024_kernel_verification.json)
accepts all 314,652 original rows for these 64 cases. The predicates include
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
| [Part 0](../output_graph_branch_cover_verification/LargeGroup024Part000.lean) | 1536–1543 | 15,468 |
| [Part 1](../output_graph_branch_cover_verification/LargeGroup024Part001.lean) | 1544–1551 | 20,200 |
| [Part 2](../output_graph_branch_cover_verification/LargeGroup024Part002.lean) | 1552–1559 | 36,632 |
| [Part 3](../output_graph_branch_cover_verification/LargeGroup024Part003.lean) | 1560–1567 | 20,632 |
| [Part 4](../output_graph_branch_cover_verification/LargeGroup024Part004.lean) | 1568–1575 | 86,884 |
| [Part 5](../output_graph_branch_cover_verification/LargeGroup024Part005.lean) | 1576–1583 | 127,216 |
| [Part 6](../output_graph_branch_cover_verification/LargeGroup024Part006.lean) | 1584–1591 | 2,344 |
| [Part 7](../output_graph_branch_cover_verification/LargeGroup024Part007.lean) | 1592–1599 | 5,276 |

The [actual-getter compiler record](../../../results/P_6_2/saved_graph_case_dispatch/scoped_verification_split_group024.json)
authenticates the published source bytes, its accepted object, and all 1,473
actual loaded project source/object pairs. These inputs were fixed as regular
immutable files before compilation and checked again afterward. The printed
theorem axioms use only `propext`, `Classical.choice`, and `Quot.sound`.

This record covers exactly these 64 actual indices. It does not claim a new
complete recursive dependency audit or acceptance of the other intervals.
The [complete interval composition](generic_interval_semantics.md) still
requires all 38 interval proofs to construct `FinalCodeCover.SavedGraphsExcluded`.
