# Projected alternating matrix span floors over F2

`Main.lean` proves `two_row_floor` and `one_row_floor`. For a matrix space containing the ordinary three-dimensional alternating space `AltThree.altSpace`, every nonzero one-row image has dimension at least two. If the original space is spanned by supplied rank-one matrices, every image under two distinct nonzero binary rows has dimension at least four. The supplied generators may repeat or vanish.

`two_of_record` uses the frozen projected slice-space records: their dimension is three, while their rank-one points span at most two dimensions. A rank-one generated containing space of dimension at most three would equal the slice space and would therefore have dimension at most two, a contradiction. `one_row_floor` uses the checked rank-two row images directly.

`Maps.lean` defines the actual linear row projections. It proves that a projected product is the corresponding projected rank-one product and that every projected alternating slice is the image of its original slice. These identities are kernel checked on all binary coordinates (4,096 two-row product tuples, 512 one-row product tuples, 192 two-row slice tuples, and 24 one-row slice tuples). The generic conclusions use exhaustive binary vector representation; no native decision premise is added.

This formalizes the matrix-span statements required by the grouped-product argument, which bounds a span dimension before tensor slice coefficients are selected. It does not yet prove the full FLAG `(5,4,5)` obstruction or a new production constraint. All theorem axioms are exactly `propext`, `Classical.choice`, and `Quot.sound`.

The earlier tensor projection bounds remain frozen in [the two-row directory](../alternating_three_projection_rank4_F2/README.md) and [the one-row directory](../alternating_three_projection_rank2_F2/README.md). See [verification.json](verification.json) for source hashes and exact theorem names.
