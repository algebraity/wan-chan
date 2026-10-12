# Bounded target-getter substitution

[TargetSubstitution.lean](TargetSubstitution.lean) formalizes the bounded
substitution step in the
[normalized target-getter verification proof](../../../proofs/P_6_2/output_graph_raw_syndrome_cover_verification/normalized_target_getter_verification.md).

The original transport predicate checks `targetIndex < targetCount` before
accepting a transport. Consequently, two target getters that agree at every
index below this count give the same transport predicate on every record,
including records whose target index is out of range. The theorem lifts
this equality through the record predicate and the whole adjacent-list
block predicate. It requires no agreement outside the checked range.

`adjacent_block_target_sound` composes this substitution with the accepted
swap and adjacent-list evaluation theorem. Its conclusion is the exact
original `blockCheck` over `getNormalizedTarget`; its premise may use any
getter with the stated bounded equality. The frame, actual coordinate-map
program, record domain, failure witnesses, strict ordering, and array
bounds remain those of the original predicate.

The helper passed an ordinary Lean kernel compilation using only the
standard logical axioms. It does not establish any concrete alternative
getter equality, finite block acceptance, exhaustive raw stream, or rank
claim; those are separate checked inputs.
