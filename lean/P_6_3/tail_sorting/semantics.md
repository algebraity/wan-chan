# Numeric ordering of ten complete unselected triples

**Status: CHECKED.** This approval covers only the 1521 clauses and 162 fresh
Boolean variables emitted by `tail_sorting_packet`. It sorts the first input
word at indices 4 through 13 in nondecreasing unsigned base3 order. It fixes
all four selected complete triples and moves the remaining first inputs,
second inputs and outputs together. Repeated first words remain allowed.
No order is imposed on the two other factor families independently.

[Shape.lean](Shape.lean) applies the frozen checked whole-triple sorting
helper with the actual key `sum_i repr(u_i)*3^i`. The tail predicate includes
both input normalization conditions, both nonzero input conditions, and all
four zero output evaluations. Its proof preserves the four selected complete
triples, every coefficient sum, and every field condition required by the
already approved four-evaluation shape. `shape_sorted_exists` obtains this
sorted formula from any unrestricted exact length14 formula.

[Gates.lean](Gates.lean) defines comparator state digits 0, 1, 2 as less,
equal, greater in ordinary integer order. The initial comparator has a fresh
one-hot state and nine implications for the two actual input digits. A
refinement has a fresh one-hot state and 27 implications for the previous
state and two digits: an earlier strict comparison remains unchanged; an
equal prefix takes the new digit comparison. Exhaustive kernel checks prove
both local tables exactly, under the four-clause domains. These states are
an enumeration of integer relations, not an F3 addition operation.

`next_relation_value` proves the numerical transition itself: appending a
base3 digit replaces a prefix value A by 3A+d. Since both new digits are less
than3, any earlier strict comparison persists. Only equal prefixes require
comparing the appended digits. This proof uses integer arithmetic and the
proved digit bounds; it does not exhaustively assume a word comparator.

[Comparison.lean](Comparison.lean) composes one initial state at coordinate5
and five refinements at coordinates4,3,2,1,0. `comparison_states` proves by
finite induction that each decoded state is the exact numerical relation
of the corresponding prefix values. The final negative greater-state unit
is equivalent to the complete unsigned numerical inequality.
`comparison_extension` supplies all six fresh domain-valid states from any
ordered primary pair. `comparison_iff` proves both model directions.
`value_sum` proves that the accumulated prefix value is precisely the
unsigned sum of powers of3; `digit_read_decode` and `value_key` connect this
integer value to the unique actual F3 coefficient representatives used in
the field sorting theorem. Value2 is retained at every coordinate.

[Packet.lean](Packet.lean) places these six-state comparisons on exactly
nine adjacent pairs: (4,5) through (12,13). Adjacent nondecreasing values
imply nondecreasing values for every pair by transitivity. `packet_sound`
proves every emitted adjacent inequality. `sorted_packet_extension` supplies
the nine independent comparator state families for the field-sorted formula.
`joint_model_extension` obtains that whole field formula and freshly rebuilds
all baseline multiplication and addition auxiliaries, the 168 projective
clauses, all four-evaluation shape chains and clauses, and the new comparator
states. Existing auxiliaries are not assumed to survive a term permutation.
`ordinary_polynomial_bound_iff_joint` explicitly proves the actual ordinary
full-polynomial rank bound14 is equivalent to existence of this entire joint
model, including every preceding approved packet.

The precise integer allocation boundary is checked in
[audit_tail_sorting.py](../../../code/P_6_3/audit_tail_sorting.py). It constructs
all expected primary indices, six fresh state trits for each of nine pairs,
every four-clause domain, every nine- or 27-implication table, and each final
negative greater-state unit. It compares the complete ordered clause list
against the actual emitter at two different valid starting variable counts.
It verifies one disjoint fresh interval, topological input references, nine
initial gates, 45 refinements, and nine final units. The authenticated result
is in [emitter_audit.json](emitter_audit.json), and unchanged-source public
kernel checks are in [verification.json](verification.json). Their theorem
dependencies contain only the standard `propext`, `Classical.choice`, and
`Quot.sound` axioms.

The matching analytic proof is
[proof.md](../../../proofs/P_6_3/tail_sorting/proof.md).
This approval asserts no search outcome and no analytic lower bound.
