# Actual representative indices 2240–2303

[Group035.lean](Group035.lean) proves
`no_saved_graphs_group035 : SavedGraphsExcludedOn 2240 2304` without mathematical
arguments. Thus, for every natural index `j` with `2240 ≤ j < 2304`, no linear
coefficient map satisfies the necessary output-weight graph conditions for
that actual saved representative. The coefficient labels remain fixed.

Each leaf of the balanced natural-number dispatch proves its exact index by
`omega`, applies the [actual-getter transport](Base.lean), and invokes
`SplitCase2240.no_ordered_weight_graph` through
`SplitCase2303.no_ordered_weight_graph` at the corresponding leaf. Transport
uses the accepted literal representative getter equality and the original
labelled weight equality; it does not assume new row or graph acceptance.
The [common analytic proof](../../../proofs/P_6_2/saved_graph_case_dispatch/proof.md)
and [base correspondence](semantics.md) describe those implications.

The [original interval audit](../../../results/P_6_2/output_graph_branch_cover_verification/split_group035_kernel_verification.json)
accepts all 140,408 original rows for these 64 cases. The predicates include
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
| [Part 0](../output_graph_branch_cover_verification/LargeGroup035Part000.lean) | 2240–2247 | 5,656 |
| [Part 1](../output_graph_branch_cover_verification/LargeGroup035Part001.lean) | 2248–2255 | 5,944 |
| [Part 2](../output_graph_branch_cover_verification/LargeGroup035Part002.lean) | 2256–2263 | 7,096 |
| [Part 3](../output_graph_branch_cover_verification/LargeGroup035Part003.lean) | 2264–2271 | 37,144 |
| [Part 4](../output_graph_branch_cover_verification/LargeGroup035Part004.lean) | 2272–2279 | 1,384 |
| [Part 5](../output_graph_branch_cover_verification/LargeGroup035Part005.lean) | 2280–2287 | 8,224 |
| [Part 6](../output_graph_branch_cover_verification/LargeGroup035Part006.lean) | 2288–2295 | 56,056 |
| [Part 7](../output_graph_branch_cover_verification/LargeGroup035Part007.lean) | 2296–2303 | 18,904 |

The [actual-getter compiler record](../../../results/P_6_2/saved_graph_case_dispatch/scoped_verification_split_group035.json)
authenticates the published source bytes, its accepted object, and all 1,395
actual loaded project source/object pairs. These inputs were fixed as regular
immutable files before compilation and checked again afterward. The printed
theorem axioms use only `propext`, `Classical.choice`, and `Quot.sound`.

This record covers exactly these 64 actual indices. It does not claim a new
complete recursive dependency audit or acceptance of the other intervals.
The [complete interval composition](generic_interval_semantics.md) still
requires all 38 interval proofs to construct `FinalCodeCover.SavedGraphsExcluded`.
