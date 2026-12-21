# Every nonzero one-row Alt3 projection has rank two

The [Lean package](../../../lean/sl3_F_2/alternating_three_projection_rank2_F2/README.md)
proves a lower bound of two for all seven nonzero binary row maps, and an
explicit two-term decomposition for the canonical projection. This is a
local foundation for the FLAG argument.

The [fresh root audit](parent_audit.json) passed from
2026-10-14T21:34:59.681809+00:00 to 2026-10-14T21:35:01.751809+00:00
(2.069959 seconds). Its two theorem aliases depend on exactly `propext`,
`Classical.choice`, and `Quot.sound`. The source hash matched, and all nine
canonical upper coefficients were checked independently. The
[reproducer](../../../code/sl3_F_2/verify_alt_three_projection_rank2_parent.py)
records those checks.

No CDCL query was used. The actual full FLAG implication remains pending;
this result changes neither the global sl3 rank interval nor production
constraints.
