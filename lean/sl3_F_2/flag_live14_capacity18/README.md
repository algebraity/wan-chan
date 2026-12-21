# Fresh unconditional flag radical-live guards

The actual ordinary theorem in
[`minimal_restriction_live18/Main.lean`](../minimal_restriction_live18/Main.lean)
proves that flag weight at least six forces both opposite radical-live
counts to at least fourteen for every length at most eighteen. At length
eighteen a tight flag weight four makes every inactive first-family slot
live in both opposite radical restrictions. All zero and repeated factors
are permitted.

`CNF.lean` mirrors the frozen emitter exactly, starting after the six
admitted packets at variable 552517. For each mode and sorted flag record,
each slot evaluates the flag input and then its four fixed radical basis
vectors. Three left-fold OR gates compute that slot's radical-live value.
After all eighteen slots it builds active5, inactive13 on negated exact
active literals, and live14 counters. After all circuits it appends all
126 high-weight guards and then all 2268 tight4 slot guards. The high
guard is `inactive_A>=13 OR live_B>=14`; the slot guard is
`active_A>=5 OR active_A,t OR live_B,t`.

`Values`, `Guards`, `Slots`, `Circuits` and `Semantics` prove the exact
Boolean values and truth of every clause. `Main.encode_sat` constructs
one sorted ordinary decomposition model for the entire formula, including
all six admitted prefixes. The RAM wrapper supplies the existing
unconditional lower18 theorem.

The tail adds 34785 variables and 84708 clauses, for totals 587302 and
1750702. `code/sl3_F_2/verify_flag_live14_capacity18_lean_ram.py` compiles
the unconditional wrapper in tmpfs, checks the same 124 axioms as the
admitted prefix, checks frozen packet/source hashes, and compares the
entire Lean and Python CNFs byte for byte. `verification.json` records
the result. Parent audit and admission follow successful verification;
the guards give necessary conditions and no new global rank bound.
