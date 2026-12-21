# Middle-ten necessary-completion query package reviewed

The [frozen query specification](../../../proofs/sl3_F_2/flag_minimal_live13_ten_completion_query18/README.md)
encodes the actual 196-coefficient FLAG restriction and necessary scalar
completion conditions for each of the sixty-four first codes in ten
actual symmetry orbits. All 182 opposite factor bits and six common-line
bits remain free. Each actual query has 3,209–3,503 variables and
11,371–12,547 clauses. No full eighteen-term algorithm is asserted by a
positive model of this relaxation.

The [independent review](../../../proofs/sl3_F_2/flag_minimal_live13_ten_completion_query18/INDEPENDENT_REVIEW.md)
and [root replay](parent_audit.json) passed. Root replay ran from
22:31:18.360149 to 22:31:43.195943 UTC on 14 October 2026 (24.835664 seconds).
It checked all sixty-four exact formulas, 1,024 counter records,
1,277,952 prefix-threshold truth assignments and the affine common-line
action used by the actual ten-orbit cover. Reproduce with the
[parent auditor](../../../code/sl3_F_2/verify_flag_ten_completion_parent.py).

All sixty-four synthetic controls enforce every completion guard. The
two genuine actual C13 controls explicitly disable completion-only guards;
they validate the coefficient target and gadgets and are not full-guard
SAT results. The sharp bare restriction rank thirteen remains preserved.

No query result is claimed by this package audit. Any bounded RAM batch,
its strict negative replay, Lean encoder/proof replay and full case-cover
composition are separate. The global rank interval remains 18–19.
