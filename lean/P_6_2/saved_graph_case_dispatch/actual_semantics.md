# Complete actual saved-graph exclusion

[Actual.lean](Actual.lean) proves
`TanukiP62.SavedGraphCaseDispatch.saved_graphs_excluded : FinalCodeCover.SavedGraphsExcluded`
without a certificate, row, graph or finite-acceptance argument. The proposition
quantifies over every actual representative index below 2,431 and every linear
coefficient map satisfying the original necessary graph condition. Every
coefficient label remains fixed.

The theorem instantiates the [accepted 38-interval implication](Complete.lean).
A balanced dispatch over natural group indices chooses the corresponding
`no_saved_graphs_group000` through `no_saved_graphs_group037` theorem. Each
interval has lower bound `64*g` and upper bound `min(64*(g+1), 2431)`. Thus
the first 37 intervals contain 64 indices each, and the final interval contains
exactly indices 2368–2430, with 63 indices. Their union is precisely the complete
original representative census.

Each interval uses the [actual representative transport](Base.lean) to
identify the literal representative with its actual total getter record.
Projecting the ordered weight array keeps every coefficient index unchanged.
The corresponding original case exclusion uses the accepted original rows,
exact partial sizes and parent bindings, and the bounded depth-zero, zero-span,
full-stabilizer root. Interval proofs assembled from disjoint case pieces use
the [same case conditions](../../../proofs/P_6_2/saved_graph_case_dispatch/split_intervals.md).
No independent coefficient reparameterization is assumed.

The [complete actual-getter kernel record](../../../results/P_6_2/saved_graph_case_dispatch/complete_actual_graphs_verification.json)
identifies all 38 accepted interval objects and their public sources. It records
the exact project source/object versions selected before the final compiler,
the immutable input manifest, and the post-compilation commitments. Distinct
historical accepted versions remain separately recorded in their original
consumer scopes; equal public source hashes do not equate object hashes.
The printed global theorem axioms are limited to `propext`, `Classical.choice`
and `Quot.sound`.

The [complete authenticated dependency audit](../../../results/P_6_2/saved_graph_case_dispatch/complete_actual_graphs_selected_closure_verification.json)
checks all 12,563 public source/object pairs in the exact recursive closure,
including the global theorem itself. Each pair is bound to its original
successful compiler record by the public audit digest and exact record
location. The audit rehashes the public sources, original compiler outputs
and regular retained objects, and checks the complete recursive project
import graph. All selected dependency objects equal the versions consumed
by the accepted global compiler.

This dependency audit performs zero new mathematical compilations: its
compiler records are explicitly authenticated reuse of original accepted
successes. The new global theorem compilation is recorded separately in
the complete actual-getter kernel record. Original commands retain their
historical input-manifest availability; no missing before-compilation
manifest is retroactively asserted. The [closure verifier](../../../code/P_6_2/authenticate_actual_graph_closure.py)
implements these exact checks.

This theorem supplies exactly the `SavedGraphsExcluded` input of the
[concrete certificate constructor](../final_code_cover_composition/ConcreteFiniteFields.lean).
Previously accepted representative checks identify every saved weight with
the natural weight of its actual ordered generator. Complete original raw
stream acceptance remains a separate input to that constructor; the complete
graph theorem alone does not assert the ordinary tensor rank.
