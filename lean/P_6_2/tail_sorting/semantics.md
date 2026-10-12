# Whole-triple sorting of the thirteen binary tail positions

**Status: CHECKED.** All five new public modules passed unchanged-source kernel
compilation in [verification.json](verification.json). The final
[Complete.lean](Complete.lean) proves ordinary genuine polynomial rank≤16 is
equivalent to one simultaneous model of the complete baseline, approved
three-evaluation packet and exact sorting packet. All printed axioms are
standard propext, Classical.choice and Quot.sound. The matching
[analytic proof](../../../proofs/P_6_2/tail_sorting/proof.md) gives the same
existential whole-triple permutation argument.

[Sorting.lean](Sorting.lean) sorts the13 complete triples in positions3..15 by
the unsigned first-row key, fixing all three selected prefix triples. The
merge-sort permutation preserves every396-coefficient sum and every common
tail predicate. The independent second covectors and eleven-coordinate
outputs move with their attached first covectors. Equality of keys remains
allowed; no strictness or distinctness result is asserted by this packet.

[Shape.lean](Shape.lean) applies that permutation after the checked field
normalization. Nonzero first/second inputs and all three zero tail evaluations
are preserved. Prefix factors and outputs remain unchanged. Its field key is
the base-two word sum from all six actual scalar digits, with coordinate five
most significant. The resulting field formula is exact and has the approved
three-evaluation shape and every tail pair in nondecreasing key order.

[Comparator.lean](Comparator.lean) gives the exact nine Boolean auxiliaries
and38 clauses for one adjacent pair. Five XOR differences use coordinates
5,4,3,2,1. Four AND states record equality of the higher prefixes. Six ordering
clauses enforce the next bit order precisely while the higher bits agree.
Its ordinary kernel decision checks all4,096 pairs of unrestricted six-bit
input words, including zero and equal words. Gate soundness then proves an
auxiliary extension exists exactly when the unsigned words are ordered.

[Packet.lean](Packet.lean) proves that this Boolean unsigned value equals the
actual field key after decoding. Its12 adjacent pairs run from positions3/4
through14/15. Each receives9 auxiliaries, so the packet has108 fresh variables
and456 clauses. `sorting_packet_extension` supplies comparator states from
the ordered field formula. `joint_model_extension` then reconstructs the
entire baseline circuit, every earlier middle-parity chain and all new
comparators from those same sorted primary rows. Previous auxiliary values
are not assumed to survive the permutation. Projection proves the converse
existential implication.

The final genuine polynomial equivalence includes all shorter ordinary
lengths by the frozen padding theorem and has no finite-support or externally
asserted lower-bound premise. The previous14 mathematical modules are reused
only after source/object hash authentication. All new source/object bindings
and complete axiom reports are in the successful audit. Agent1 separately
owns [literal generation](../../../code/P_6_2/tail_sorting.py), freshness and
the ordered-clause calibration in
[audit_tail_sorting.py](../../../code/P_6_2/audit_tail_sorting.py), as well as
incremental application to the unchanged live workers and RAM proof checks.
