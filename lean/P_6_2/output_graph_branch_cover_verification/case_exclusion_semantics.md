# From accepted branch rows to exclusion of actual code graphs

[CaseExclusion.lean](CaseExclusion.lean) applies the checked tree induction in
[TypedRows.lean](TypedRows.lean) to the actual bundled case lookup. Its explicit
premises are acceptance of every original row, a bounded root of depth zero,
the zero span index, and the full six-map stabilizer. The actual mask at span
index zero is the singleton zero space. All descriptor, span-transition and
fixed-map meanings are supplied without additional hypotheses by
[AcceptedCaseSemantics.lean](AcceptedCaseSemantics.lean), whose
[complete import audit](../../../results/P_6_2/output_graph_branch_cover_verification/accepted_case_semantics_formal_verification.json)
records the accepted finite foundations.

The conclusion excludes every **linear** map from the eight-dimensional
coefficient space into the eleven-dimensional output space satisfying the
necessary quotient-injectivity and weight conditions. It retains the supplied
coefficient labels and weight function. The six actual output symmetries act
on the whole proposed basis, as required by the tree induction; they do not
identify independently chosen rows.

[Case0000Exclusion.lean](Case0000Exclusion.lean) supplies these premises from
the accepted original rows and checked root of case zero. Its conclusion has
no remaining branch-certificate hypotheses. This is a theorem for that one
case, rather than for the complete 2,431-case census. The
[scoped kernel record](../../../results/P_6_2/output_graph_branch_cover_verification/case_exclusion_scoped_verification.json)
also records the generic exclusion and the weight-table helper below. The
[full source/object import audit](../../../results/P_6_2/output_graph_branch_cover_verification/case_exclusion_formal_verification.json)
authenticates their entire mathematical dependency closure, including the
accepted original case-zero rows. Reused compilations are tied to immutable
public records and the current source and object hashes; the representative
data type receives a fresh isolated compilation in this audit.

[CaseWeightBindings.lean](CaseWeightBindings.lean) formalizes the prior
[array-binding argument](../../../proofs/P_6_2/output_graph_branch_cover_verification/case_array_weight_binding.md).
It transfers an exact equality between the saved case array and a specified
representative's ordered-weight array to every coefficient index below 256.
The bounded getter defaults agree by reflexivity; no relabeling or permutation
of these indices is introduced. This helper has no axioms or finite-data
acceptance premises of its own beyond the stated array equality.

Saved arrays become actual natural codeword weights only after the accepted
representative check and
[RepresentativeComplete.lean](../prefix_refined_output_code_obstruction/RepresentativeComplete.lean)
are supplied. `no_true_representative_graph` then transports the case exclusion
to the injective ordered generator of the actual representative. Complete
representative, address, syndrome-cover and branch-case acceptance are still
needed to instantiate the
[final ordinary-formula contradiction](../final_code_cover_composition/Complete.lean).
