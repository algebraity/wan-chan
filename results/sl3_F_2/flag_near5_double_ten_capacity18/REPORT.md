# Prepared double-ten coupling constraint

The [reviewed obstruction](../flag_near5_double_ten_residual18/REPORT.md)
supports forbidding weight five at two distinct commuting FLAG inputs in
one mode together with weight ten at the first input in another mode.
The actual implication also uses the near-five profile and cross-switch
results. Their complete Lean composition is still pending.

The [prepared encoder](../../../code/sl3_F_2/flag_near5_double_ten_capacity18.py)
shares point counters across 504 six-literal guards: 84 ordered pairs,
three repeated modes, and two choices of the other mode. It adds 21,258
variables and 44,964 clauses at the current prefix of 1,033,420 variables.
The packet is held in `.work`, with source and packet hashes recorded in
[preparation.json](preparation.json).

Two synthetic positive controls passed exact SAT-model verification. They
exercise allowed repeated fives with middle eleven and isolated middle
tens. They are circuit controls, not actual sl3 decompositions. No
negative search or mathematical rank claim comes from these controls.

**Prepared, not admitted.** The actual-model theorem and exact full-CNF
Lean bridge must pass before this tail enters production. The live
searches remain at thirteen admitted stages and the certified rank
interval remains 18–19.
