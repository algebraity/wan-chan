# Prefix-conditioned support at three actual covectors

**Status: APPLIED_VERIFIED.** The ordinary rank-sixteen search remains
running without a rank conclusion.

If the first prefix output evaluates to zero at covector 48, at least
five tail outputs must evaluate to one. At covectors 88 and 104 the
corresponding lower bound is four. These implications follow from actual
invertible contraction minors for all other prefix corrections; they
apply to every exact shaped formula. Four new XOR states compute the
three guards from the unchanged first-prefix output bits.

The [analytic proof](../../../proofs/P_6_2/prefix_conditional_output_support/proof.md),
[exact packet semantics](../../../lean/P_6_2/prefix_conditional_output_support/Packet.lean),
[complete joint equivalence](../../../lean/P_6_2/prefix_conditional_output_support/Complete.lean),
[semantic explanation](../../../lean/P_6_2/prefix_conditional_output_support/semantics.md),
[121-module Lean audit](../../../lean/P_6_2/prefix_conditional_output_support/verification.json),
[independent compilation](formal_verification.json),
[literal mapping audit](../../../lean/P_6_2/prefix_conditional_output_support/emitter_audit.json),
[independent review](../../../proofs/P_6_2/prefix_conditional_output_support/agent4_review.md),
and [formal binding](../../../proofs/P_6_2/prefix_conditional_output_support/agent4_formal_binding.md)
check the actual minors and every ordered literal. The independent audit
covers the 122-module union with the
[saved-profile tensor obstruction](../output_profile_witness_tensor_obstruction/result.md),
freshly checking five modules and authenticating 117 earlier compilations.
The same-assignment extension changes no old primary or auxiliary value.

The addition uses four variables and 1,303 clauses, with 13,490 literal
occurrences: sixteen XOR clauses and 1,287 guarded subset clauses.
The search began at 2026-10-11T13:19:53.153060Z and has not stopped.
Epoch 14 was added at 2026-10-11T15:43:52.793777Z, giving 22,232 variables
and 330,981 clauses. All twenty original processes acknowledged it with
their learning retained. The [injection record](injection.json) gives
timing and every bound artifact hash; [exact reconstruction](../rank16/epoch14_reconstruction.json)
authenticates all ordered originals, whose SHA-256 is
`be476c2cdba38581f411e7ba3345355ac797b122e3a1d98accdfe0eadfc60d4b`.
A terminal refutation still requires independent RAM replay and final
formal-scope review.
