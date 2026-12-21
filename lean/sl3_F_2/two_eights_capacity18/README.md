# Fresh CNF model for the two-eights implication

This stage follows the five admitted packets and starts allocation at variable
535693. It allocates 16824 variables and appends 39840 clauses, producing the
complete formula with 552517 variables and 1665994 clauses.

`CNF.lean` reproduces `code/sl3_F_2/two_eights_capacity18.py`: for each mode and
sorted regular plane it evaluates the two fixed physical basis points in
interleaved slot order and obtains the third by XOR. It builds the three
weight9 counters, then the live14 counter. After all circuits it appends
all 144 live14 guards and then all 432 point9 guards. Each guard contains
the positive own-family live14 literal, its two point9 literals, and the
appropriate opposite-family live14 or point9 literal. Only raw inputs and
fresh auxiliaries are used by this tail.

`Values.lean` applies the actual ordinary theorem in
[`regular_two_eights18/Main.lean`](../regular_two_eights18/Main.lean) in all
three modes. `Circuits.lean` proves the exact Boolean value of every row.
`Semantics.lean` proves that all emitted guards are true and preserve the
builder invariant. `Main.lean` sorts one ordinary decomposition and
constructs a model of the complete formula, including every admitted prefix.
The RAM wrapper supplies the existing unconditional lower18 theorem.

`code/sl3_F_2/verify_two_eights_capacity18_lean_ram.py` checks the same 124
axioms as the admitted prefix, the frozen packet and source hashes, and
byte equality of the entire Lean and Python CNFs. The generated formula
and final compiled wrapper stay in tmpfs. `verification.json` records the
result. Production admission belongs to the parent agent after its own
audit; this stage gives necessary conditions and no new global rank bound.
