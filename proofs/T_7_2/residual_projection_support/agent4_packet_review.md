# Independent binding of the T₇(2) residual projection packet

The [immutable binding](agent4_packet_binding.json) authenticates the exact
[455-clause certificate](packet_literal_certificate.json), its integer literal
correspondence, and the complete accepted ordinary-formula equivalence. The
[clean production compiler audit](../../../results/T_7_2/rank17/residual_projection_formal_verification.json)
has sixteen fresh successful kernel commands and twenty exact object reuses
from the previously accepted clean normalization audit. Independent physical
checks verified all thirty-six source/object versions, all thirty-six retained
original before-command manifests, and 221 actual imported source/object tuples.
The 144 axiom reports contain only `propext`, `Classical.choice` and `Quot.sound`.

The tensor is ordinary multiplication in F₂[x]/(x⁷), with coefficients
`[i+j=k]` on all seven monomial coordinates. The input factor families are
independently quantified; output factors are arbitrary and zero or repeated
terms are allowed. The accepted bilateral normalization fixes the first two
complete triples to `(64,1,64)` and `(1,64,64)`. Restricting both inputs to their
low six coordinates makes those two summands vanish and leaves the same fifteen
tail triples as an exact formula for the actual six-by-six-by-seven residual.
Its output coordinate six remains present at this stage.

[Projection.lean](../../../lean/T_7_2/residual_projection_support/Projection.lean)
then explicitly deletes output coordinate six. The remaining coefficients are
exactly those of T₆(2). It removes only terms whose projected output is zero,
enumerates the retained subtype, and applies the closed analytic theorem
`TanukiT62.KerA2Exclusions.ordinary_length_at_least_thirteen`. Thus at least
thirteen of the fifteen projected output vectors are nonzero. The theorem uses
no external `NoThirteen` premise or conditional rank-fourteen result. Masks zero
and 64 have zero projection; they may still occur at up to two tail positions.

For every set of three distinct tail positions, the disjunction of their
eighteen actual output bits zero through five therefore holds. Conversely, all
such clauses hold exactly when at least thirteen projected outputs are nonzero.
The generic `SubsetCardinality.clauses_iff_true_card` theorem supplies this exact
cardinality correspondence, and the finite kernel theorems `flag_exact` and
`positive_low_iff_bit` supply the six-bit interpretation for all 128 masks.

[Packet.lean](../../../lean/T_7_2/residual_projection_support/Packet.lean)
constructs one final seventeen-term formula satisfying the shape clauses, all
fourteen actual comparators, the original coefficient AND/XOR circuit, and
`TripletClauses` together. Its auxiliary assignments are rebuilt for that same
formula. `ordinary_bound_iff_projection_packet` includes every natural formula
length at most seventeen by zero padding. The reverse implication reads the
original circuit directly; it has no additional normalization, rank, coefficient
or finite-certificate premise. This joint endpoint is the needed existential
extension of the already accepted baseline and normalization packet.

The [independent literal checker](verify_projection_literals.py) uses nested
index loops, without importing the packet generator. Tail position `s` is
original term `s+2`, and its output bit `i` is primary variable
`239 + 7*(s+2) + i`. It also reads the actual unrestricted emitter's complete
primary allocation in memory. The triples occur in lexicographic order and
their positions and bits in increasing order. Every row is positive, has
eighteen distinct literals, and uses only the ninety actual low output bits of
terms two through sixteen. Each such bit occurs in 91 rows. No degree-six,
input-factor, baseline auxiliary or comparator auxiliary literal occurs.

All 455 exact rows, 8,190 literals and unchanged variable bound 12,292 passed.
The checker exhaustively checked 1,920 actual seven-bit output-block cases,
3,640 actual three-block clause cases, and all 32,768 assignments of the fifteen
projected support flags. Exactly 121 flag patterns satisfy the clauses, matching
the patterns with at most two zero projections. There are no fresh variables.
The original candidate's nine mathematical fields exactly match the public
certificate and its canonical compact sorted SHA-256 commitment in the binding.

The [physical component checker](verify_component_bindings.py) distinguishes
historical accepted object versions from the production versions. In the older
[projection packet audit](../../../lean/T_7_2/residual_projection_support/packet_verification.json),
twelve T₆ producer records have no before-command manifest or import-tuple field.
Their successful commands and original accepted object bytes remain physically
authenticated, while that historical provenance limitation is explicitly
retained. The other twenty-four original before-command receipts match their
actual retained bodies and import tuples. No later compilation receipt is
retroattributed to those twelve old commands. Both object versions for all
thirty-six sources are independently rehashed: twenty-four pairs are equal and
twelve pairs differ. The complete clean production scope supplies the actual
before-command provenance for every accepted producer used in this append.

The separate accepted
[residual minor audit](../../../lean/T_7_2/normalized_residual_support/verification.json)
was also physically checked: twenty-four sources, four fresh commands, twenty
exact reuses, twenty-four retained original manifests, and 136 original import
tuples. It corroborates the genuine residual's seven output coordinates; its
additional contraction-minor inequalities are not premises of this projection
packet.

From the repository root, reproduce the read-only checks:

```sh
python3 -B proofs/T_7_2/residual_projection_support/verify_projection_literals.py proofs/T_7_2/residual_projection_support/packet_literal_certificate.json
python3 -B proofs/T_7_2/residual_projection_support/verify_component_bindings.py
```

The exact injected mathematical fields must match the public certificate and
its canonical digest. This binding establishes an ordinary rank-at-most-seventeen
search restriction. It records no search append, infeasibility result or exact
rank conclusion.
