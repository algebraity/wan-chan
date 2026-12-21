# Nine-slot grouped-product reduction

The [generic Lean theorem](../../../lean/sl3_F_2/rankone_group_projection_F2/README.md)
proves that nine nonzero AC products have pair-span dimension six and are
all distinct when the opposite B span has dimension three, the cube sum
vanishes, and the AC and BA pair spaces contain Alt3. Distinctness and
binary factor uniqueness are proved internally. No superspace catalogue
or extra distinctness premise is assumed.

The [root audit](parent_audit.json) freshly compiled all nine sources and
an explicit theorem alias from 2026-10-14T21:42:06.341650+00:00 to
2026-10-14T21:42:29.771089+00:00 (23.429334 seconds). Every printed theorem
depends on exactly `propext`, `Classical.choice`, and `Quot.sound`, without
native premises. Source hashes and full compilation output are recorded
by the [reproducer](../../../code/sl3_F_2/verify_rankone_group_projection_parent.py).

No CDCL query was used. The actual eighteen-term-to-nine-slot implication
and complete finite subset/dual cover remain pending, so the full FLAG
weight-four exclusion is not yet formally complete. The production
formula and global rank interval remain unchanged.
