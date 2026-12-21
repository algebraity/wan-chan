# Ordinary binary alternating-three tensor rank is five

The local tensor generating the three-dimensional space of alternating
three-by-three matrices over F2 has ordinary tensor rank exactly **five**.
An arbitrary rank-one-spanned space containing those slices has dimension
at least five, allowing zero and repeated generators. This is a foundation
for the FLAG completion arguments, not a new global sl3 lower bound.

The [analytic result](../../../proofs/sl3_F_2/alternating_three_rank5_F2/README.md)
is now [formalized in Lean](../../../lean/sl3_F_2/alternating_three_rank5_F2/README.md).
Its formal quadratic coefficient map has the alternating space as kernel;
rank-one image fibres contain only a product and its transpose. Eight
kernel chunks check all 4,096 factor cases. There are no native decisions.

The [fresh root compile](parent_audit.json) ran from 2026-10-14T21:00:25.940028+00:00 to
2026-10-14T21:00:28.075596+00:00 (2.135515 seconds). Both the exact rank and
arbitrary-generator floor have precisely propext, Classical.choice and
Quot.sound as their axiom sets. All twelve Lean source hashes matched,
and all twenty-seven coefficients of the five-term upper decomposition
were independently checked. See the [reproducer](../../../code/sl3_F_2/verify_alternating_three_rank5_parent.py).

The full actual FLAG completion bridge and finite superspace coverage
remain separate work. No new production packet was admitted. The global
certified rank remains eighteen through nineteen, and no algebraic-closure
rank bound follows from this binary foundation.
