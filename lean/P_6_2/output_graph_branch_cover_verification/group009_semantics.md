# Original graph predicates for cases 576–639

[GroupedCaseRows009.lean](GroupedCaseRows009.lean) checks all 51,648 original
rows in these 64 cases, including the exact partial-block sizes, parent getter
bindings and root states. It proves each `GroupedCase####.no_ordered_weight_graph`
for the original saved ordered-weight array, with every coefficient label fixed.
The [analytic argument](../../../proofs/P_6_2/output_graph_branch_cover_verification/proof.md)
and [grouped predicate semantics](grouped_row_semantics.md) describe the same
row predicates and induction.

The [scoped compiler audit](../../../results/P_6_2/output_graph_branch_cover_verification/grouped_rows_kernel_group009.json)
authenticates 214 accepted compilation records and all 1,201 exact original
loaded project input commitments. Every promoted source is byte-identical
to its checked source. The conclusions use only standard Lean logical axioms.
This scoped record does not claim a new complete recursive dependency audit.

These are exclusions for the saved literal arrays at indices 576–639.
The actual representative-getter transport and the remaining case census
are separate statements. This record alone supplies no unconditional rank
conclusion.
