# Exceptional-plane capacity constraint for rank 18

The complete Lean theorem proves that every decomposition of the actual trace
tensor with 18 slots has at least 10 live factors on each of eight exceptional
planes, in all three factor modes. Zero and repeated factors are allowed.
This necessary condition does not itself improve the certified interval 17–19.

The [analytic proof](../../../proofs/sl3_F_2/plane65_capacity18/README.md),
[actual tensor theorem](../../../lean/sl3_F_2/plane65_capacity18/Main.lean),
[tensor-to-CNF theorem](../../../lean/sl3_F_2/plane65_capacity18/CNF.lean), and
[semantic audit](../../../lean/sl3_F_2/plane65_capacity18/README.md) are complete.
The [verification manifest](../../../lean/sl3_F_2/plane65_capacity18/verification.json)
records exact source hashes, which Agent 1 checked before admission. The result
uses the 70 inherited pencil checks and adds no new native evaluation axiom.

Both persistent unrestricted rank-18 searches accepted the packet at epoch 1
by 2026-10-13T19:14:18.655149+00:00. Their solver processes and learned clauses
were preserved. The seed-0 run began at 2026-10-13T18:37:29.368630+00:00; the
seed-2 run began at 2026-10-13T19:01:31.364904+00:00. They remained running
at admission, so neither has a stopping time or SAT/UNSAT conclusion yet.

The packet adds 6,696 variables and 19,464 clauses to the original 225,133
variables and 667,195 clauses. The resulting formula has 231,829 variables
and 686,659 clauses. Its exact DIMACS SHA-256 is
`2785f2ce28179221e978a1047df0abff8e9a1f04a289980afcc2dfc4689d0731`.
The packet JSON SHA-256 is
`3fa7d421212025c7265b2b91766435deac3c0b9b0f3a1e43774ffab782b35ad4`.
The Lean and Python emitters agree byte for byte.
Agent 1 also [reconstructed the complete augmented formula](parent_composition.json)
independently and checked its hash in 0.932 seconds.

Current search states and admission events are recorded in
[seed 0](../tensor_cnf_tau/rank18/status.json),
[seed 2](../tensor_cnf_tau/rank18_seed2/status.json), and their adjacent
`events.jsonl` files. The `cnf_sha256` fields in these already-running
controllers identify the original base formula; the current formula hash is
the audited value above. Proof streams and authenticated clauses stay in RAM.
