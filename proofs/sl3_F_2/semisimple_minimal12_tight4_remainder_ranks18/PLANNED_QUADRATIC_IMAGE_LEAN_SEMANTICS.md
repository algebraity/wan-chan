# Planned formal reuse for the eight original remainders

The existing Lean theorem `AltThree.productSpan_dim_ge_five` proves that
the span of any supplied original rank-one products containing the
alternating three-space has dimension at least five. It permits zero and
repeated supplied products. The already verified quadratic coefficient map
`sigma` has kernel exactly that alternating space, of dimension three.

Restrict sigma to the supplied product span. Rank-nullity gives image
dimension at least two. This image is contained in the column image of
the matrix whose original columns are the sigma images of the supplied
rank-one products. Hence that same original quadratic-coefficient matrix
has rank at least two.

If this coefficient matrix annihilates the transpose of an unchanged full
column family C, the ordinary matrix rank inequality gives
`rank(C)+2 <= number of original slots`. At eight slots, this gives the
needed upper bound six. No polynomial factor-fibre classification needs
to be newly formalized. The original full columns are retained throughout.

This is a prospective generic bridge. The actual tight-four selection,
formal diagonal relation, alternating-subspace containment, actual
eight-slot interface and complete tight-four obstruction remain separate.
No intrinsic SEM13, whole completion or global rank claim is made.
