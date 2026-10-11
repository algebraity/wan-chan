# Independent input projective normalization

**Status: CHECKED field and Boolean model-extension theorem.** This result
approves only the168 clauses of
`projective_normalization_packet` at the source hashes recorded by its audit.
It adds no variables, excludes no zero row, places no whole-term ordering,
and fixes no selected index.

[Core.lean](Core.lean) works over the actual field `ZMod 3`. For each six-entry
input row it chooses the highest nonzero coefficient as its scaling factor,
or1 for the zero row. Every nonzero F3 element squares to1, so this factor is
its own inverse. `normalize_normalized` proves that every coordinate equal
to2 has a higher nonzero coordinate. Equivalently the highest nonzero
coordinate is1. Both input rows are scaled independently and the output
row is multiplied by the product of their scales. `contribution_preserved`
proves every triple coefficient is unchanged, including zero rows and
arbitrary eleven-coordinate outputs. `normalize_exists` gives the exact
normalized field formula at the same length.

[Packet.lean](Packet.lean) defines `Clause` as the evaluation of the emitted
negative literals: `word[i][2]` is false, or some higher `word[j][0]` is false.
The existential is precisely the finite disjunction in the actual clause,
including an empty disjunction at i=5. `zero_literal_exact`, derived from the
checked one-hot domain, identifies an indicator's being false with the
corresponding field value's being absent. Thus the negated higher zero
indicator means the coefficient is nonzero; it is not a Boolean projection
of the digit2. `row_cnf_exact` proves exact equivalence with Core's field
predicate. `packet_exact` quantifies this over both input families and all
fourteen rows, exactly fourteen times two times six clauses.

`normalized_model_extension` takes any unrestricted exact field formula,
applies independent normalization with compensated outputs, and invokes
the full baseline `field_formula_extension` to supply every shared pair,
triple and addition auxiliary afresh. `normalized_circuit_exists_iff` proves
that adding the168 clauses preserves baseline satisfiability. Existing
auxiliary values are not assumed to survive the input rescaling.

The executable audit compares all168 literal lists at their exact primary
indices and verifies no fresh variables are allocated. The highest clause
has only the literal `-word[5][2]`; the others contain exactly the negated
zero indicators of higher coordinates. Exhaustive native729-row checks are
supplementary; the formal clause equivalence and model extension are kernel
proofs. No sorting clause, nonzero-input clause, endpoint-basis clause, or
contraction bound is covered by this packet approval.

Matching analytic proof:
[proof.md](../../../proofs/P_6_3/projective_factor_normalization/proof.md).
