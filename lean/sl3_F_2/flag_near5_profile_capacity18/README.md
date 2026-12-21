# FLAG near-five profile CNF model

`FlagNearFiveProfileCapacity.encode_sat` composes the frozen eleven-packet prefix with the FLAG point-profile circuit. Every actual eighteen-term decomposition supplies a model. The new mathematical theorem requires neither lower eighteen nor code classification; the composed full model retains the prefix's exact 127 qualified axioms and adds none.

In mode-major order and the ascending twenty-one FLAG directions, the circuit evaluates the eighteen raw slots, computes the positive active-six and inactive-fourteen counters, then ANDs active-five with inactive-thirteen to obtain exact weight five. The exposed outputs mean weight at most four, weight at least six, weight exactly five, and weight at most thirteen. Every output's full Boolean semantics is proved in `Counters.pointCircuit_spec`.

After every circuit, the encoder appends seven positive guards per FLAG input: three requiring another five when one mode is five; one excluding three simultaneous fives; and three bounding the third weight by thirteen when the other two are five. `Arithmetic.boolGuards_true` proves the guard implications, while `Semantics.append_spec` instantiates the actual at-most-eighteen profile theorem for all inputs and modes. Whole-term sorting preserves every premise.

The tail begins at 997141 variables and adds 18171 variables and 38496 clauses. The complete formula has 1015312 variables and 2875822 clauses. `verification.json` records the exact full DIMACS comparison, source hashes, axiom inventory, and unconditional model. The RAM theorem is `Sl3Rank.Sl3.RamFlagNearFiveProfileCapacity18.model_unconditional`.

Reproduce with `code/sl3_F_2/verify_flag_near5_profile_capacity18_lean_ram.py --ram /dev/shm/sl3rank18-unconditional-iu39_n4t`. The parent's admission evidence controls production status. Preserve all retained RAM artifacts and proof holders. The certified ordinary rank interval remains eighteen through nineteen.
