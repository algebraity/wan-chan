# Actual-getter graph exclusions for 512 indices

[Group009.lean](Group009.lean) extends the
[448-index checkpoint](checkpoint_000448_semantics.md) to indices 576–639.
The [512-index compiler audit](../../../results/P_6_2/saved_graph_case_dispatch/scoped_verification_000512.json)
covers precisely 0–319, 576–703 and 768–831. Every coefficient label remains fixed.

Each new leaf applies `representative_graph_transport` at its exact index
and then the original `GroupedCase####.no_ordered_weight_graph` theorem.
The original [64-case row audit](../../../results/P_6_2/output_graph_branch_cover_verification/grouped_rows_kernel_group009.json)
checks all 51,648 rows in the added interval. The expanded original-predicate
checkpoint has a [complete 3,414-module dependency audit](../../../results/P_6_2/output_graph_branch_cover_verification/grouped_rows_formal_000512.json).

The new getter module passed the ordinary Lean kernel using only standard
logical axioms. All 1,349 actual imported project source/object pairs were
committed before compilation in a regular immutable dependency pool and
checked afterward. The public source is byte-identical to its checked source.
The earlier audits and imported object versions are preserved.

The [complete 3,562-module selected dependency audit](../../../results/P_6_2/saved_graph_case_dispatch/formal_verification_000512.json)
authenticates the exact accepted project source/object versions for this
checkpoint. Where individual compilations loaded a different accepted object
version of identical source, the loaded and selected commitments remain distinct.

This checkpoint supplies 512 of the 2,431 required representative exclusions.
The remaining case census and complete raw acceptance are still required for
the unconditional rank theorem.
