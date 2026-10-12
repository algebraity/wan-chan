# Exact necessary-output-profile witness

`Witness.lean` displays the sorted actual eight-bit row words
`[2,35,53,73,107,112,131,168,184,187,205,223,247]`. Bit `j` of each word is the actual coordinate `j` of its output-profile row. `matrix witnessRows` uses `BooleanField.value` to map those bits into the same `F2` field as the polynomial-multiplication model.

`satisfies_all_bounds` quantifies over every `Fin 255` label. The label `a` decodes word `a.val + 1`, so the theorem covers every nonzero actual eight-coordinate label. `weight` counts thirteen actual row dot products equal to field one. Its comparison uses the unchanged `savedLowerArray`, whose binding to the original quotient-support bound is already checked in `output_profile_distinct_rows/Finite.lean`. The witness therefore satisfies precisely those 255 necessary integer support inequalities. `distinct_nonzero_words` separately checks the displayed words are pairwise distinct, nonzero and less than 256.

Both finite statements use `decide +kernel`; the inequality theorem depends only on `propext`, `Classical.choice` and `Quot.sound`, and the word distinctness theorem has no axioms. No `native_decide`, `sorry`, new axiom, external verifier result or native SAT result is a premise. The successful dependency-closure record is [verification.json](verification.json); reused objects are authenticated against the existing source and object hashes before compiling the new sources.

This is a necessary-output-profile witness. It supplies neither input factors nor a decomposition of the multiplication tensor and establishes no tensor-rank bound. The separate native full-CNF witness binds a concrete auxiliary assignment to its emitted profile clauses; that executable check is not a premise of these Lean statements.
