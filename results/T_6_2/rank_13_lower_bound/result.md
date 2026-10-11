# Independently checked ordinary lower bound 13 for T_6(2)

**Result:** multiplication in F2[x]/(x^6) has ordinary tensor rank at least 13. **Verification: Lean approved and freshly checked by root.** This rules out algorithms of length below 13. The [rank-13 CDCL search](../rank13/result.md) is ongoing; this result does not rule out length 13 or establish exact rank.

The formula uses arbitrary independent first covectors, second covectors, and actual output vectors in the increasing monomial basis. The closed theorem TanukiT62.KerA2.ker_a2_support_at_least_thirteen proves that every exact full T6 formula, of arbitrary length, has at least 13 first factors active on ker(a2)=span(1,x,x^3,x^4,x^5). This support count is at most the total formula length. Therefore TanukiT62.KerA2Exclusions.ordinary_length_at_least_thirteen proves the global ordinary lower bound.

The exact scope is a support theorem for full multiplication formulas. It does not claim a standalone kernel-proved lower bound for every restricted-only 5-by-6-by-6 formula. Zero, repeated, and dependent factors are counted without an extra nonzero convention; no symmetric-decomposition assumption is used.

## Proof and verification

The proof uses explicit contraction minors and the [unconditional square-zero pencil bound](../../../proofs/T_6_2/square_zero_pencil_bound/proof.md), a seven-plane support count giving 11, and 48 actual ordinary transports with strict support induction giving 12 and then 13. The complete analytical explanations are the [support proof](../../../proofs/T_6_2/ker_a2_lower_bound/proof.md) and [global lower-bound/exclusion proof](../../../proofs/T_6_2/ker_a2_exclusion_packet/proof.md).

The actual theorems are in [Induction.lean](../../../lean/T_6_2/ker_a2_lower_bound/Induction.lean) and [Exclusions.lean](../../../lean/T_6_2/ker_a2_exclusion_packet/Exclusions.lean). Their [support semantics](../../../lean/T_6_2/ker_a2_lower_bound/semantics.md), [support audit](../../../lean/T_6_2/ker_a2_lower_bound/verification.json), [exclusion semantics](../../../lean/T_6_2/ker_a2_exclusion_packet/semantics.md), and [exclusion audit](../../../lean/T_6_2/ker_a2_exclusion_packet/verification.json) explain the full field/tensor correspondence and retain source/object bindings. The genuine quotient and arbitrary-functional correspondence are the checked encoding semantics, not a presumed bit-tensor interpretation.

Root freshly compiled all eight lower-bound/exclusion sources with Lean 4.34.1 and pinned mathlib revision d13f23b723b8a846827a245b89c10fc7d3f11612. Every check succeeded with unchanged source bytes and only standard propext, Classical.choice, and Quot.sound. The [root audit](../rank13/ker_a2_packet_formal_verification.json) records the commands, timestamps, hashes, output, and reused checked dependencies. No external reported lower bound or external certificate generator is a trusted premise.

## Timing and CDCL fields

The exact initial analytic derivation start was not separately recorded. Agent 3's successful public checks and their timestamps are retained in the linked audits. Root's fresh verification began at 2026-10-11T02:50:43.324268 UTC and finished successfully at 2026-10-11T02:54:54.263777 UTC. The independent manual review completion and record creation timestamps are in [result.json](result.json).

CDCL search start/stop, variables, and clauses are **not applicable** to this analytic/kernel lower-bound proof. The associated live rank-13 search, including its separately published necessary exclusion packet, is tracked in its own result record. It has no SAT or UNSAT conclusion asserted here.

## Literature and remaining interval

The reviewed [primary-literature interval](../literature_bounds/result.md) is 13–14. Wang's author preprint and authenticated MIT-licensed certificate supplied research input; [the reference note](../../../references/T_6_2/wang_2026/notes.md) records the provenance. The lower endpoint is now independently established in this repository by the complete argument above. The separately [checked explicit upper bound 14](../rank_14_upper_bound/result.md) remains valid. Together these give the current independently verified ordinary interval 13–14, with exact rank still unresolved.
