# Complete saved-weight graph exclusions for bounded case groups

[CaseExclusions000.lean](CaseExclusions000.lean) and
[CaseExclusions002.lean](CaseExclusions002.lean) prove the graph exclusions for
cases 0 through 63 and 128 through 191, respectively. Each applies
[CaseExclusion.lean](CaseExclusion.lean) to the case's universal original row
predicate and checked root. The finite block checks, exact sizes, complete
dispatch and five parent bindings are the ones explained in
[payload_row_semantics.md](payload_row_semantics.md).

Every `AcceptedCase####.no_embedding` quantifies over actual linear maps from
the eight-dimensional coefficient space into the eleven-bit output space.
No branch-data hypothesis remains in these concrete conclusions. Their
`no_ordered_weight_graph` theorems identify the supplied case weight function
with the ordered-weight array of the actual literal representative at address
`(caseIndex / 16, caseIndex % 16)`. Function extensionality and the bounded
getter equalities perform this transfer; coefficient labels are unchanged.

The [scoped record](../../../results/P_6_2/output_graph_branch_cover_verification/case_joins_kernel_000467_002.json)
contains 467 accepted exact array/getter bindings and these 128 exclusions.
Its data and proof sources are byte-identical to the checked sources, and
their current source and retained object hashes were authenticated during
publication. Compilation of a literal data module alone does not assert its
row predicate or actual codeword-weight meaning.

The [complete import audit](../../../results/P_6_2/output_graph_branch_cover_verification/case_joins_formal_000240_000128.json)
authenticates the dependency closure of both exclusion groups and the
[240-case original row checkpoint](../../../results/P_6_2/output_graph_branch_cover_verification/row_cases_kernel_000240.json).
It retains the prior accepted compilation records as immutable hash-bound
provenance and freshly checks the required small representative-data modules.
The independently reviewed
[case-exclusion correspondence](case_exclusion_semantics.md) explains the
underlying induction and its separate actual-weight obligation.

The remaining cases must still be accepted. The saved arrays must also be
identified with the natural weights of the checked ordered generators through
[RepresentativeComplete.lean](../prefix_refined_output_code_obstruction/RepresentativeComplete.lean).
Only those complete graph exclusions, together with the complete syndrome and
transport certificates, instantiate the
[ordinary lower-bound theorem](../final_code_cover_composition/Complete.lean).
