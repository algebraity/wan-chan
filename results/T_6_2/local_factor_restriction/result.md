# At least eight coupled low-degree terms in every ordinary T6 formula

**Result:** Verified necessary support bound. Every ordinary formula for A=F_2[x]/(x^6), of arbitrary length and with independent first/second factors, contains at least eight terms whose first and second coefficient covectors both have nonzero restrictions to V=span(1,x,x²,x³). Zero and repeated summands are allowed. In binary mask notation, at least eight indices satisfy alpha_s modulo 16≠0 AND beta_s modulo 16≠0.

This is a support lower bound for a projected restricted tensor. It does not determine whether the full algebra has ordinary tensor rank 13 or 14.

The output projection with coordinate rows [45,54,10,40] and invertible input coordinate columns [1,6,3,13] takes the restricted truncated product to native B=F_4[epsilon]/epsilon² multiplication, except for one rank-one correction at the x³,x³ basis pair. Retaining the m terms active in both restricted inputs, appending that correction and applying the explicit inverse input coordinates gives an actual (m+1)-term formula for B. The already certified B lower bound 9 implies m≥8.

| Verification event | UTC timestamp |
|---|---|
| First retained independent exact bridge review | 2026-10-11T01:53:31.865837Z |
| Agent3 public-source kernel check started | 2026-10-11T02:00:02.166874Z |
| Agent3 public-source kernel check finished successfully | 2026-10-11T02:00:15.910430Z |
| Agent1 independent packet/helper verification started | 2026-10-11T02:13:30.084305Z |
| Agent1 independent packet/helper verification finished successfully | 2026-10-11T02:13:52.191811Z |

The analytic derivation was completed before the public-source kernel check; its separate investigation-start timestamp was not retained. The first review checks all 64 coefficient entries, all 256 restricted input pairs, and input-coordinate invertibility. The complete formal proof checks the actual ordinary coefficient formula, deletion of terms inactive in either restricted input, the rank-one correction and coordinate transport, and the previously certified native-B rank bound. Lean 4.34.1 and the pinned mathlib revision d13f23b723b8a846827a245b89c10fc7d3f11612 are recorded in the audit. Only standard axioms propext, Classical.choice and Quot.sound occur.

CaDiCaL variables and clauses for deriving this analytic result: **not applicable**. No CDCL search is used to prove this bound.

The bound is applied as a necessary constraint to the live length 13 search. Its independently approved selected term has alpha_0=32 and is inactive on V, so at least eight of the twelve tail terms have coupled support. The exact packet adds twelve membership flags and 1008 clauses, preserving all normalized ordinary solutions. After both approved packets, the running search has 5997 variables and 21198 clauses; those are search statistics, not evidence for an exact rank 13 or 14 conclusion.

Evidence:

- [Complete support-bound proof](../../../proofs/T_6_2/local_factor_restriction/proof.md), [explicit coordinate certificate](../../../proofs/T_6_2/local_factor_restriction/certificate.json), [read-only exact verifier](../../../proofs/T_6_2/local_factor_restriction/verify.py), and [independent coefficient review](coefficient_bridge_review.json).
- [Actual support theorem in Restriction.lean](../../../lean/T_6_2/local_factor_restriction/Restriction.lean), [complete semantic explanation](../../../lean/T_6_2/local_factor_restriction/semantics.md), and [successful source/object audit](../../../lean/T_6_2/local_factor_restriction/verification.json).
- [Certified native-B rank-nine lower theorem](../../../lean/C_6_2/rank_12_lower_bound/Local.lean), [its semantic proof chain](../../../lean/C_6_2/rank_12_lower_bound/semantics.md), [successful dependency audit](../../../lean/C_6_2/rank_12_lower_bound/verification.json), and [the prior exact-nine result record](../../C_6_2/local_rank_9/RESULT.md).
- [Exact twelve-flag packet proof](../../../proofs/T_6_2/coupled_support_packet/proof.md), [closed packet extension theorem](../../../lean/T_6_2/coupled_support_packet/Link.lean), [packet semantic explanation](../../../lean/T_6_2/coupled_support_packet/semantics.md), [Agent3 packet audit](../../../lean/T_6_2/coupled_support_packet/verification.json), and [Agent1 independent formal audit](../rank13/coupled_packet_formal_verification.json).
