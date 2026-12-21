# Matrix-span floors for projected Alt3

The [Lean result](../../../lean/sl3_F_2/alternating_three_projection_span_floors_F2/README.md)
applies before tensor slice coefficients are selected. Every two-row image
of a rank-one generated space containing Alt3 has dimension at least four.
Every nonzero one-row image of an arbitrary space containing Alt3 has
dimension at least two. These cover all 42 independent two-row maps and
all seven nonzero one-row maps over F2.

The [fresh root audit](parent_audit.json) recompiled all three new Lean
sources in a separate RAM module tree and checked explicit theorem aliases.
It passed from 2026-10-14T21:40:51.886889+00:00 to
2026-10-14T21:41:42.303030+00:00 (50.416086 seconds). Every checked theorem
has exactly `propext`, `Classical.choice`, and `Quot.sound` as axioms, with
no native premise. The
[reproducer](../../../code/sl3_F_2/verify_alt_three_projection_span_parent.py)
records source pins and compilation output.

No CDCL query was used. The actual full FLAG implication remains pending;
the global sl3 rank interval and production constraints are unchanged.
