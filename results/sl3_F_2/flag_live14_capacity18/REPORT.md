# Flag radical-live constraint admission

The certified ordinary rank remains **18–19**. This is an admitted
necessary-condition packet, not a completed rank-18 refutation.

The [analytic proof](../../../proofs/sl3_F_2/minimal_restriction_live18/README.md)
shows that flag weight at least 6 forces both opposite radical-live counts
at least 14 in an at-most-18-term decomposition. Tight flag weight 4 also
forces every slot outside its active set to be live in both opposite
restrictions. No distinctness or original minimality premise is used.

The [complete Lean model](../../../lean/sl3_F_2/flag_live14_capacity18/README.md)
was checked from 2026-10-14T14:27:51.475646+00:00 to 2026-10-14T14:28:10.268253+00:00.
Root's independent parent audit ran from 2026-10-14T14:28:31.565541+00:00 to
2026-10-14T14:28:49.272579+00:00 in 17.707 seconds. Its unconditional actual model
uses exactly the same 124 fully qualified inherited axioms as the lower-18
theorem. Every full DIMACS byte agrees with a separate Python reconstruction.
Detailed evidence is in [parent_admission.json](parent_admission.json).

The [fresh emitter](../../../code/sl3_F_2/flag_live14_capacity18.py) adds
34,785 variables and 84,708 clauses: 82,314 circuit clauses, 126 positive
inactive-13/opposite-live-14 guards and 2,268 tight-slot guards. The complete
seven-stage formula has 587,302 variables and 1,750,702 clauses, SHA256
`24b67d81b03226a32e58d94f48aabd9b9b36ad6c16861fdc772579162f955338`. The packet SHA256 is
`b911b5ae3e98dd49ed42d9ea8f413f69ab6a8af5084a63a7f2edc8a1c6e1eeb2`. See the
[exact packet specification](../../../proofs/sl3_F_2/flag_live14_capacity18/README.md).

The actual D19 circuit-only control ran from 2026-10-14T14:08:38.270571+00:00 to
2026-10-14T14:08:38.432574+00:00 with 37,800 variables and 88,596 clauses. It passed every
clause in 0.153 seconds. All 18-specific guards were omitted from that
control; the universal guards are justified by the complete Lean model.

Root appended the seventh packet at 2026-10-14T14:29:34.999490+00:00. At 2026-10-14T14:44:27.834318+00:00,
both full solver/checker pairs were live at epoch 7 with their original
process identities and the exact audited formula hash. Learned clauses were
retained. See [live_admission_audit.json](live_admission_audit.json) and
[the unrestricted search report](../tensor_cnf_tau/REPORT.md).

The full formal reproducer is
[verify_flag_live14_capacity18_lean_ram.py](../../../code/sl3_F_2/verify_flag_live14_capacity18_lean_ram.py).
The [independent pre-admission audit](../../../code/sl3_F_2/verify_flag_live14_parent.py)
expects the frozen six-entry prefix manifest. Proof histories remain in RAM;
none are written to disk.
