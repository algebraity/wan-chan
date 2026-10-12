# Actual-getter graph exclusion for 448 indices

The [448-case scoped audit](../../../results/P_6_2/saved_graph_case_dispatch/scoped_verification_000448.json)
adds [Group004.lean](Group004.lean) and [Group012.lean](Group012.lean) to the
five previously accepted groups. The new intervals are 256–319 and 768–831.
Together the seven groups cover precisely 0–319, 640–703 and 768–831.

Both new modules use the same exact representative getter equality and
integer leaf dispatcher described in [semantics.md](semantics.md). Their
leaves apply the corresponding original `GroupedCase####.no_ordered_weight_graph`
theorem; every coefficient label stays fixed. The original row proofs are
authenticated by the [448-case scope](../../../results/P_6_2/output_graph_branch_cover_verification/grouped_rows_kernel_000448.json)
and its [complete 3,199-module dependency audit](../../../results/P_6_2/output_graph_branch_cover_verification/grouped_rows_formal_000448.json).

The new getter modules have successful kernel records and regular immutable
import commitments prepared before compilation and checked afterward.
The [complete 3,347-module selected dependency audit](../../../results/P_6_2/saved_graph_case_dispatch/formal_verification_000448.json)
authenticates all project sources and exact accepted object versions for this
checkpoint. Selected closure versions and the versions loaded by individual
compilations are recorded separately where they differ.

The earlier 320-case audits and independent bindings remain unchanged.
This checkpoint covers 448 of the 2,431 actual representative indices. It
does not assert acceptance of the remaining 1,983 indices or supply an
unconditional exact rank conclusion.
