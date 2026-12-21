Certified minor consequences can be chained in the original source-variable space.

`SourceMinorStep.sound` checks only the necessary direction. Every selected ordinary slot-entry readout is recovered from an explicit XOR of the currently known source equations and a displayed affine expression in coordinates read from the same actual source vector. The checker verifies the source masks, right-hand sides, and reference bounds. A normalized XOR of the selected2×2 minors then yields one necessary affine equation. Its variable mask is checked against the original-source coordinates, so the new equation can be appended to the same source system.

`source_chain_sound` inductively appends only those equations forced by that same vector. It never substitutes a separately postulated parameter solution or assumes an RREF is complete or surjective. Binary square reduction occurs only through the previously proved F2 polynomial normalization theorem.

`actual_original_source_holds` instantiates every original196 tensor equation from the literal generators and an ordinary decomposition. `SourceMinorStep.ordinary_minors` identifies every checked readout with the entries of the same original ordinary slot and supplies its zero determinant. Zero and repeated factors are allowed.

`EncodedSourceStep` offers a faster checker for the same source-XOR identities. A proved XOR-scatter operation embeds the displayed free-coordinate mask into the original source positions, including repeated positions. `SourceMinorStep.good_of_encoded` turns those exact Nat-mask identities into the vector identities required by the soundness theorem. This avoids repeatedly expanding a dense array of singleton sums; it adds no mathematical assumption or trust.

The frozen `source_minor_engine_verification.json` records the isolated four-source replay and216 source pins. Reproduce with `python3 code/sl3_F_2/verify_source_minor_chain_engine_lean.py`. All five public theorem checks have exactly the three standard qualified axioms, with no native premise or `sorry`.

These are generic interpreters. They do not claim that any uninstantiated representative certificate has been checked or that the full actual no-FLAG-five proof is complete. No production or global tensor-rank claim changes.
