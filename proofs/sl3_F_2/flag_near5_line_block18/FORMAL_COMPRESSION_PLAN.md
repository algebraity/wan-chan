The frozen weight-seven theorem uses two added basis products. Its extension
to larger middle weights uses three added products with the same first factor
and the three standard second factors. If k>=8, there are at most five real
remaining slots. The resulting at-most-eight product columns still contain
Alt3 and satisfy the zero cube with three independent middle rows. Their span
therefore has dimension five, while the frozen P5 classifier forbids even the
first two added nonzero products with their common factor. No active span
bound on the other opposite family is needed in this k>=8 step.

This file also records a prospective simplification of the later rank-two
compression argument. It is a proof plan, not an additional verified theorem.
For middle weight eight and active opposite planes P,Q, append all four basis
products of P tensor Q instead of choosing a basis of the supplied active
products. The five remaining products plus these four give at most nine
columns, with three independent zero-cube relations when B_R spans three.
Thus the augmented span E has dimension at most six and contains
Alt3 + (P tensor Q). If P!=Q this latter space has dimension seven, impossible.
If P=Q it has dimension six, so E equals Alt3 + (P tensor P). Every nonzero
rank-one matrix in that space has both factors in P. All augmented generators
would then lie in P tensor P, contradicting the six-dimensional span. The same
padding argument with the six basis products of P tensor V3 handles a
rank-two active block at middle weight nine or higher: four or fewer real
slots plus six products give dimension at most seven, whereas
Alt3 + (P tensor V3) has dimension eight.

Padding is legitimate even when some aggregated middle coefficients vanish.
The zero-cube rank inequality applies to the complete augmented list, and the
artificial product columns are still supplied generators for its AC span.
All assertions about plane intersections/rank-one membership must still be
proved in Lean before using this plan for an actual weight-eight/nine result.
