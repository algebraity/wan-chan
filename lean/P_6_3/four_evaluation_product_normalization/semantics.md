# Four rational evaluation products and exact Boolean shape

**Status: CHECKED, packet2 approved after complete public kernel checks and
exact ordered-literal audit.** This result preserves the actual ordinary
full-polynomial rank bound14. It approves only the 1406clauses and 294 fresh
Boolean variables of `four_evaluation_packet`, jointly with the frozen
baseline and168independent-input normalization clauses. It contains no
sorting constraint and asserts no SAT/UNSAT or new rank result.

## Actual ordinary formula transformation

[Exchange.lean](Exchange.lean) defines four ordinary product matrices over
`ZMod 3`, in the order0,infinity,1,2. Their fixed input rows are e0, e5,
(1,1,1,1,1,1), and(2,1,2,1,2,1), corresponding to unsigned base3 words 1,
243,364,455. The final row is twice the usual evaluation-at 2 row in each
input slot; since2 squared equals1 in F3, its product is the same evaluation
product. Only these four selected product pairs are equal. Every other
term retains separately quantified first and second input covectors.

The four output functionals are the constant coefficient, degree-ten
coefficient, sum of all coefficients, and the alternating1,2coefficient
sum. `product_contraction` proves that contraction of the actual full
integer-index tensor by each functional gives its selected rank-one
product. `formula_contraction` derives its representation from every exact
ordinary formula. `no_previous_combination` proves independence in the
precise ordered-prefix form by inspecting actual coordinate entries;
no original product independence, abstract rank premise or outside
literature fact is assumed.

For a nonzero evaluation coefficient at positionp, `exchange_exact`
replaces that position's product by the new selected product. It divides
its output by the nonzero coefficient and subtracts the appropriate
multiple of that output from every other output. The contraction identity
proves all 396 coefficient sums unchanged. `exchange_unit_evaluation` makes
the new evaluation row the unit row atp. An earlier canonical evaluation
has zero value at an unselectedp, so `exchange_preserves_zero_evaluation`
preserves that earlier row exactly.

[Prefix.lean](Prefix.lean) proves an unselected nonzero pivot exists: if all
unselected evaluation coefficients vanished, the new selected product would
lie in the span of its independent predecessors. It swaps that pivot into
the next fixed index and proves that the swap fixes every earlier selected
position and preserves all coefficient sums. Four iterations produce
indices0 through 3with precisely the four selected input pairs and the four
canonical output evaluation rows. Outputs retain all nine middle coordinates;
they are not fixed to single coordinate vectors.

[Shape.lean](Shape.lean) replaces any remaining zero-input contribution by
(e5,e5,0), proving it contributes the same zero tensor. Selected products
are nonzero, so their rows and outputs survive this cleanup. All input
factors are then normalized independently by the frozen projective field
transformation. Each selected row has scale 1 and stays fixed. Every tail
output has zero value at all four functionals, and this remains true after
scalar compensation. `shape_exists` thus obtains the fixed pairs, exact
canonical output evaluations, normalized nonzero inputs and unchanged
ordinary formula. Zero output vectors and repeated products remain allowed.
No lower-rank premise is needed to justify this existence normalization.

## Exact F3 output and clause semantics

[Middle.lean](Middle.lean) defines E=c2+c4+c6+c8 and
O=c1+c3+c5+c7+c9. It proves the two finite-point evaluations are
c0+E+O+c10 and c0+E+2O+c10, with actual F3 arithmetic. Characteristic 3 and
the inverse relation2 times 2 equals 1 yield the exact E/Otargets:
(2,0)at indices 0 and 1, (2,2)at 2, (2,1)at 3, and(0,0)at every tail index.
The constant and degree-ten targets are the unit rows at 0 and 1 respectively.
These are ternary sums, not Boolean parity conditions.

[Packet.lean](Packet.lean) defines every Boolean interface of the new packet:
48 positive units on the eight selected six-coordinate input rows;
28 positive output endpoint units;
14 three-add chains starting at output coordinate 2 and adding 4,6,8;
14 four-add chains starting at output coordinate 1 and adding 3,5,7,9;
28 positive final sum-value units; and28 nonzero input clauses, each the
six-way disjunction of negated zero indicators. The last clause is
exactly an input vector's nonzeroness under the already proved one-hot
domains, as established by `nonzero_clause_exact`.

`middle_packet_extension` supplies all 98 fresh ADDoutput trits, with their
four domain clauses and nine actual table implications. The short-chain
soundness theorem identifies their final indicators with the exact E and O
values. Each indicator is justified by the frozen one-hot field decoder.
`joint_model_extension` first obtains the whole reconstructed field shape,
then freshly extends every baseline pair/triple/sum auxiliary, both
projective-normalization predicates, and all new short-chain auxiliaries.
No old auxiliary assignment is assumed to survive the reconstruction.
`joint_circuit_exists_iff` proves the complete joint existence equivalence;
the reverse implication projects a joint model to the baseline model.

[Complete.lean](Complete.lean) explicitly composes this with the frozen
zero-padding and genuine polynomial bridge. Its
`ordinary_polynomial_bound_iff_joint` states that an actual ordinary
full-polynomial formula of any length at most 14 exists if and only if the
baseline,168clauses and this1406clause packet have a joint model.

## Integer allocation boundary and review

[audit_four_evaluations.py](../../../code/P_6_3/audit_four_evaluations.py)
constructs the expected selected primary indices, every fresh ADDoutput,
all domain and table literals, all endpoint and sum targets, and every
nonzero input literal independently from explicit coordinate formulas.
It compares the complete ordered 1406 clause list against the actual
emitter at two different starting variable counts. It checks 98 ADD gates,
294 fresh variables forming one disjoint interval, and that each gate reads
only earlier variables. The authenticated result is in
[emitter_audit.json](emitter_audit.json); public kernel checks and standard
axiom dependencies are in [verification.json](verification.json).

[Sorting.lean](Sorting.lean) is an independently checked whole-triple
sorting helper imported by Shape. Its source proves a ten-tail permutation
preserves exactness and common predicates while fixing the first four
complete triples. This packet emits no comparator or ordering clause;
such an added Boolean comparator requires its own semantic and extension
proof before use. The imported helper itself remains unchanged.

Matching analytic sources:
[four-evaluation proof](../../../proofs/P_6_3/four_evaluation_product_normalization/proof.md)
and [explicit exchange proof](../../../proofs/P_6_3/evaluation_product_exchange/proof.md).
