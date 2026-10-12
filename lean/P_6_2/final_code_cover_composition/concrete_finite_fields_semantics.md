# Concrete fixed fields of the full code-cover certificate

[ConcreteFiniteFields.lean](ConcreteFiniteFields.lean) formalizes the
[concrete finite-field composition proof](../../../proofs/P_6_2/final_code_cover_composition/concrete_finite_fields.md).
Its `certificate_of_raw_and_saved_graphs` fixes the actual fourteen-family
target tables, global offsets, forward and inverse transports, compact
addresses, full representative records and domain inverses.

The constructor uses the unconditional accepted getters for the complete
heavy-shape cover, all 398 original coordinate maps, all 71,524 direct
transports, and all 2,431 representatives and addresses. The direct field
uses the global vertex `familyOffsets[f] + i` for a family-local target
index. The representative address field binds the actual thirteen syndrome
columns to the same target table. The saved-weight exclusion is converted
to the true natural weight of the actual ordered linear generator through
the accepted representative weight theorem.

Only two proof inputs remain in this constructor: `RawStreamAccepted get`
for the exhaustive original raw domain and `SavedGraphsExcluded` for all
2,431 actual saved-weight graphs. The supplied raw getter has precisely the
original frame's expected length; its accepted-frame premise includes the
record checks, strict global ordering and exact cardinality coverage.
The graph premise quantifies linear maps and uses the exact checked
representative weight array.

There is no distinct-output, solver, native replay or additional finite
acceptance premise. An unconditional rank endpoint requires concrete values
for both remaining inputs and is certified separately.
