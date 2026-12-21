# All-pencil shared-counter packet: complete ordinary-tensor semantics

The matching analytic proof and frozen data are in [proofs/sl3_F_2/pencil_capacity18](../../../proofs/sl3_F_2/pencil_capacity18/README.md). [Main.lean](Main.lean) proves one satisfying assignment for the exact full formula: the actual trace tensor, term sorting, original contraction/radical cuts, the24 previously admitted plane65 cuts, the54 minimal-factor clauses, and the539946 new shared-counter/pencil clauses. This is an ordinary18-term decomposition statement; it assumes no factor or term distinctness.

All10795 sorted binary planes carry exact witnesses into the existing70 pencil orbit certificates and336 automorphisms. [Records.lean](Records.lean) transports their certified ranks and the existing pencil weight-sum theorem to raw trace factors. [Data.lean](Data.lean) preserves the frozen plane order and masks. [Geometry.lean](Geometry.lean) and the43 finite check blocks verify every witness, sorted point permutation, actual span equality, positive mask bound, third-point XOR, and maximum threshold used by every emitted clause. The composed `pencils18_ready` theorem uses kernel reduction; [finite_verification.json](finite_verification.json) records all45 prerequisite/check outcomes and source hashes.

[Counters.lean](Counters.lean) formalizes exactly the inherited XOR builder and sequential-counter rows. Every exposed final-row output has its intended threshold value simultaneously. The proof needs only positive uses of counter outputs and constructs the auxiliary values for each real factor assignment. [CNF.lean](CNF.lean) appends the sorted plane clauses in term order, preserves all previous variables/clauses, and retains all765 direction tables for subsequent constraints. The elementary4/6 numbers select which threshold triples are emitted; clause soundness follows directly from the certified pencil weight sum and the checked equation making their upper bounds total `2R−1`.

`allPencilEncode_sat` first sorts whole simple terms, then uses the same canonical input assignment through every stage. Nonzero-factor minimality is applied only with the already established rank lower bound18. The RAM replay [verify_pencil_capacity18_lean_ram.py](../../../code/sl3_F_2/verify_pencil_capacity18_lean_ram.py) imports the single unconditional lower-bound theorem, instantiates the full model theorem and prints its axiom audit. It dumps the exact Lean DIMACS and compares it byte for byte with the production encoder plus the first two admitted packets and the frozen pencil emitter.

[verification.json](verification.json) records the successful unconditional replay and byte identity:373837 variables,1226659 clauses, SHA256 `1c108991228de16fbc0ce0479ef570e60a4657a27e312194eff0c51ae717d77b`. Relative to the admitted231829-variable/686713-clause prefix, the pencil packet adds142008 variables and539946 clauses. Its frozen prepared packet SHA256 is `a1d8137abbb3d9aecce27d2a1654272174c2896146960a4e96ea403db96fc538`.

The state-extension theorem has only standard axioms plus the70 documented native LRAT evaluation axioms of the original pencil certificates. Instantiating minimality adds the already audited lower-bound inputs, for the same124 standard/generated-native axioms as the unconditional rank18 theorem. There is no `sorryAx`, handwritten rank premise or new native-evaluation axiom in the finite geometry or counter semantics. Certificate-bearing modules and the temporary DIMACS comparison exist in RAM only. This establishes packet soundness; it does not establish a new global rank bound.

Rebuild the frozen Lean data and finite block sources with:

```sh
python code/sl3_F_2/generate_pencil18_lean_data.py
python code/sl3_F_2/generate_pencil18_checks.py
```

Compile `Records.lean`, `Data.lean`, `Geometry.lean`, the43 `Check00`–`Check42` modules, `Checks.lean`, `Counters.lean`, `CNF.lean` and `Main.lean` with the pinned Lean4.34.1/mathlib environment. The certificate replay requires the retained RAM final theorem and its48 finite modules; their regeneration scripts are described in [multiset_floor_chain](../multiset_floor_chain/README.md). Then run:

```sh
python code/sl3_F_2/verify_pencil_capacity18_lean_ram.py --ram /dev/shm/sl3rank18-unconditional-iu39_n4t --cpu 15
```

The `--ram` argument must name the current replay's tmpfs directory. The historical two-packet prefix is selected even after later packets are admitted. Agent1 owns admission and append-only injection after the independent audit.
