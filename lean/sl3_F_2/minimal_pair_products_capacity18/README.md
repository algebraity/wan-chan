# Shared pair-factor inequality model

`MinimalPairProductsCapacity.encode_sat` composes the frozen ten-packet prefix with 3672 shared XOR gates and 459 positive pair-factor inequalities. Every actual eighteen-term decomposition gives a model. The pair mathematics itself uses only minimal length and Lean's three standard axioms; composing the full prefix retains its exact 127 qualified axioms and adds no new native premise.

Term pairs are ordered lexicographically, then modes zero through two, then bits zero through seven. Each shared output is the XOR of the corresponding two raw factor coordinates. All gates are generated before any new guard. For each term pair, guards are ordered by mode pairs `(0,1)`, `(0,2)`, `(1,2)` and concatenate their two eight-bit rows. `Semantics.append_spec` proves that every such sixteen-output positive clause has a true literal using `MinimalPairProducts.pair_diff_exists`. Whole-term sorting preserves minimality and the pair inequalities.

The tail begins at variable 993469 and ends at 997141. It adds 14688 gate clauses and 459 guards, totaling 15147 clauses; the full formula has 2837326 clauses. `verification.json` records the byte-exact Lean/Python comparison, hashes, formal source inventory, and unconditional model theorem. The RAM theorem is `Sl3Rank.Sl3.RamMinimalPairProductsCapacity18.model_unconditional`.

Reproduce using `code/sl3_F_2/verify_minimal_pair_products_capacity18_lean_ram.py --ram /dev/shm/sl3rank18-unconditional-iu39_n4t`. Production admission remains the parent's separate action. All retained proof holders and artifacts must remain live. The certified ordinary rank interval remains eighteen through nineteen.
