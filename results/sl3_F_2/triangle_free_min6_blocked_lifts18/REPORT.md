# Lean-verified normalized 336-lift cover

The certified ordinary rank remains **18–19**. Lean now proves that a
full-support minimum-six factor family with no six-triple has a normalized
frame among the 336 listed lifts. Exact blocked-CNF semantics, residual
normalization and both retained UNSAT histories have been composed.
The [equivalence to the two canonical codes](../triangle_free_min6_equivalence18/REPORT.md)
is also complete. The actual-tensor hypotheses remain pending. No new
production constraint was added.

The [formal verification](../../../lean/sl3_F_2/triangle_free_min6_blocked_lifts18/verification.json)
ran from 19:34:18.284447 to 19:35:25.710685 UTC on 14 October 2026
(67.426 seconds). Each formula is byte-identical to its Python encoder.
Two kernel evaluations reached their 30-second limits; native evaluations
passed. Classification therefore uses three explicitly recorded native
evaluation premises: the affine-cap leaf and the two lift leaves, together
with the three standard axioms. Root's [fresh parent audit](parent_audit.json)
passed from 19:42:22.078110 to 19:42:31.804006 UTC (9.725913 seconds),
checking exactly those six qualified axioms. Production retains its
original 124-axiom baseline.

The batch ran from 2026-10-14T16:42:48.297933+00:00 to
2026-10-14T16:42:48.882090+00:00. Type0 used 1,122 variables and 9,867 clauses,
running from 16:42:48.621229 to 16:42:48.830796 UTC (0.210 seconds).
Type1 used 1,144 variables and 10,081 clauses, running from
16:42:48.619789 to 16:42:48.880357 UTC (0.261 seconds).
Both outcomes are UNSAT_VERIFIED by the independent streamed checker.
Two positive controls passed every CNF clause and all 256 decoded codewords.
The [run report](run1/REPORT.md), [metadata](run1/status.json) and
[control0](run1/control0.json) / [control1](run1/control1.json) preserve counts,
formula and proof hashes, and exact timings.

The two histories total 3,183,515 bytes in retained anonymous RAM memfds
under live holder 639103. Root independently rehashed both histories at the
[current checkpoint](../campaign_20261014/latest.json). No proof histories
are written to disk. The holders remain alive for final classification
composition and review. The
[proof specification](../../../proofs/sl3_F_2/triangle_free_min6_blocked_lifts18/README.md),
[encoder](../../../code/sl3_F_2/triangle_free_min6_blocked_lifts18.py) and
[RAM reproducer](../../../code/sl3_F_2/hold_blocked_lifts18_ram.py) are frozen.
The [classification bridge](../../../lean/sl3_F_2/rank4_low_direction18/README.md)
remains incomplete. The normalized cover does not establish global rank 19.
