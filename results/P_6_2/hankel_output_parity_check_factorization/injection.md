# Full output parity-check factorization

**Status: APPLIED_VERIFIED.** The ordinary rank-sixteen search remains
running without a rank conclusion.

The actual thirteen-by-eight tail output map is injective. Its image is
therefore the kernel of a full-rank five-row parity check. Selecting five
independent parity-check columns and making their minor the identity gives
a factorization of the actual Hankel quotient using actual selected
columns, with coordinates that also annihilate the actual output map.
The joint normalization reselects factor coordinates and selectors while
retaining the exact formula and every pre-Hankel state. It assumes no
rank-five condition on the Hankel quotient or its selected columns.

The [analytic proof](../../../proofs/P_6_2/hankel_output_parity_check_factorization/proof.md),
[complete joint theorem](../../../lean/P_6_2/hankel_output_parity_check_factorization/Complete.lean),
[semantic explanation](../../../lean/P_6_2/hankel_output_parity_check_factorization/semantics.md),
[complete Lean audit](../../../lean/P_6_2/hankel_output_parity_check_factorization/verification.json),
[independent compilation](formal_verification.json),
[literal audit](../../../lean/P_6_2/hankel_output_parity_check_factorization/emitter_audit.json),
[independent review](../../../proofs/P_6_2/hankel_output_parity_check_factorization/agent4_review.md),
and [formal binding](../../../proofs/P_6_2/hankel_output_parity_check_factorization/agent4_formal_binding.md)
check the normalization and its executable constraints. The independent
compilation covers 116 modules, with thirteen freshly compiled modules
and 103 authenticated prior compilations. Forty bilinear kernel equations
add 960 variables and 3,400 clauses; strict adjacent selected indices add
52 binary clauses.

The search began at 2026-10-11T13:19:53.153060Z and has not stopped.
Epoch 13 was added at 2026-10-11T15:32:49.722114Z, giving 22,228 variables
and 329,678 clauses. All twenty original processes acknowledged it with
their learning retained. The [injection record](injection.json) records
timing and every bound artifact hash; [exact reconstruction](../rank16/epoch13_reconstruction.json)
authenticates all ordered original clauses, whose SHA-256 is
`8f3d44b56d894b3bba5a6435f914fa5777869dc6a4810819c32a52c7d71dc41c`.
A terminal refutation still requires independent RAM replay and final
formal-scope review.
