# Fresh point-pair and individual plane-live constraints

The new conditions are necessary for every ordinary decomposition of the actual
trace tensor with at most19 terms, allowing zero and repeated factors:

- At each of49 rank-four directions, either member of every mode pair has
  weight at least5. See [the rank-four proof](../cross_mode_rank4_pairs19/README.md).
- At each of206 regular directions, either member of every mode pair has
  weight at least7. See [the common-radical proof](../centralizer_tight_clusters18/README.md).
- Every mode has at least11 live factors on each of the eight special regular
  centralizer planes. See [the plane proof](../plane65_capacity11_19/README.md).

These statements give147 binary threshold5 clauses,618 binary threshold7
clauses and24 positive live11 units. They do not themselves exclude18 terms.

The [emitter](../../../code/sl3_F_2/point_plane11_capacity18.py) starts at the
admitted formula's variable373,837. It generates765 fresh evaluation and whole
threshold-row tables, using the already checked limits8/10. It then emits the
rank-four pairs, regular pairs,24 plane OR/counter11 circuits and24 units.
The plane circuits reuse the fresh slot evaluations. Every later auxiliary
variable is new, so no clause references an old auxiliary that the persistent
solver may have eliminated. The previously admitted pencil inequalities remain
in the prefix; this suffix adds no duplicate pencil inequality clauses.

Each true weight or live bound extends to its intended positive counter bit.
The [complete Lean model proof](../../../lean/sl3_F_2/fresh_capacity18/README.md)
sorts an actual18-term decomposition, constructs one assignment of the entire
prefix and new suffix, and preserves the values of all older definitions.
Its unconditional minimum-rank premise is supplied by the certified lower18
theorem, solely for the prefix's54 nonzero-factor clauses. The new mathematical
conditions do not use that premise. No live12 or live13 theorem is used.

The suffix adds145,872 variables and361,815 clauses. Its D19 raw-coordinate
control passed every one of386,022 clauses in0.557 seconds, from2026-10-13
21:36:24.091404 to21:36:24.672043 UTC, with156,279 variables.
The complete unconditional Lean proof, exact clause comparison and independent
parent audit passed before admission at21:45:35.600684 UTC. See
[the admission report](../../../results/sl3_F_2/fresh_capacity18/REPORT.md).
