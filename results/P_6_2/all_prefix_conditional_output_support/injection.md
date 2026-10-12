# Support bounds conditioned on actual prefix evaluations

**Status: APPLIED_VERIFIED.** The ordinary rank-sixteen search remains
running without a rank conclusion.

The saved certificate gives 342 stronger tail support bounds, each
conditioned on one actual prefix output evaluation bit. Four explicit
invertible contraction minors cover the other two prefix correction bits
in each case. The contraction factorization bounds rank by the number of
active tail outputs, so every exact shaped formula satisfies each bound.
Three new parity DAGs compute all eight-coordinate prefix evaluations.
Every old primary and auxiliary value remains fixed.

The [analytic proof](../../../proofs/P_6_2/all_prefix_conditional_output_support/proof.md),
[actual minor certificate](../../../proofs/P_6_2/all_prefix_conditional_output_support/certificate.json),
[complete joint theorem](../../../lean/P_6_2/all_prefix_conditional_output_support/Complete.lean),
[semantic explanation](../../../lean/P_6_2/all_prefix_conditional_output_support/semantics.md),
[170-module formal audit](../../../lean/P_6_2/all_prefix_conditional_output_support/verification.json),
[independent compilation](formal_verification.json),
[fresh finite compilation](finite_formal_verification.json),
[literal mapping audit](../../../lean/P_6_2/all_prefix_conditional_output_support/emitter_audit.json),
[independent review](../../../proofs/P_6_2/all_prefix_conditional_output_support/agent4_review.md),
and [formal binding](../../../proofs/P_6_2/all_prefix_conditional_output_support/agent4_formal_binding.md)
check the actual coefficient coordinates, all 1,368 minors, the three
prefix DAGs and every ordered guarded subset. All 46 new finite modules
were independently compiled before the three final modules. The complete
equivalence includes all fourteen previous packets and uses no fixed
profile or exact-rank-five premise.

The addition has 741 variables, 247,377 clauses and 2,397,447 literal
occurrences: 2,964 prefix XOR clauses and 244,413 guarded cardinal clauses.
The search began at 2026-10-11T13:19:53.153060Z and has not stopped.
Epoch 15 was added at 2026-10-11T15:58:33.176537Z, giving 22,973 variables
and 578,358 clauses. All twenty original processes acknowledged it with
their learning retained. The [injection record](injection.json) gives
timing and every bound artifact hash; [exact reconstruction](../rank16/epoch15_reconstruction.json)
authenticates all ordered originals. A terminal refutation still requires
independent RAM replay and final formal-scope review.
