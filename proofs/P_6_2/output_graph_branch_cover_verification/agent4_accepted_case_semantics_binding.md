# Independent unconditional common-case semantics binding

[bind_accepted_case_semantics.py](bind_accepted_case_semantics.py) reproduces
the [binding record](agent4_accepted_case_semantics_binding.json) for the
[984-module closure](../../../results/P_6_2/output_graph_branch_cover_verification/accepted_case_semantics_formal_verification.json).
Every project-local import and recursive historical source/object commitment
is authenticated. The audit combines existing accepted compilations; this
binding performs no new compilation.

The [unconditional endpoint](../../../lean/P_6_2/output_graph_branch_cover_verification/AcceptedCaseSemantics.lean)
supplies actual `BranchSemantics` for `makeCaseLookup`, for arbitrary case
counts, row functions and weight functions. It substitutes the now accepted
all-natural descriptor-cover theorem into the earlier conditional case
semantics. The accepted fiber identities, projected-span transitions and
fixed-map lookup equalities discharge the other shared-table premises.
No finite shared-table premise remains at this endpoint.

Actual case row and root acceptance, true representative-weight semantics,
complete syndrome coverage and the final ordinary-rank assembly remain
separate. This complete common semantic component supplies no rank conclusion.
