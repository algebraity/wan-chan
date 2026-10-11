# WAN-CHAN: C_6(2), ordinary rank 11 search

WAN-CHAN is supported by the larger TANUKI-CD research program.

**Status: UNSAT_VERIFIED.** The strengthened rank-at-most-11 CNF was refuted with a checked RAM LRAT proof; all added constraints are Lean-verified necessary conditions. The Lean-verified lower-bound chain and explicit rank-12 upper witness establish ordinary rank exactly 12.

## Run and resources

- Search started (UTC): 2026-10-10T23:22:45.708170+00:00.
- Search stopped (UTC): 2026-10-11T01:35:53.051970+00:00.
- Recorded elapsed wall time: 7987.344 seconds.
- Time limit: none; continue until SAT or verified UNSAT.
- 20 single-thread CaDiCaL workers, seeds 0–19, separate CPU affinities. The inline proof checkers use the same threads.
- CaDiCaL 3.0.1, local source commit `c60730422e758ef1cebe7aeddf2dda31c996bf04`.
- Machine: Dell PowerEdge T440, Intel Xeon Gold 6148, two sockets; this project uses at most 20 solver threads.
- Current input variables: 5015; current input clauses: 19346.
- Decisive worker: 3; PID 704349; epoch 4; solver exit code 20.
- Base CNF: 4,914 variables, 16,524 clauses; SHA-256 `eb83ae225f74dd3d67ce90ba948cfbe5a4a9a2736542aec7e58d78406bbc25ad`.
- Last recorded cumulative conflicts across workers: 329,218,816; decisions: 714,933,563.

The complete changing worker statistics, PIDs, epochs and verification status
are in [status.json](status.json). Counts include each worker's entire persistent
search, not an independent partition of the problem. Logs and generated CNF
are scratch artifacts in `.work/agent1`; they contain no clausal proof data.

## Problem and verification

The target is multiplication in F₂[x]/(x⁶−1), in the basis 1,x,…,x⁵.
The tensor coefficient T[i,j,k] is one precisely when k=(i+j) mod 6.
The model uses eleven independently chosen triples of six-bit factors;
it imposes no equality between the two input factors. Zero and repeated
summands are allowed in the base model. Consequently the decision problem
is ordinary tensor rank at most 11.

There are 198 primary Boolean variables. Auxiliary gates encode each
triple product and the XOR of its eleven contributions. The source is
[encode.py](../../../code/C_6_2/encode.py). The solver and its RAM LRAT
checking are in [live_cadical.cpp](../../../code/C_6_2/live_cadical.cpp).
Every worker enables `check=1, checkproof=2` before its first input clause;
all learned proof steps go directly to CaDiCaL's in-memory LRAT checker.
An UNSAT conclusion additionally calls `conclude()` to check the global
empty clause. This checker is part of CaDiCaL, not an independent Lean
verification of the solver executable. No proof bytes are stored on disk.
SAT models are checked against every generated clause, all 216 tensor
coefficients, and all 4,096 ordered input pairs by a separate Python checker.

Current verification state: **CaDiCaL inline LRAT checker accepted global empty clause in RAM**.
A fresh replay also passed the independent forward-RUP checker, which links no CaDiCaL code. See [replay verification](independent_replay.json).

Independent source-hashed Lean compilations: [Base formalization audit](formal_verification.json); [Fresh base source/artifact audit](base_artifact_verification.json); [Additional constraint audit](constraint_formal_verification.json); [Final lower-bound audit](final_formal_verification.json).

See [gate and tensor semantics](../../../lean/C_6_2/encoding_semantics/semantics.md)
for the exact scope of Lean verification and its remaining implementation
trust boundary. No timeout, running status or partial proof certifies rank 12.

## Calibration and supporting evidence

Before production search, C₂(2) at rank 2 returned RAM-verified UNSAT;
C₂(2) at rank 3 returned SAT and passed exhaustive multiplication checks.
The explicit C₆(2) rank-12 construction passed all 216 coefficients and all
4,096 products. A fixed-witness rank-12 CNF then returned independently
verified SAT (5,400 variables and 18,360 clauses, including 216 fixed
primary literals); one production worker was briefly paused to keep the
total number of active CaDiCaL threads at 20. This is a positive calibration
and does not rule out rank 11.

The reviewed prior published interval is 11–12, corroborated by Wang's author preprint (2026),
Appendix A Table 5. The older 2012 upper construction is symmetric;
its availability gives an ordinary upper bound without imposing symmetry
on the search. See [current literature](../../../references/C_6_2/wang_2026/notes.md)
and [2012 upper-bound source](../../../references/C_6_2/barbulescu_detrey_estibals_zimmermann_2012/notes.md).
The explicit local construction is in
[proofs/C_6_2/rank_12_upper_bound](../../../proofs/C_6_2/rank_12_upper_bound/proof.md)
and [its Lean formalization](../../../lean/C_6_2/rank_12_upper_bound/Witness.lean).

## Incremental constraints

- Epoch 1: 0001_sorting.json, 380 additional clauses, added 2026-10-10T23:28:35.348226+00:00. Packet SHA-256 `249b06eab448c3884206df1a142cff4cedb92b08652955c50a8a8435b69847f1`. [Formalization](../../../lean/C_6_2/summand_sorting/Sorting.lean) [Formalization](../../../lean/C_6_2/summand_sorting/Comparator.lean) [Formalization](../../../lean/C_6_2/summand_sorting/semantics.md)
- Epoch 2: 0002_pure_inputs.json, 1012 additional clauses, added 2026-10-10T23:46:41.269589+00:00. Packet SHA-256 `bb987f6ca6e3df4e7d30f436544ca7b6e087b9f40ed82f814e31925d5aa4ec9c`. [Formalization](../../../lean/C_6_2/pure_crt_factor_constraints/Data.lean) [Formalization](../../../lean/C_6_2/pure_crt_factor_constraints/GlobalData.lean) [Formalization](../../../lean/C_6_2/pure_crt_factor_constraints/WeightedCode.lean) [Formalization](../../../lean/C_6_2/pure_crt_factor_constraints/CodeBridge.lean) [Formalization](../../../lean/C_6_2/pure_crt_factor_constraints/Interface.lean) [Formalization](../../../lean/C_6_2/pure_crt_factor_constraints/MaskTools.lean) [Formalization](../../../lean/C_6_2/pure_crt_factor_constraints/Certificate.lean) [Formalization](../../../lean/C_6_2/pure_crt_factor_constraints/Exclusion.lean) [Formalization](../../../lean/C_6_2/pure_crt_factor_constraints/semantics.md)
- Epoch 3: 0003_pure_outputs.json, 506 additional clauses, added 2026-10-10T23:48:44.901738+00:00. Packet SHA-256 `5514c15d1a31557184e3b44a128cb667fbebe1d8f83091c8ee390b8bc313546b`. [Formalization](../../../lean/C_6_2/pure_crt_output_constraints/Output.lean) [Formalization](../../../lean/C_6_2/pure_crt_output_constraints/semantics.md) [Formalization](../../../lean/C_6_2/pure_crt_factor_constraints/Blocking.lean)
- Epoch 4: 0004_cardinality.json, 924 additional clauses, added 2026-10-11T01:35:50.765088+00:00. Packet SHA-256 `f2c350cb4dc87f83e19683774d76c370b503e00ebcf25adc0891236a41009ca0`. [Formalization](../../../lean/C_6_2/local_hyperplane_profiles/Profiles.lean) [Formalization](../../../lean/C_6_2/local_hyperplane_profiles/Reordering.lean) [Formalization](../../../lean/C_6_2/local_hyperplane_profiles/semantics.md) [Formalization](../../../lean/C_6_2/local_hyperplane_rank_8_direct/LowerBound.lean) [Formalization](../../../lean/C_6_2/local_hyperplane_rank_8_direct/semantics.md) [Formalization](../../../lean/C_6_2/rank_12_lower_bound/Final.lean) [Formalization](../../../lean/C_6_2/rank_12_lower_bound/LocalUpper.lean) [Formalization](../../../lean/C_6_2/rank_12_lower_bound/semantics.md) [Formalization](../../../lean/C_6_2/crt_support_cardinality_packet/Clauses.lean) [Formalization](../../../lean/C_6_2/crt_support_cardinality_packet/CountBridge.lean) [Formalization](../../../lean/C_6_2/crt_support_cardinality_packet/Link.lean) [Formalization](../../../lean/C_6_2/crt_support_cardinality_packet/semantics.md)

Each packet is added to the existing instances, retaining solver PIDs
and learned clauses. Its generator is retained in
[constraints.py](../../../code/C_6_2/constraints.py), and its mathematical
use is allowed only after Agent 3 checks the corresponding Lean files
and writes their semantic explanation. A packet's approval metadata alone
is not a proof; Agent 1 must inspect the actual checked artifacts and
the implementation before publishing the packet.

The support-count packet, when present in the list, is generated by
[cardinality.py](../../../code/C_6_2/cardinality.py); it requires its own
verified analytic lower-bound chain before publication.

## Reproduce and next problem

Run `bash code/C_6_2/build.sh` with `CADICAL_DIR` pointing to a matching
CaDiCaL source/build directory. [verify_run.py](../../../code/C_6_2/verify_run.py)
can regenerate and check a solver calculation entirely in RAM;
[search.py](../../../code/C_6_2/search.py) manages the persistent 20-worker
portfolio. Approved packet generators and all semantic proof artifacts
are required when reproducing a strengthened problem.

To regenerate the exact recorded packet bytes in separate scratch storage,
run `python3 code/C_6_2/reproduce_constraints.py`. Their hashes must match
the retained manifest. For an independent proof replay, build with
`bash code/C_6_2/build_replay.sh` and run
`python3 code/C_6_2/stream_verify.py --packets .work/agent1/reproduced_packets`.
The replay uses two threads, so it should be run after the portfolio stops
or with enough solver slots available. Proof events travel through an
anonymous pipe; authentic original clauses are held in a sealed RAM file.

After a decisive rank-11 result is fully documented and verified under
[PROCESS.md](../../../PROCESS.md), proceed to F₂[x]/(x⁶), following
[ALGEBRAS.md](../../../ALGEBRAS.md). No commit or push is performed by agents.
