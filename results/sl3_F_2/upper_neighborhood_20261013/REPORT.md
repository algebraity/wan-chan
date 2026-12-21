# Upper-search continuation: verified alternative 19-term witnesses

The ordinary-rank interval remains **17 ≤ R ≤ 19**. This campaign produced five alternative 19-term witnesses and started a broader rank18 search. No exact rank or numerical bound improvement is claimed.

The large-residual stage began by writing its first CNF at 2026-10-13T18:27:54.263808+00:00; it was deliberately stopped at 2026-10-13T18:33:37.956788+00:00 to reassign its four CPUs to the global fixed-family stage. The first stage of 80 small residual reductions had produced no shorter witness. All negative solver statuses are explicitly unverified and are not mathematical exclusions. No proof trace was written to disk.

The nine-term residual SAT witnesses are:

| Witness | Residual shape | Variables | Clauses | SAT time | Independent check |
|---|---|---:|---:|---:|---|
| [walk_r19_job1.json](witnesses/walk_r19_job1.json) | (5, 6, 6) | 6494 | 33579 | 135.856 s | All 512 bracket coefficients |
| [walk_r19_job11.json](witnesses/walk_r19_job11.json) | (5, 6, 6) | 6494 | 33780 | 137.98 s | All 512 bracket coefficients |
| [walk_r19_job13.json](witnesses/walk_r19_job13.json) | (6, 5, 6) | 6494 | 33579 | 46.807 s | All 512 bracket coefficients |
| [walk_r19_job16.json](witnesses/walk_r19_job16.json) | (6, 6, 5) | 6548 | 33741 | 44.001 s | All 512 bracket coefficients |
| [walk_r19_job3.json](witnesses/walk_r19_job3.json) | (6, 6, 5) | 6548 | 33741 | 77.048 s | All 512 bracket coefficients |

The [inventory](witness_inventory.json) records SHA-256 hashes and all three factor-code weight enumerators. Some enumerator triples differ from all three old starting witnesses, so the pool contains distinct factor-code invariants; no complete classification of equivalence classes is claimed. The new witnesses have not been separately formalized in Lean. They are constructive search inputs; the certified numerical upper bound already has an existing Lean proof.

## Model semantics

The [residual solver](../../../code/sl3_F_2/upper_neighborhood.py) chooses a set S of k original summands, maps their factors into bases of their three spans, and encodes every coefficient of the compressed sum. Replacing this sum by a SAT witness preserves the full tensor. New global witnesses are lifted back and checked on all 512 coefficients. Contraction weight floors and summand permutation ordering are elementary necessary conditions within the residual encoding. Negative statuses are not admitted as rank results.

The [fixed-family solver](../../../code/sl3_F_2/upper_fixed_family.py) chooses one mode, deletes one factor value from a checked 19-term decomposition, and leaves all factors in the other two modes free. It encodes 512 coefficient equations as XORs of bilinear products. A candidate may only establish an upper bound after full coefficient verification. An UNSAT answer restricts this fixed family and cannot prove global rank≥19. A known19-term control, with its first two families fixed, was solved and independently checked before launching the search.

The fixed-family stage started at 2026-10-13T18:33:38.106505+00:00, with controller PID826430 and 171 deletion/mode/start configurations. Its status and per-instance variable/clause counts are in `.work/literature_20261013/fixed_family18/status.json` and `results.jsonl`. CPU16–19 and the live execsession12353 were handed to Agent1 without restart. A state file alone is not evidence that the controller remains live.

The [literature review](../../../references/sl3_F_2/summary.md) records the external source, licensing and precise distinction between ordinary, symmetric and exterior rank. No new outside theorem was admitted to the lower-bound solver.

Completed 171 deletion-family cases: 171 outcomes; `{'fixed_family_slice_floor_reject': 152, 'unverified_UNSAT': 14, 'timeout': 5}`.
No18-term witness was produced by this stage. Negative answers remain upper-ansatz outcomes.

Completed 64 repaired-family cases: 64 outcomes; `{'ANSATZ_UNSAT_UNVERIFIED': 33, 'UNKNOWN_TIMEOUT': 31}`.
No18-term witness was produced by this stage. Negative answers remain upper-ansatz outcomes.

## Certified pencil screening of the repair neighborhood

The entire11,881-family two-removal/one-addition neighborhood was checked
against all10,795 certified pencil bounds. Every family fails at least one
pencil bound; the exact output is [family_filter.json](family_filter.json).
This screens the constructive ansatz only and does not exclude arbitrary
18-term decompositions. Raw output factors were converted to trace covectors
before comparison. Twenty-two verified3D restriction records were available
as additional screens, but no candidate reached that stage.

Search now needs families beyond this repair neighborhood.
