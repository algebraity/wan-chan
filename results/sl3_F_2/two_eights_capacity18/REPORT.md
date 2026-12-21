# Two-eights constraint admission

The certified ordinary rank remains18–19. This is a necessary-condition
admission, not a completed rank18 refutation or decomposition.

The [analytic implication](../../../proofs/sl3_F_2/regular_two_eights18/README.md)
says that in an at-most18-term actual decomposition, a factor family with
13 live terms and two weight-eight points on a special radical plane forces
both opposite families to have14 live terms and all point weights at least9.
Together with the old13/8 floors, it gives144 positive live14 guards and432
positive point9 guards. Zero and repeated factors are permitted.

The [complete Lean model](../../../lean/sl3_F_2/two_eights_capacity18/README.md)
was verified from 2026-10-14T13:52:45.994528+00:00 to 2026-10-14T13:53:02.741800+00:00. Root's independent
parent audit ran from 2026-10-14T13:58:24.588585+00:00 to 2026-10-14T13:58:42.051099+00:00 in
17.462 seconds. It recompiled the unconditional model, compared
exactly the same124 fully qualified axioms with the existing lower18 theorem,
and compared every full DIMACS byte with a separate Python rebuild. No new
axiom was introduced. See [parent_admission.json](parent_admission.json).

The [emitter](../../../code/sl3_F_2/two_eights_capacity18.py) adds16,824 variables
and39,840 clauses. With the five previous stages, the complete formula has
552,517 variables and1,665,994 clauses, SHA256
`1b78686d1e69e6eecfb7a18fd1a56b3db6e773a20ebb5fb7dc6c6b9f478c5c73`. The packet SHA256 is
`afbe370193645c6238e4598a3897890a2ef7691acdd3d56cbfde22dadcb31dfc`.

The actual D19 circuit control ran from 2026-10-14T13:21:09.357745+00:00 to
2026-10-14T13:21:09.502163+00:00 with18,480 variables and43,008 clauses.
It passed all clauses in0.103 seconds. This tests the circuits on the known19
witness; the new universal implication has at-most18 scope.

Root appended the sixth manifest entry at 2026-10-14T13:59:21.513119+00:00. At 2026-10-14T14:03:08.282230+00:00,
both seed5 and seed6 were live at epoch6 with their original controller,
solver and checker PIDs and the audited formula hash. Their learned clauses
remain available. See [live_admission_audit.json](live_admission_audit.json)
and [the full search report](../tensor_cnf_tau/REPORT.md).

Proof histories remain in anonymous RAM streams and retained memfds.
The pre-admission recipe is
[verify_two_eights_parent.py](../../../code/sl3_F_2/verify_two_eights_parent.py)
and expects the frozen five-entry manifest. The complete formal reproducer is
[verify_two_eights_capacity18_lean_ram.py](../../../code/sl3_F_2/verify_two_eights_capacity18_lean_ram.py).
