# Individual actual representative intervals

An accepted `GroupGGG.lean` module proves `SavedGraphsExcludedOn lo hi`, where
`lo = 64*GGG` and `hi = min(64*(GGG+1), 2431)`. This quantifies over every
actual representative index in that interval and every linear coefficient
map, keeping each coefficient label fixed.

The balanced natural-number dispatcher proves the exact leaf index by
`omega`, applies `representative_graph_transport`, and uses that case's
original saved-weight graph exclusion. The transport uses the previously
proved actual representative getter equality; it adds no row-acceptance
premise. The [analytic argument](../../../proofs/P_6_2/saved_graph_case_dispatch/proof.md)
and [base semantics](semantics.md) describe this implication.

For example, [Group005.lean](Group005.lean) covers exactly indices 320–383.
Its [accepted compiler audit](../../../results/P_6_2/saved_graph_case_dispatch/scoped_verification_group005.json)
records the exact original interval audit, public source digest, accepted
object digest and all actual loaded project input pairs. Its original
[row audit](../../../results/P_6_2/output_graph_branch_cover_verification/grouped_rows_kernel_group005.json)
covers all 82,543 rows at those indices. Each new getter check uses regular
immutable imports committed before compilation and checked afterward, and
allows only standard Lean logical axioms.

An individual interval audit does not claim a new complete recursive closure
or the remaining intervals. The [complete interval helper](generic_interval_semantics.md)
requires all 38 interval proofs before yielding the constructor's complete
`FinalCodeCover.SavedGraphsExcluded` field.
