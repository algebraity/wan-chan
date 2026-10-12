# Exact row checking from literal parent payloads

[PayloadRows.lean](PayloadRows.lean) formalizes the prior
[payload argument](../../../proofs/P_6_2/output_graph_branch_cover_verification/row_payload_verification.md).
Its `ParentBinding` records equality of all five parent getters with the
supplied literal row. `payload_edge_eq` and `payload_row_eq` then prove equality
with the original predicates in [NatRows.lean](NatRows.lean). Every child getter,
query, bound, ordered transition reference, packed-prefix extension and
stabilizer recurrence remains in that predicate.

`checked_block_payload` extracts acceptance from the actual array's zero-based
`zipIdx` conjunction. `get_row_block` requires both an offset below 64 and an
offset below the actual array size. `checked_block_sizes` turns the checked
size `min 64 (count-64*b)` of each dispatched block into the required in-range
offset bound. Consequently `all_rows_of_blocks` covers every original index
below the node count, including a partial final block. Its premises explicitly
include every block check, every in-range size bound and all five getter
bindings.

[CaseLookup.lean](CaseLookup.lean) builds each case's five parent getters from
the same bundled row getter and proves their bindings by reflexivity. Its
shared descriptor, transition and fixed-mask getters are the actual numerical
ones used by the certificates. [CaseSemantics.lean](CaseSemantics.lean)
formalizes the prior [common-table join](../../../proofs/P_6_2/output_graph_branch_cover_verification/concrete_common_lookup_join.md).
The formal and numerical descriptor predicates are definitionally equal.
Checked transitions and fixed masks supply their actual mathematical meanings;
complete descriptor acceptance is an explicit premise of
`make_case_branch_semantics`.

All descriptor inputs and their every-natural-index getter are now accepted in
[DescriptorGetterAssembly.lean](DescriptorGetterAssembly.lean), with
[descriptor semantics](descriptor_semantics.md) and an
[independent data/proof binding](../../../proofs/P_6_2/output_graph_branch_cover_verification/agent4_descriptor_getters_binding.md).
[AcceptedCaseSemantics.lean](AcceptedCaseSemantics.lean) supplies that endpoint
and proves `accepted_case_branch_semantics` without any descriptor hypothesis.
The [complete import audit](../../../results/P_6_2/output_graph_branch_cover_verification/accepted_case_semantics_formal_verification.json)
authenticates all its mathematical sources and accepted objects. The actual
shared-table meaning is therefore unconditional for arbitrary node counts,
bundled row getters and supplied weight functions.

The [scoped kernel record](../../../results/P_6_2/output_graph_branch_cover_verification/payload_row_scoped_verification.json)
records acceptance of these generic sources with only the standard Lean axioms.
The [complete mathematical import audit](../../../results/P_6_2/output_graph_branch_cover_verification/row_common_formal_verification.json)
authenticates their full source/object closure, the shared transition and fixed
mask certificates, and the bounded case proofs below. Reused compilations are
identified by immutable public audit records and source/object SHA256 hashes.
The [bounded case record](../../../results/P_6_2/output_graph_branch_cover_verification/row_cases_kernel_verification.json)
records byte-identical accepted data and proofs for its enumerated cases.
Each case includes literal block checks, exact sizes, balanced dispatch to every
accepted block, the original universal `rows_checked` predicate, and separate
root bounds, depth, prefix, span and stabilizer checks. The full expected census
is [row_case_manifest.json](row_case_manifest.json): 2,431 cases, 70,859 blocks,
4,435,396 rows and 4,432,965 edges.

These records do not yet accept the remaining cases or identify each saved
weight function with its actual representative codeword weight. Those finite
bindings, the complete syndrome cover and final
conditional tree induction must all be supplied before a rank conclusion.
