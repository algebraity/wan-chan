# Certified ordinary tensor rank 14 of T_6(2)

Multiplication in F2[x]/(x^6) has **ordinary tensor rank exactly 14**.
The [complete summary](../SUMMARY.md) explains the target, every applied
constraint, the witness, references, verification and implementation boundaries.

The continuous twenty-worker rank-13 search began at
2026-10-11T01:41:27.293845 UTC, returned inline-checked UNSAT at
2026-10-11T03:16:02.067882 UTC, and finished at
2026-10-11T03:16:10.021904 UTC. Its eight-packet CNF has 11,028 variables
and 207,651 clauses. A separate unlimited replay ran from
2026-10-11T03:18:35.614704 to 2026-10-11T03:20:11.749581 UTC and passed
the independent RAM-only RUP checker: 207,651 authentic originals,
719,681 checked derived clauses, and a checked empty clause.

The [replay record](../rank13/independent_ram_verification.json),
[terminal search](../rank13/status.json),
[machine result](result.json), and
[final manual audit](../rank13/final_manual_audit.json) retain the evidence.
The final exact CNF SHA-256 is
`7e4a01ea368fbbe65117afb512ee105d3046b3529cb2ce73966c7b53f754946e`.
No derived proof bytes were written to disk.

The [proof](../../../proofs/T_6_2/rank_14_certification/proof.md) combines
the externally checked lower bound with the
[Lean-checked fourteen-term witness](../../../lean/T_6_2/rank_14_upper_bound/semantics.md).
All eight mathematical/Boolean packet proofs are checked in Lean.
The [final Lean bridge](../../../lean/T_6_2/rank_14_certification/Bridge.lean)
has the explicit external `NoThirteen` hypothesis, as explained in its
[semantics](../../../lean/T_6_2/rank_14_certification/semantics.md).
No unconditional Lean proof term for the external refutation is claimed.

The [reproduction guide](../rank13/reproduce.md) regenerates the exact
original clauses and streams a fresh proof to the independent checker.
The failed first replay and earlier import failures remain available as
historical provenance and are not verification evidence. Later candidate
constraints and sampled catalogs do not enter the result. Agents made no
commit or push, and README.md is unchanged.
