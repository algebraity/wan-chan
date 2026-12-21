# Independent lower-ten packet review

Agent4 independently reconstructed the complete ordered tail and every guard. Review passes for emitter `86711ca96bc62a1e0e8e7a64ee6c1854dc867f2950f18627a9c209b08de53c4c` and packet `2fb8f64ae681c23e801d2d428edc087306ba0cab115551c917cb6580cea0520a`. No primary source or packet was modified.

The [separate audit](independent_audit.py) uses an already frozen independent circuit class rather than the emitter's gate or threshold routines. It reconstructs all 43,515 clauses in exact order, the 20,754 fresh variables, all 63 guards, and all mode-major FLAG evaluation/counter allocation. It independently identifies the twenty-one actual square-zero FLAG inputs from their matrices. Every reference is raw `1..432` or in the fresh interval `1085999..1106752`; there are no free witness inputs or references to earlier packet auxiliaries.

The active counters through ten and inactive counters through fourteen have one-direction semantics. Each output implies its actual threshold. Every guard use is positive, and the only negative counter-variable occurrences are its own defining implication clauses. Assigning all prefix thresholds their intended true count values supplies the required existential extension. The audit checks local truth tables and all 20,577 triples of weights and selected modes: the guard fails exactly when both other weights are five and the selected weight is less than ten. No negative threshold output is used as an exact selector.

All five supplied positive synthetic intended controls pass every clause. The supplied `(9,5,5)` intended assignment fails exactly eight guards and no circuit clause. A separate seeded full-bit array also passes, exercising nontrivial multi-bit evaluations across all twenty-one FLAG inputs. The independent and emitter assignments agree for each supplied control. In total the review checks 304,605 control clauses. These controls validate the encoding and its intended assignments; they are not actual tensor decompositions, and the failed intended assignment is not a CNF UNSAT certificate.

The mathematical necessary condition composes the separately reviewed actual exclusions of middle weights four, six, seven, eight and nine with the near-five profile. The guard does not assume a global minimum-six code. This audit does not supply the actual lower-ten Lean bridge, full-CNF Lean model, byte admission, or a new global rank result. Those remain root/formal responsibilities.

Local replay: `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/flag_near5_lower10_capacity18/independent_audit.py`.

Audit source SHA256: `021ab8d4073b60d9934cdb3ce5379a8e82d7d030a6f4d28f46c251a605cffcc5`. The [receipt](independent_audit.json) records the exact pins, complete checks and runtime. No solver was called and no production formula was changed.
