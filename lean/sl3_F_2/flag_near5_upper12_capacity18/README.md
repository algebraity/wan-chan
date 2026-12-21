# FLAG near-five upper-twelve CNF model

`FlagNearFiveUpper12Capacity.encode_sat` composes the frozen twelve-packet prefix with sixty-three positive clauses: at each FLAG input, two other mode weights equal to five force the selected mode weight at most twelve. The actual implication follows from the frozen near-five profile and four existing rank-ten pencil capacities. It adds no native premise to the inherited 127-axiom full model.

In mode-major order and the ascending twenty-one FLAG directions, the fresh circuit evaluates eighteen raw factors, computes active-six thresholds followed by inactive-fourteen thresholds, and exposes weight at most four, weight at least six, and weight at most twelve. No exact-five AND is needed. After all circuits, guards are appended in FLAG-major then selected-mode order. Each positive guard contains both other modes' low-four/high-six outputs and the selected inactive-six output. `Counters.pointCircuit_spec` and `Arithmetic.boolGuards_true` establish the intended values and guard truth; `Semantics.append_spec` instantiates the actual tensor theorem.

The tail starts at 1015312 and ends at 1033420 variables, adding 18108 variables, 38160 circuit clauses, and 63 guards. The complete formula has 2914045 clauses. `verification.json` records exact Lean/Python DIMACS identity, full hashes, frozen semantic source inventory, and the unconditional model theorem `Sl3Rank.Sl3.RamFlagNearFiveUpper12Capacity18.model_unconditional`.

Reproduce with `code/sl3_F_2/verify_flag_near5_upper12_capacity18_lean_ram.py --ram /dev/shm/sl3rank18-unconditional-iu39_n4t`. Production admission is the parent's separate action. Preserve every retained RAM source, artifact, and proof holder. The certified ordinary rank interval remains eighteen through nineteen.
