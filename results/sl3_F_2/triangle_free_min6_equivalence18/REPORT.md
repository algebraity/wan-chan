# Two-code classification and conditional exclusion verified in Lean

Lean now proves the complete classification of full-support binary
eighteen-column families with minimum six and no weight-six additive
triple into the two canonical codes. It also proves that such a family
cannot occur when all its weight-six contractions have rank at least six
in a symmetric alternating decomposition with nonzero contractions of
rank at least four. These tensor hypotheses remain explicit. The
certified ordinary tensor rank remains **18–19**.

The [formal proof](../../../lean/sl3_F_2/triangle_free_min6_equivalence18/README.md)
composes residual normalization, exact blocked formulas, the 336-lift
cover, all 336 coordinate and GL8 witnesses, and the intrinsic domain
obstructions. Seventeen witness chunks passed kernel checking. The final
formal compile ran from 19:48:50.514239 to 19:48:52.579951 UTC on
14 October 2026 (2.066 seconds). Root's [fresh parent compile](parent_audit.json)
passed from 19:50:43.401779 to 19:50:45.669426 UTC (2.267620 seconds).

Both final theorems have exactly the three standard axioms and the three
previously recorded classification native premises. This stage adds no
native premise. Repository theorems leave the finite UNSAT statements
explicit and use the standard axioms. The
[parent reproducer](../../../code/sl3_F_2/verify_triangle_free_equivalence_parent.py)
checks every formal-source hash and redirects the final import to root's
freshly compiled lift-cover module.

Connecting an actual rank-eighteen decomposition to the classification's
minimum, no-triple and tight-contraction hypotheses is the next formal
step. No universal low-direction clause has entered production, which
retains nine packets and its 124-axiom baseline. No new solver ran in this
stage; the three finite CDCL leaves and their counts are documented in
the [cap report](../affine_cap12_query/REPORT.md) and
[lift report](../triangle_free_min6_blocked_lifts18/REPORT.md). This result
does not classify factor families over the algebraic closure.
