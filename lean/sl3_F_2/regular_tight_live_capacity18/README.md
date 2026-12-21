# Fresh regular and semisimple tight radical-live guards

This stage reproduces the frozen emitter mode by mode over the 210 sorted
physical records. Each slot evaluates the input, then its two or four fixed
radical basis vectors, and computes their left-fold OR. The active `d+1`
counter precedes the radical-live `rho+1` counter. After all circuits it
appends 1260 positive two-literal guards, in mode/record/opposite order.

The ordinary theorem in
[`regular_tight_live18/Main.lean`](../regular_tight_live18/Main.lean) gives
opposite live9 when a regular6 input is tight, and opposite live13 when a
semisimple4 input is tight, uniformly for length at most nineteen. Zero
and repeated factors are permitted. The production model has eighteen
slots; the actual nineteen-term control includes all guards.

`CNF`, `Values`, `Guards`, `Slots`, `Circuits` and `Semantics` establish
the exact circuit values and truth of every emitted clause. `Main.encode_sat`
constructs a model of the entire seven-packet prefix and this fresh tail.
The RAM wrapper supplies the existing unconditional lower18 theorem.

The tail starts at variable 587302 and adds 243744 variables and 647292
clauses. Full totals are 831046 variables and 2397994 clauses.
`code/sl3_F_2/verify_regular_tight_live_capacity18_lean_ram.py` checks the
frozen packet/source hashes, the same 124 axioms as the admitted prefix,
and byte equality of the entire Lean and Python formulas. Its compiled
unconditional wrapper and generated CNF remain in tmpfs. `verification.json`
records the result; parent admission follows its independent audit.
These necessary conditions do not establish a new global tensor-rank bound.
