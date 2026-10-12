# P_6(2) has ordinary tensor rank seventeen

**Result: exact ordinary rank 17 over F2 for multiplication of two
polynomials of degree less than six, retaining all eleven output coefficients.**

The [unconditional Lean theorem](../../../lean/P_6_2/rank_17_certification/Complete.lean)
excludes every ordinary formula of length at most sixteen. Its two input-factor
families are independent, output factors are arbitrary, and zero and repeated
terms are allowed. The [explicit seventeen-term witness](../../../proofs/P_6_2/rank_17_upper_bound/witness.json)
gives the matching upper bound. The witness passed all 396 coefficient checks
and all 4,096 ordered input-pair checks.

The complete lower certificate binds all fourteen original syndrome frames
and their 2,731,613 raw records, all 71,524 direct transport records, the actual
representative getter and true weights, and every saved graph exclusion at
indices 0 through 2,430. Each finite premise has an accepted Lean proof and an
authenticated public dependency closure. The five final theorem constants
passed a separate fresh check of their exact unconditional types.

The [machine-readable result](result.json), [complete summary](../SUMMARY.md),
[release semantics](complete_semantics.md),
[release source/object audit](complete_formal_verification.json),
[exact theorem-type audit](endpoint_types_verification.json),
[independent final binding](../../../proofs/P_6_2/rank_17_certification/agent4_final_rank_binding.json),
and [independent semantic review](../../../proofs/P_6_2/rank_17_certification/agent4_final_rank_review.md)
document the mathematical statement and the concrete certificate.
The [independent complete raw binding](../../../proofs/P_6_2/output_graph_raw_syndrome_cover_verification/agent4_complete_raw_binding.json)
and [raw semantic review](../../../proofs/P_6_2/output_graph_raw_syndrome_cover_verification/agent4_complete_raw_review.md)
separately authenticate all fourteen streams, their exact actual consumers and
all 1,574 selected dependency source/object pairs.
The final theorem axiom reports contain only `propext`, `Classical.choice`
and `Quot.sound`.

| Search | Started (UTC) | Stopped (UTC) | Final circuit | Terminal state |
| --- | --- | --- | --- | --- |
| Rank-sixteen full multiplication | 2026-10-11T13:19:53.153060Z | 2026-10-12T00:03:33.290633Z | 22,973 variables; 578,358 clauses; epoch 15 | ERROR |
| Necessary prefix/output profile | 2026-10-11T16:01:51.410203Z | 2026-10-12T01:05:57.041217Z | 4,236 variables; 430,961 clauses; epoch 0 | PROFILE_SAT_VERIFIED |

Search stop reason: The full-product search ended in an execution error with no SAT/UNSAT conclusion. The prefix search termination is a checked satisfying assignment for the necessary prefix/output condition, without a tensor formula or rank bound.
The [full-product search record](../rank16/result.md) and
[prefix-profile record](../prefix_refined_output_profile/result.md)
preserve their actual verification states. The
[saved necessary-profile SAT model and reproducible check](../prefix_refined_output_profile/sat_verification.md)
pass every original clause and all support bounds, without supplying a tensor
formula or rank bound.
The [independent profile review](../../../proofs/P_6_2/prefix_refined_output_profile_sat_verification/review.md)
and [frozen binding](../../../proofs/P_6_2/prefix_refined_output_profile_sat_verification/agent4_binding.json)
authenticate all 213 public inputs and check every original clause and support
record with a separate evaluator. The rank result is supplied by the
unconditional analytic Lean certificate. A clausal UNSAT conclusion requires
its own genuine solver terminal and independent RAM replay; an inconclusive
stop is recorded as such. CaDiCaL proof events were kept in RAM throughout.

The [reconstructed epoch-15 circuit](../rank16/epoch15_reconstruction.json)
has SHA-256 `7530c3bd2adc378cc3591adf8840937f861831661eaa2646198b76d42703c10d`. The older baseline circuit digest
`dcdaf1ee0de988b71f5edbf496f49ebbdc349d15cb8cd21276d3101c35dd1cd3` identifies the initial circuit before its fifteen
constraint packets; it does not identify the final clause set.
The [reconstructed prefix circuit](../prefix_refined_output_profile/epoch0_reconstruction.json)
has SHA-256 `71a7492fdfa847adc1adb694c78c0b9b24c0cd0fd120905fa31593c8ed7ea419`.

The [reproduction instructions](reproduce.md) and
[fresh release verifier](../../../code/P_6_2/verify_rank17_release.py)
recompile every public project dependency in an empty build directory and
check the five actual theorem types. Lean is 4.34.1, commit
`5045d0056413266e57c625dcd7c365b10e377c52`; mathlib is pinned to
`d13f23b723b8a846827a245b89c10fc7d3f11612`.

The [retained published interval](../published_interval/result.md) and
[primary reference notes](../../../references/P_6_2/wang_2026/notes.md)
record the literature's 16–17 interval. No external rank assertion is a premise
of the mathematical certification, and no universal historical-priority claim
is made.
