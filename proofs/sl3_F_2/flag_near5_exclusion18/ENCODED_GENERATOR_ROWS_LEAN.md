# Boolean checks for the original generator equations

`EncodedGeneratorRows.lean` proves that bitwise checks establish the existing field-valued `GeneratorRowsGood` and `SourceMinorStep.matches` predicates. It introduces no new native premise.

For each displayed tensor coefficient and original generator, a Boolean equality checks exactly the product of its first-covector bit and its two opposite-coordinate bits. The generic proof checks the eight Boolean triples and interprets that conjunction as multiplication in F2. A second bit equality checks the literal target coefficient. All 196 ordinary coefficient equations are therefore the same equations as before, with the same original source-vector indexing.

The entry-readout checker similarly compares every original generator bit to its slot and two coordinate bits. Its soundness theorem recovers the ordinary field identity used by `SourceMinorStep.ordinary_minors`. Every actual ordinary solution consequently supplies the same source vector to all later certified XOR consequences. No Gaussian completeness, affine converse, or rank assumption is added.

Both soundness theorems compile with exactly the standard three qualified axioms. This module is an implementation optimization for later cases and is not imported by the frozen case0/10 or case26 source closures.
