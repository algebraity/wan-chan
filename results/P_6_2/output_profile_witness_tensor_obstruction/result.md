# The saved support profile has no exact tensor realization

**Status: LEAN_VERIFIED_PROFILE_EXCLUSION.** This is a statement about
the specified support counts, not a global tensor-rank lower bound.

The [saved thirteen-row profile](../output_profile/profile_columns.json)
has tail support counts four, three and three at actual covectors 48, 88
and 104. Six explicit invertible contraction minors show that these
counts force the first prefix output to evaluate to one at each covector.
The third covector is the sum of the first two, so its evaluation must
instead be zero. Consequently no exact formula with the three-evaluation
output identity has these three support counts. The result holds for
every tail ordering and every choice of the other prefix outputs.

The [analytic proof](../../../proofs/P_6_2/output_profile_witness_tensor_obstruction/proof.md),
[actual minor certificate](../../../proofs/P_6_2/output_profile_witness_tensor_obstruction/certificate.json),
[finite Lean identities](../../../lean/P_6_2/output_profile_witness_tensor_obstruction/Finite.lean),
[generic contraction argument](../../../lean/P_6_2/output_profile_witness_tensor_obstruction/Support.lean),
[complete exclusion theorem](../../../lean/P_6_2/output_profile_witness_tensor_obstruction/Complete.lean),
[semantic explanation](../../../lean/P_6_2/output_profile_witness_tensor_obstruction/semantics.md),
[87-module formal audit](../../../lean/P_6_2/output_profile_witness_tensor_obstruction/verification.json),
[independent compilation](../prefix_conditional_output_support/formal_verification.json),
[independent finite review](../../../proofs/P_6_2/output_profile_witness_tensor_obstruction/agent4_review.md),
and [formal binding](../../../proofs/P_6_2/output_profile_witness_tensor_obstruction/agent4_formal_binding.md)
connect the actual coefficient coordinates, inverse matrices, support
counts and field formula. The independent compilation ran from
2026-10-11T15:39:50.717332Z to 2026-10-11T15:40:10.382668Z and covers the
122-module union with the matching incremental support packet. All
printed dependencies are standard logical axioms.

This analytic exclusion uses no CDCL premise, output-code census,
tail-input sorting, prefix-product avoidance or Hankel factor gauge. It
therefore strengthens the scope of the separate
[restricted branch refutation](../fixed_output_profile/result.md), while
leaving that historical refutation and its RAM verification records
unchanged. The necessary-profile SAT witness also remains valid: support
bounds alone do not impose these prefix-dependent conditions.
