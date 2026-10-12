# Composition of all 38 representative intervals

[Complete.lean](Complete.lean) proves `saved_graphs_excluded_of_groups`.
Its explicit hypothesis accepts every interval
`[64*g, min(64*(g+1), 2431))` for `g < 38`. Its conclusion is exactly
`FinalCodeCover.SavedGraphsExcluded`, the graph-exclusion field required by
the [concrete certificate constructor](../final_code_cover_composition/ConcreteFiniteFields.lean).

For any natural `j < 2431`, take `g = j / 64`. Natural quotient bounds give
`g < 38`, `64*g ≤ j`, and `j < min(64*(g+1), 2431)`. Applying the corresponding
interval theorem therefore excludes the necessary linear graph at that
exact actual representative index. The last interval contains 63 indices;
the minimum prevents an extra index 2,431 from entering the statement.
Coefficient labels and saved weight functions remain unchanged.

The [accepted kernel audit](../../../results/P_6_2/saved_graph_case_dispatch/generic_interval_composition_verification.json)
authenticates this helper and all 2,727 exact loaded project import pairs,
with before-compilation commitments and subsequent source/object checks.
Every imported pair matches an existing successful compilation audit, and
the helper's reported axioms are standard Lean logical axioms.

The [analytic dispatch argument](../../../proofs/P_6_2/saved_graph_case_dispatch/proof.md)
describes the same complete interval union. This helper still requires all
38 interval proofs. It does not assert their completion, accept a partial
census as a full census, or establish an unconditional rank endpoint.
