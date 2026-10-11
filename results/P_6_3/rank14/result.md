# WAN-CHAN: P_6(3), ordinary rank14 search

**Status: RUNNING.** No SAT or UNSAT conclusion. The search continues without a time limit.

The target is full ordinary polynomial multiplication over F3: degree less
than six inputs produce degree less than eleven outputs. The tensor has
dimensions6×6×11 and coefficient1 exactly when the ordinary integer equality
i+j=k holds. Every degree through ten is retained. The two input families
are independently arbitrary; the fourteen triples may be zero or repeated.
Zero-padding makes this an ordinary rank-at-most-fourteen decision problem.

- Started UTC: 2026-10-11T03:51:08.076932+00:00.
- Stopped UTC: not stopped.
- Latest update UTC: 2026-10-11T05:15:47.950850+00:00.
- Time limit: 0 (zero means unlimited).
- Workers: 20 single-thread CaDiCaL workers, with inline checking on the same threads.
- Current variables: 35010; clauses: 151887.
- Baseline variables:34,554; clauses:147,232; primary indicators:966.
- Baseline CNF SHA-256: `3146a101c1872d9dc1ca9077b5d800b7c870b4b1eed3597c6389c8030b4e5bea`.
- Last recorded cumulative conflicts: 123,419,761.
- Verification state: Inline CaDiCaL LRAT RAM checking enabled; no conclusion yet.

The [controller](../../../code/P_6_3/search.py) runs the same persistent
portfolio across packets. Controls, original input clauses and ordinary
worker statistics remain in `.work/agent1/P_6_3`. Derived clausal proof bytes
and raw failed-checker diagnostics are consumed in RAM and never stored.
Only the recorded portfolio PIDs are owned by this research run.

## Formal baseline and applied constraints

The [complete semantics](../../../lean/P_6_3/encoding_semantics/semantics.md)
and [root compilation audit](base_complete_formal_verification.json) establish
both directions between an arbitrary ordinary rank≤14 formula and the full
ternary circuit. The [emitter audit](../../../code/P_6_3/audit_encoding.py)
checks every ordered clause, gate and fresh variable against that circuit.
The status binds the baseline sources, audit records, controller, encoder and
solver binary with SHA-256 hashes.

- Epoch 1: 0001_projective_normalization.json, 168 clauses, added 2026-10-11T03:51:24.852779+00:00; SHA-256 `e69cb71ae8d48a29bc3ecc86589a803bc4e0528980c315c8c01065de500cd8cd`. [Formal artifact](../../../lean/P_6_3/projective_factor_normalization/Core.lean) [Formal artifact](../../../lean/P_6_3/projective_factor_normalization/Packet.lean) [Formal artifact](../../../lean/P_6_3/projective_factor_normalization/semantics.md) [Formal artifact](../../../lean/P_6_3/projective_factor_normalization/verification.json) [Formal artifact](../../../lean/P_6_3/projective_factor_normalization/emitter_audit.json) [Formal artifact](../../../results/P_6_3/rank14/base_complete_formal_verification.json)
- Epoch 2: 0002_four_evaluation_shape.json, 1406 clauses, added 2026-10-11T04:01:04.584554+00:00; SHA-256 `225b0fbac0e405c321807cc18043eb51847f76218dc93a7702bce582fc61d900`. [Formal artifact](../../../lean/P_6_3/four_evaluation_product_normalization/Exchange.lean) [Formal artifact](../../../lean/P_6_3/four_evaluation_product_normalization/Prefix.lean) [Formal artifact](../../../lean/P_6_3/four_evaluation_product_normalization/Sorting.lean) [Formal artifact](../../../lean/P_6_3/four_evaluation_product_normalization/Shape.lean) [Formal artifact](../../../lean/P_6_3/four_evaluation_product_normalization/Middle.lean) [Formal artifact](../../../lean/P_6_3/four_evaluation_product_normalization/Packet.lean) [Formal artifact](../../../lean/P_6_3/four_evaluation_product_normalization/Complete.lean) [Formal artifact](../../../lean/P_6_3/four_evaluation_product_normalization/semantics.md) [Formal artifact](../../../lean/P_6_3/four_evaluation_product_normalization/verification.json) [Formal artifact](../../../lean/P_6_3/four_evaluation_product_normalization/emitter_audit.json) [Formal artifact](../../../results/P_6_3/rank14/four_evaluation_formal_verification.json) [Formal artifact](../../../results/P_6_3/rank14/four_evaluation_complete_verification.json)
- Epoch 3: 0003_tail_sorting.json, 1521 clauses, added 2026-10-11T04:07:30.457463+00:00; SHA-256 `8a61c6929059b497b13b66e467f8ed4712479b1a45bdb62d5fb01492e57189ab`. [Formal artifact](../../../lean/P_6_3/tail_sorting/Shape.lean) [Formal artifact](../../../lean/P_6_3/tail_sorting/Gates.lean) [Formal artifact](../../../lean/P_6_3/tail_sorting/Comparison.lean) [Formal artifact](../../../lean/P_6_3/tail_sorting/Packet.lean) [Formal artifact](../../../lean/P_6_3/tail_sorting/semantics.md) [Formal artifact](../../../lean/P_6_3/tail_sorting/verification.json) [Formal artifact](../../../lean/P_6_3/tail_sorting/emitter_audit.json) [Formal artifact](../../../results/P_6_3/rank14/tail_sorting_formal_verification.json)
- Epoch 4: 0004_monomial_input_tail_support.json, 1140 clauses, added 2026-10-11T04:18:54.552807+00:00; SHA-256 `6bdaf8f846da52b0d030bd37c94557dd553e8c294cb4898b38807ff9d2d21cf2`. [Formal artifact](../../../lean/P_6_3/compact_support_averaging_lower_bound/Support.lean) [Formal artifact](../../../lean/P_6_3/compact_support_averaging_lower_bound/Averaging.lean) [Formal artifact](../../../lean/P_6_3/monomial_input_tail_support/Packet.lean) [Formal artifact](../../../lean/P_6_3/monomial_input_tail_support/Complete.lean) [Formal artifact](../../../lean/P_6_3/monomial_input_tail_support/semantics.md) [Formal artifact](../../../lean/P_6_3/monomial_input_tail_support/verification.json) [Formal artifact](../../../lean/P_6_3/monomial_input_tail_support/emitter_audit.json) [Formal artifact](../../../results/P_6_3/rank14/monomial_input_tail_support_formal_verification.json)
- Epoch 5: 0005_endpoint_plane_tail_support.json, 420 clauses, added 2026-10-11T04:41:27.590030+00:00; SHA-256 `ccba1b70e9b6f3311b632d114d964e8949cee53c6ceb755877ab33e358c4429f`. [Formal artifact](../../../lean/P_6_3/compact_support_averaging_lower_bound/Support.lean) [Formal artifact](../../../lean/P_6_3/compact_support_averaging_lower_bound/Averaging.lean) [Formal artifact](../../../lean/P_6_3/monomial_input_tail_support/Packet.lean) [Formal artifact](../../../lean/P_6_3/monomial_input_tail_support/Complete.lean) [Formal artifact](../../../lean/P_6_3/endpoint_plane_tail_support/Packet.lean) [Formal artifact](../../../lean/P_6_3/endpoint_plane_tail_support/Complete.lean) [Formal artifact](../../../lean/P_6_3/endpoint_plane_tail_support/semantics.md) [Formal artifact](../../../lean/P_6_3/endpoint_plane_tail_support/verification.json) [Formal artifact](../../../lean/P_6_3/endpoint_plane_tail_support/emitter_audit.json) [Formal artifact](../../../results/P_6_3/rank14/endpoint_plane_tail_support_formal_verification.json)

Every additional packet requires its own analytic proof, Lean verification,
semantic explanation and Agent1 review. Artifact approval flags alone are
insufficient. The Boolean clauses and the existence of a new complete circuit
model must match the mathematics, including any previous normalizations.

The [fifteen-term construction](../../../proofs/P_6_3/rank_15_upper_bound/proof.md),
its [Lean proof](../../../lean/P_6_3/rank_15_upper_bound/semantics.md), and the
[upper-bound record](../rank_15_upper_bound/result.md) establish rank≤15.
The [literature interval](../published_interval/result.md) is14–15, but an
outside lower-bound assertion is not a trusted premise in this pipeline.
Candidate analytic results awaiting complete Lean approval are not applied.

SAT witnesses are independently checked against every CNF clause, all396
tensor coefficients and all531,441 ordered input pairs. UNSAT conclusions
require a separate RAM-only RUP replay in addition to inline CaDiCaL checking.
Lean proves the mathematical and Boolean interfaces; executable variable
numbering, compilers, solver and independent checker are separately reviewed
implementation boundaries. A final summary will identify precisely which
parts have Lean proof terms and which use external checked certificates.

The preceding targets are separately certified in the
[C_6_2 summary](../../C_6_2/SUMMARY.md) and
[T_6_2 summary](../../T_6_2/SUMMARY.md). README.md is unchanged; agents do not
commit or push.
