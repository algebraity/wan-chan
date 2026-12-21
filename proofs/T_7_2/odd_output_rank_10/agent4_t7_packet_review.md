# T7 production interface to the exact odd-output release

This additive [T7 packet binding](agent4_t7_packet_binding.json)
authenticates the same 5,005 clauses and unchanged fifteen odd-output OR
flags as the [combined exact-rank release binding](agent4_packet_binding.json).
The combined binding, its [full review](agent4_packet_review.md), original
checker, mathematical certificate and all compiler records remain frozen.
The standalone exact rank ten and full joint T7 equivalence are reviewed
there in complete detail.

The frozen RAM reconstruction implementation accepts packet success
statuses beginning `INDEPENDENT_T7_` and ending `_PASSED`. The combined
exact-rank record has the broader status
`INDEPENDENT_ODD_RANK_TEN_AND_T7_UNION_PACKET_BINDING_PASSED`.
The T7 interface records the precise production status
`INDEPENDENT_T7_ODD_OUTPUT_RANK_TEN_UNION_PACKET_BINDING_PASSED`, and
the explicitly checked top-level certificate-match flag required by the
insertion interface. This changes no mathematical fields, clause order,
allocation, proof premise, auxiliary meaning, earlier assignment or
executable replay protocol.

The [read-only interface checker](verify_t7_packet_binding.py) first
authenticates the exact immutable combined binding and every commitment
it contains. It physically rechecks the clean 167-source Root closure,
requires equality with the previously authenticated complete records,
checks the explicit joint retention and genuine quotient fields, and
independently reconstructs the new clauses through the frozen literal
checker. The original candidate bytes are additionally checked with
`--candidate`. The new artifact map commits the original combined binding
and this additive checker and review. It introduces no broader rank,
formula, solver, replay, insertion or process-acknowledgment claim.

Reproduce with
`python -B proofs/T_7_2/odd_output_rank_10/verify_t7_packet_binding.py`.
The exact same full residual, baseline input-product gates, sixty earlier
small-output flags, all 293 coupling auxiliaries, equality triggers and
fifteen odd-output OR flags are retained on one final assignment.
