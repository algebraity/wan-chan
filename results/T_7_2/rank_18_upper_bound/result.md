# Ordinary rank of T_7(2) is at most eighteen

The explicit eighteen-term formula for F2[x]/(x^7) has passed the Lean
kernel and independent semantic/source-object review. Its two input
families are independently chosen and each output has seven coefficients.
All 343 multiplication-tensor entries, including truncated zero products,
are proved exactly; the actual quotient product follows for every input.

The [witness and coefficient proof](../../../proofs/T_7_2/rank_18_upper_bound/proof.md),
[Lean theorem](../../../lean/T_7_2/rank_18_upper_bound/Witness.lean),
[ten-source compiler audit](../../../lean/T_7_2/rank_18_upper_bound/verification.json),
[semantic explanation](../../../lean/T_7_2/rank_18_upper_bound/semantics.md),
[independent binding](../../../proofs/T_7_2/rank_18_upper_bound/agent4_formal_binding.json)
and [review](../../../proofs/T_7_2/rank_18_upper_bound/agent4_formal_review.md)
document the accepted upper bound. Only `propext`, `Classical.choice` and
`Quot.sound` occur in its theorem axiom reports.

[Native corroboration](../../../proofs/T_7_2/rank_18_upper_bound/native_verification.json)
also checked all 343 coefficients and all 16,384 ordered input pairs.
The [current reproduction guide](../../../lean/T_7_2/rank_18_upper_bound/reproduce.md)
uses the public checker's `--target` interface and preserves the original
producer's distinct successful record.

This upper construction used no CDCL search: no solver start/stop time,
variables, clauses or refutation is claimed for it. The separate
[seventeen-term search](../rank17/result.md) records those actual events.
No lower bound or exact rank follows from this upper witness alone. See
the [complete summary](../SUMMARY.md) for the current certification scope
and retained primary references.
