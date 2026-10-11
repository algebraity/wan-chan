# WAN-CHAN: T_6(2), ordinary rank13 search

**Status: UNSAT_VERIFIED.** The strengthened thirteen-slot CNF was refuted by the inline RAM checker. Independent replay and complete manual certification are required before publishing the final exact-rank claim.

Independent replay and manual certification have now passed. See the
[certified ordinary rank-14 result](../rank_14_certification/result.md) and
[complete summary](../SUMMARY.md). The status above records the original
portfolio's inline verification separately from that final certification.

The target is the genuine algebra F2[x]/(x^6), in basis 1,x,...,x^5.
T[i,j,k] is one exactly when i+j=k; products of degree at least six vanish.
The thirteen independent first/second/output triples may be zero or repeated,
so the base problem covers every ordinary rank-at-most-thirteen formula.

- Started UTC: 2026-10-11T01:41:27.293845+00:00.
- Stopped UTC: 2026-10-11T03:16:10.021904+00:00.
- Latest update UTC: 2026-10-11T03:16:02.067882+00:00.
- Time limit: 0 (zero means unlimited).
- Workers: 20 single-thread CaDiCaL workers; inline RAM checking uses those same threads.
- Current variables: 11028; current clauses: 207651.
- Base variables: 5,886; base clauses: 19,764.
- Base CNF SHA-256: `26b384997fb39f3b68971238fa7b98fc1e7f7bd28615f7b95204e214219d46d8`.
- Last recorded cumulative conflicts: 284,738,040.
- Verification state: CaDiCaL inline LRAT checker accepted global empty clause in RAM.

The original portfolio remains persistent across packets. Its live controller
was launched from a scratch copy of the public
[search adapter](../../../code/T_6_2/search.py); the only differences are the
repository-root calculation and default status destination. This recorder
publishes that live status. Controls and worker logs remain in
`.work/agent1/T_6_2`; no clausal proof bytes are written to disk.

## Applied constraints

- Epoch 1: 0001_normalization.json, 426 clauses, added 2026-10-11T02:02:25.326320+00:00; SHA-256 `abd88d1807e41f661f28beb9906608aa822a040015fe366f3d62bf0ade4f523c`. [Formal artifact](../../../lean/T_6_2/unit_first_form_normalization/Unit.lean) [Formal artifact](../../../lean/T_6_2/unit_first_form_normalization/TailSorting.lean) [Formal artifact](../../../lean/T_6_2/unit_first_form_normalization/Normalization.lean) [Formal artifact](../../../lean/T_6_2/unit_first_form_normalization/semantics.md) [Formal artifact](../../../lean/C_6_2/encoding_semantics/Gates.lean) [Formal artifact](../../../lean/C_6_2/summand_sorting/Comparator.lean)
- Epoch 2: 0002_coupled_support.json, 1008 clauses, added 2026-10-11T02:14:13.437087+00:00; SHA-256 `521607afcc311058bb0077ad6425de7dc47261715df7549c5d8cf3cdd8bca757`. [Formal artifact](../../../lean/T_6_2/local_factor_restriction/Restriction.lean) [Formal artifact](../../../lean/T_6_2/local_factor_restriction/semantics.md) [Formal artifact](../../../lean/T_6_2/local_factor_restriction/SubsetCardinality.lean) [Formal artifact](../../../lean/T_6_2/coupled_support_packet/Clauses.lean) [Formal artifact](../../../lean/T_6_2/coupled_support_packet/TailCardinality.lean) [Formal artifact](../../../lean/T_6_2/coupled_support_packet/Link.lean) [Formal artifact](../../../lean/T_6_2/coupled_support_packet/semantics.md) [Formal artifact](../../../lean/T_6_2/unit_first_form_normalization/Normalization.lean) [Formal artifact](../../../results/T_6_2/rank13/coupled_packet_formal_verification.json)
- Epoch 3: 0003_monomial_weights.json, 7140 clauses, added 2026-10-11T02:20:37.248865+00:00; SHA-256 `6b46ce047edb35e5a6f83857ef3cab8907f692267f1bda3cd3ae63ebf3cf71b7`. [Formal artifact](../../../lean/T_6_2/monomial_slot_weights/Weights.lean) [Formal artifact](../../../lean/T_6_2/monomial_slot_weights/Clauses.lean) [Formal artifact](../../../lean/T_6_2/monomial_slot_weights/semantics.md) [Formal artifact](../../../lean/T_6_2/local_factor_restriction/SubsetCardinality.lean) [Formal artifact](../../../lean/T_6_2/unit_first_form_normalization/Unit.lean) [Formal artifact](../../../results/T_6_2/rank13/monomial_packet_formal_verification.json)
- Epoch 4: 0004_canonical_socle_normalization.json, 23 clauses, added 2026-10-11T02:30:05.291592+00:00; SHA-256 `13bb073120190fa060e3cd41d12f5e7901acf7d94c9dce27e9480a68d3fc3849`. [Formal artifact](../../../lean/T_6_2/canonical_socle_normalization/Core.lean) [Formal artifact](../../../lean/T_6_2/canonical_socle_normalization/TailPreserving.lean) [Formal artifact](../../../lean/T_6_2/canonical_socle_normalization/Packet.lean) [Formal artifact](../../../lean/T_6_2/canonical_socle_normalization/semantics.md) [Formal artifact](../../../results/T_6_2/rank13/canonical_socle_formal_verification.json)
- Epoch 5: 0005_ker_a2_exclusions.json, 195 clauses, added 2026-10-11T02:55:32.650186+00:00; SHA-256 `ed0881e98287c3b2a13ea7875febaad5cc5f888331757074b361579142e4d843`. [Formal artifact](../../../lean/T_6_2/square_zero_pencil_bound/Pencil.lean) [Formal artifact](../../../lean/T_6_2/square_zero_pencil_bound/semantics.md) [Formal artifact](../../../lean/T_6_2/ker_a2_lower_bound/Support.lean) [Formal artifact](../../../lean/T_6_2/ker_a2_lower_bound/NativeBase.lean) [Formal artifact](../../../lean/T_6_2/ker_a2_lower_bound/BaseLower.lean) [Formal artifact](../../../lean/T_6_2/ker_a2_lower_bound/Transport.lean) [Formal artifact](../../../lean/T_6_2/ker_a2_lower_bound/Rows.lean) [Formal artifact](../../../lean/T_6_2/ker_a2_lower_bound/Induction.lean) [Formal artifact](../../../lean/T_6_2/ker_a2_lower_bound/semantics.md) [Formal artifact](../../../lean/T_6_2/ker_a2_exclusion_packet/Exclusions.lean) [Formal artifact](../../../lean/T_6_2/ker_a2_exclusion_packet/semantics.md) [Formal artifact](../../../results/T_6_2/rank13/ker_a2_packet_formal_verification.json)
- Epoch 6: 0006_tail_subspace_pairs.json, 330 clauses, added 2026-10-11T03:06:24.165750+00:00; SHA-256 `d3b203f42ae454aa77455c4f5cedf9cb23b8c7f379ff311cfa1a0622e997ab25`. [Formal artifact](../../../lean/T_6_2/tail_subspace_pair_clauses/Pairs.lean) [Formal artifact](../../../lean/T_6_2/tail_subspace_pair_clauses/semantics.md) [Formal artifact](../../../lean/T_6_2/tail_subspace_pair_clauses/verification.json) [Formal artifact](../../../lean/T_6_2/ker_a2_lower_bound/Induction.lean) [Formal artifact](../../../lean/T_6_2/canonical_socle_normalization/semantics.md) [Formal artifact](../../../results/T_6_2/rank13/tail_pairs_formal_verification.json)
- Epoch 7: 0007_bilateral_socle_normalization.json, 28 clauses, added 2026-10-11T03:09:22.310054+00:00; SHA-256 `eb1fb948ce727df8cf33a1ecdd33481d708b8e553c0722540326e24ee952130d`. [Formal artifact](../../../lean/T_6_2/bilateral_socle_normalization/Core.lean) [Formal artifact](../../../lean/T_6_2/bilateral_socle_normalization/Sorting.lean) [Formal artifact](../../../lean/T_6_2/bilateral_socle_normalization/Existence.lean) [Formal artifact](../../../lean/T_6_2/bilateral_socle_normalization/Packet.lean) [Formal artifact](../../../lean/T_6_2/bilateral_socle_normalization/semantics.md) [Formal artifact](../../../lean/T_6_2/bilateral_socle_normalization/verification.json) [Formal artifact](../../../lean/T_6_2/bilateral_socle_normalization/generator_review.json) [Formal artifact](../../../results/T_6_2/rank13/bilateral_socle_formal_verification.json)
- Epoch 8: 0008_all_nonzero_contraction_weights.json, 178737 clauses, added 2026-10-11T03:13:59.587727+00:00; SHA-256 `ac71b4176aeb95f172e88f770fef311a754ed93a8abd43037ab6b222385d0d8b`. [Formal artifact](../../../lean/T_6_2/all_nonzero_contraction_weights/Data.lean) [Formal artifact](../../../lean/T_6_2/all_nonzero_contraction_weights/Minors.lean) [Formal artifact](../../../lean/T_6_2/all_nonzero_contraction_weights/Weights.lean) [Formal artifact](../../../lean/T_6_2/all_nonzero_contraction_weights/semantics.md) [Formal artifact](../../../lean/T_6_2/all_nonzero_contraction_weights/verification.json) [Formal artifact](../../../lean/T_6_2/all_nonzero_contraction_packet/Evaluation.lean) [Formal artifact](../../../lean/T_6_2/all_nonzero_contraction_packet/SelectedXor.lean) [Formal artifact](../../../lean/T_6_2/all_nonzero_contraction_packet/Packet.lean) [Formal artifact](../../../lean/T_6_2/all_nonzero_contraction_packet/semantics.md) [Formal artifact](../../../lean/T_6_2/all_nonzero_contraction_packet/verification.json) [Formal artifact](../../../lean/T_6_2/all_nonzero_contraction_packet/generator_review.json) [Formal artifact](../../../lean/C_6_2/encoding_semantics/Gates.lean) [Formal artifact](../../../lean/C_6_2/encoding_semantics/Parity.lean) [Formal artifact](../../../results/T_6_2/rank13/all_nonzero_contraction_formal_verification.json)

Necessary constraints and existence normalizations have distinct scopes.
Each packet is used only after its full Lean/semantic approval and Agent1
review. [Packet generators](../../../code/T_6_2/constraints.py) retain exact
numeric allocation; approval metadata alone does not prove soundness.

The [genuine quotient semantics](../../../lean/T_6_2/encoding_semantics/semantics.md)
and [first-input contraction semantics](../../../lean/T_6_2/contraction_rank_constraints/semantics.md)
are independently checked. The
[fourteen-term construction](../../../proofs/T_6_2/rank_14_upper_bound/proof.md)
and its [Lean proof](../../../lean/T_6_2/rank_14_upper_bound/semantics.md)
give a verified upper bound; they do not exclude thirteen terms.
The [closed support proof](../../../lean/T_6_2/ker_a2_lower_bound/semantics.md)
and [global length theorem](../../../lean/T_6_2/ker_a2_exclusion_packet/semantics.md)
independently establish the ordinary lower bound thirteen. Its complete
[fresh root audit](ker_a2_packet_formal_verification.json) recompiled all eight
new proof sources. The literature assertion is not a trusted proof premise.

Independent source compilation is available through
[verify_formalizations.py](../../../code/T_6_2/verify_formalizations.py).
The [reproduction guide](reproduce.md) covers fresh Lean checking, exact
packet reconstruction, a separate solver run and independent RAM replay.
Executable clause numbering, compiler and OS remain implementation trust
boundaries; Lean checks the mathematical object and packet statements.
SAT models are checked against all clauses, all 216 coefficients, and all 4,096
ordered inputs. Every worker checks UNSAT steps and the global empty clause
in CaDiCaL RAM. A final independent RAM replay must be recorded separately.

The C_6_2 result is separately certified in
[its summary](../../C_6_2/SUMMARY.md). README.md is unchanged; agents do not
commit or push.
