# Saved-weight graph exclusions for the actual representative getter

[Base.lean](Base.lean) defines `SavedGraphsExcludedOn lo hi` as exclusion of
every necessary linear map from the eight-dimensional coefficient space into
the eleven-dimensional output space, for each natural index `lo ≤ j < hi`,
using the saved ordered weights of `CertificateData.getRepresentative j`.
The existential quantifier ranges over all linear maps, and every coefficient
label remains fixed.

`representative_graph_transport` substitutes the complete record equality
from `CertificateData.representative_access_eq`. Its first projection identifies
the actual representative getter with the literal record at `(j / 16, j % 16)`.
Substitution under the weight projection and existential quantifier transfers
the literal record's graph exclusion to the actual getter. This requires
`j < 2431`; it imposes no restriction on the candidate linear map.

Each `Group###.lean` splits its interval of natural indices by balanced integer
comparisons. At every leaf the bounds imply `j = k`. After substituting this
equality, the corresponding `GroupedCase####.no_ordered_weight_graph` theorem
and the getter transport give the required exclusion. Thus every index of the
stated interval is covered by its original finite branch proof.

The [320-case scoped compilation record](../../../results/P_6_2/saved_graph_case_dispatch/scoped_verification_000320.json)
accepts `Base` and groups 0, 1, 2, 3 and 10. Their intervals cover precisely
indices 0–255 and 640–703. The accepted public sources are byte-identical to
the compiled copies. Each compilation uses regular immutable project import
objects with source/object commitments prepared before compilation and checked
again afterward. The displayed theorem axioms are among `propext`,
`Classical.choice` and `Quot.sound`.

The [complete 2,791-module dependency audit](../../../results/P_6_2/saved_graph_case_dispatch/formal_verification_000320.json)
authenticates the entire recursive project closure of these six sources.
Every source/object pair has a matching accepted compiler record. No fresh
compilation was required for this audit; all mathematical declarations had
already passed in their recorded immutable compilation roots.

The underlying [grouped row semantics](../output_graph_branch_cover_verification/grouped_row_semantics.md)
explain the original row predicates, root conditions and per-case weight
bindings. The [exact loaded-version supplement](../output_graph_branch_cover_verification/grouped_loaded_versions.md)
distinguishes historical imported object versions from the independently
accepted current-object closure.

The [analytic dispatch proof](../../../proofs/P_6_2/saved_graph_case_dispatch/proof.md)
explains how all 38 intervals would supply the universal `SavedGraphsExcluded`
premise. This checkpoint covers only 320 of 2,431 representative indices.
The final certificate separately converts saved weights to actual natural
weights and uses complete raw coverage. These bounded theorems do not yet
establish an unconditional ordinary rank lower bound or exact rank.
