# Three-evaluation shape and exact simultaneous binary packet extension

**Status: CHECKED.** All six public modules passed full unchanged-source kernel
compilation in [verification.json](verification.json). The final
[Complete.lean](Complete.lean) equates arbitrary ordinary full-polynomial rank
at most sixteen with existence of a simultaneous baseline and shape-packet
model. All reported axioms are standard propext, Classical.choice and
Quot.sound. The [analytic proof](../../../proofs/P_6_2/three_evaluation_product_normalization/proof.md)
is the matching constructive argument.

[Exchange.lean](Exchange.lean) defines actual F2 input rows e0,e5,all-ones and
actual output functionals selecting coefficients0,10 and the sum of all11
coefficients. Their product contractions are checked entrywise on the genuine
full6×6×11 tensor. Independence of the ordered three products is proved at
actual matrix entries, with no basis-extension or lower-rank premise.
Its generic inverse-pivot compensation equals the analytic binary exchange
because every nonzero F2 pivot scalar is one. Every coefficient identity and
all earlier zero evaluations are preserved with the independently supplied
first and second rows.

[Prefix.lean](Prefix.lean) proves a fresh pivot exists outside each selected
prefix: otherwise its contraction would be a combination of previous
products, contradicting that independence. Three exchanges and whole-triple
swaps fix prefix positions0,1,2 to mask pairs(1,1),(32,32),(63,63), with their
three output evaluation rows equal to the corresponding unit rows. The rest
of the two input families remain independently arbitrary.

[Shape.lean](Shape.lean) replaces any zero-input contribution by the pair
(e5,e5) and output zero. The selected prefix rows are nonzero, so cleanup
preserves them. Unselected outputs already have all three evaluations zero;
replacement by zero preserves those values. All16 first and second rows
therefore become nonzero without a minimality or lower-bound hypothesis.
Zero output vectors remain permitted.

[Middle.lean](Middle.lean) derives the exact output conditions: coefficient0
is one only at position0, coefficient10 only at position1, and the XOR of
coefficients1..9 is one at positions0,1,2 and zero at every tail. The full
evaluation at one is canonical at position2; the endpoint bits account for
the different middle-parity values at positions0 and1. No selected whole
output vector is forced to be a coordinate unit vector.

[Packet.lean](Packet.lean) states exactly the Boolean prefix units, output
endpoint units,32 positive six-bit nonzero clauses, and16 middle nine-bit
parities. Each parity starts at coefficient1, consumes coefficients2..8
through seven exact XOR states, and uses two final clauses with coefficient9.
The complete packet has112 fresh variables and580 clauses:36 selected input
units,32 output endpoint units,448 XOR clauses,32 final parity clauses and32
nonzero clauses. The [emitter](../../../code/P_6_2/three_evaluations.py) and
Agent1's ordered-literal audit separately authenticate executable IDs and
allocation; all112 new variables must follow the existing baseline interval.

`middle_packet_extension` supplies every fresh middle state from the actual
same field shape. `joint_model_extension` first constructs a normalized exact
formula, then reconstructs all baseline pair, term and coefficient-parity
states from its new primary rows, and extends those rows with the middle
states. Previous labeled auxiliary values are never assumed to survive the
exchanges. Projection proves the reverse direction. The complete polynomial
equivalence includes every length≤16 via the previously checked zero padding,
and has no finite-support or claimed external rank premise.

The frozen unrestricted baseline and its eight source/object checks are
reused only after current hash authentication. Earlier failed scratch checks
are excluded from this successful final record. Solver application and proof
replay are Agent1's separate responsibilities; this audit records no terminal
CDCL decision.
