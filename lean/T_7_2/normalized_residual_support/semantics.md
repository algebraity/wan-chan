# Actual six-by-six-by-seven residual support bounds

**Status: CHECKED.** [verification.json](verification.json) authenticates the complete twenty-four-source public dependency closure: four new successful kernel commands and twenty exact accepted source/object reuses. The actual external before-command manifests are preserved in an isolated scope directory and match their recorded digests and embedded import tuples. Sources and imports stayed unchanged. Only standard `propext`, `Classical.choice` and `Quot.sound` occur.

[The full mathematical proof](../../../proofs/T_7_2/normalized_residual_support/proof.md) concerns the actual tensor `[i+j=k]` with two six-coordinate independent input spaces and seven output coordinates. Degree six is retained; the tensor is not T6 multiplication and is not full degree-five polynomial multiplication.

[Core.lean](Core.lean) defines this exact residual tensor and its arbitrary-length coefficient formulas. `normalized_residual` proves that one final seventeen-term bilateral formula supplies a fifteen-term exact residual formula: expand the first two complete triples, whose contributions vanish on the low-six input restrictions, and retain the same fifteen actual output vectors. No output reordering or reversal is introduced.

[Contraction.lean](Contraction.lean) defines the genuine7×6 input and6×6 output-functional matrices. Each factors through exactly the active terms of the arbitrary-length residual formula, so its rank is bounded by their cardinality. The input families remain independent; commutativity exchanges their complete families.

[Data.lean](Data.lean) reproduces every literal and selector of the190-record typed export from [certificate.json](../../../proofs/T_7_2/normalized_residual_support/certificate.json), unchanged. [Minors.lean](Minors.lean) decodes actual row/column indices and bit-packed inverse rows, and checks all63 input and127 output right-inverse identities in the ordinary kernel. The generic inverse-minor rank lemma turns these equations into actual lower-rank certificates; no native rank result is an axiom.

`input_threshold` checks the threshold `min6(7−leastSet)` for every nonzero six-bit input. `output_threshold` checks every nonzero seven-bit output functional. Below top bit six it is one plus the highest set index; with top bit six it is5+δ, where δ is the parity q0+q3+q4+q5+q4q5+q2q5. Boolean XOR/AND interpret exactly these F2 operations. The formal certificate proves the required lower bounds directly; the exact-rank analysis in the mathematical proof explains why those thresholds are sharp.

`first_support`, `second_support` and `output_support` hold for arbitrary residual term counts and zero/repeated factors. They require no minimality, outside lower bound or equality of input families. In the normalized candidate they apply to the same fifteen residual triples obtained by `normalized_residual`. The examples q=65,72,80,96 therefore all require six active residual output evaluations.

These are field/cardinality inequalities. An executable support packet still needs exact XOR flags, subset-clause extensions and integer literal allocation for the same final formula. No production packet, lower-rank exclusion or solver conclusion is asserted by this module alone.
