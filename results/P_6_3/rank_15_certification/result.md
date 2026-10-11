# P_6(3) has ordinary tensor rank fifteen

**Result: exact rank 15 over F3 for full degree-less-than-six polynomial
multiplication, with all eleven output coefficients.**

The [unconditional Lean theorem](../../../lean/P_6_3/rank_15_certification/Complete.lean)
excludes every ordinary formula of length at most fourteen, allowing arbitrary
independent first/second factors, zero outputs and repeated terms. The
[explicit fifteen-term witness](../../../proofs/P_6_3/rank_15_upper_bound/witness.json)
gives the matching upper bound. All 396 coefficients and all 531,441 ordered
input pairs passed fresh independent upper-witness checks.

The separate one-worker CaDiCaL certificate started at
2026-10-11T12:57:08.423230Z and stopped at 12:59:25.590209Z. Worker 0 returned
inline-RAM-checked UNSAT at epoch seven on 35,122 variables and 162,485 clauses.
The independent replay ran from 12:59:29.469395Z through 13:00:11.025103Z;
solver exit 20 and checker exit 0 authenticated every original clause,
accepted 233,569 derived clauses and checked the empty clause. Proof events
were streamed through an anonymous pipe in RAM and never saved to disk.

The original twenty-worker search has a separately preserved inconclusive
record and an unknown exact stop time. No old process was claimed to have
been resumed. The new worker remained persistent across its seven packets.

The [complete summary](../SUMMARY.md), [machine result](result.json),
[analytic release review](../../../proofs/P_6_3/rank_15_certification/analytic_release_review.md),
[independent finite/literature review](independent_review.md),
[Lean source/object audit](../../../lean/P_6_3/rank_15_certification/release_verification.json),
[exact theorem-type check](../../../lean/P_6_3/rank_15_certification/endpoint_types_verification.json),
[terminal search](../rank14_certification/result.md),
[independent RAM verification](../rank14_certification/independent_ram_verification.json),
and [reproduction instructions](reproduce.md) document the result and its
implementation boundaries. No finite-certificate or external lower-bound
premise remains in the mathematical theorem. Its axiom reports contain only
`propext`, `Classical.choice` and `Quot.sound`.

The [current semantic release audit](../../../lean/P_6_3/rank_15_certification/release_semantics.md)
and [final Agent 1 audit](final_manual_audit.json) distinguish all completed
required checks from the optional full-library replay, which was stopped
and contributes no proof evidence.

README now records three of thirty completed targets. No commit or push was
made. The retained literature still reports its published interval 14–15;
the repository result makes no universal historical-priority claim.
