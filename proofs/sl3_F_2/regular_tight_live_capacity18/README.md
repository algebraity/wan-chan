# Admitted regular and semisimple tight radical-live guards

This packet was admitted at 2026-10-14T16:41:38.717022+00:00 after full
Lean semantics and an independent parent audit passed. The certified
ordinary rank remains 18–19. It is based on the [reviewed generic strict proof](../regular_tight_live18/README.md)
and the frozen 210 sorted actual direction records.

For 182 non-special rank-six directions, the radical has dimension 2 and
restriction rank at least 8. A tight first weight 6 forces both opposite
radical-live counts at least 9. For 28 semisimple rank-four directions, the
radical has dimension 4 and restriction rank at least 12. Tight weight 4
forces both opposite live counts at least 13. Both results hold through
19 terms because 19 < rho + 2d = 20. Zero and repeated factors are allowed.

The actual point floor gives weight at least d. Consequently the positive
guard `weight_A(x) >= d+1 OR live_B(radical x) >= rho+1` holds in every
actual decomposition. A canonical Boolean model sets every counter to its
intended count. No counter output occurs negatively.

The [emitter](../../../code/sl3_F_2/regular_tight_live_capacity18.py) traverses
mode 0..2, then the merged sorted 210 records. Each slot evaluates x first,
then its 2 or 4 basis rows, and folds those rows with OR gates. After all
slots come the active threshold d+1 and the radical-live threshold rho+1.
All 1,260 guards follow all circuits, ordered by mode, record and opposite
mode. No previous auxiliary literal is reused.

The packet starts at 587,302 and adds 243,744 variables and 647,292 clauses,
including 646,032 circuit clauses. The admitted full formula has 831,046
variables and 2,397,994 clauses, SHA256 `ce8ffb8e49c706c2761e49207ec620e4f19afce445bb5a399f25eccba5da11a2`.
Packet SHA256: `9b8ed244cc813cdd737e6e8e53b100cbb0c07142929d60fba906d7f045a25d5b`. The
[preparation audit](../../../.work/sl3_F_2/regular_tight_live_preparation.json)
pins every source.

The genuine D19 control includes all 1,260 guards. It ran from
2026-10-14T14:40:27.526578+00:00 to 2026-10-14T14:40:28.481528+00:00 with 259,881 variables and
687,918 clauses. All clauses passed SAT model verification in 0.915 seconds.
The [full Lean model](../../../lean/sl3_F_2/regular_tight_live_capacity18/README.md)
and [independent parent admission](../../../results/sl3_F_2/regular_tight_live_capacity18/parent_admission.json)
passed with exactly the same 124 inherited axioms as lower18.
The [result report](../../../results/sl3_F_2/regular_tight_live_capacity18/REPORT.md)
records actual verification times and production uptake.
