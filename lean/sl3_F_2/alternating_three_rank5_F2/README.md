# Ordinary binary rank of the three-dimensional alternating space

`Main.rank_eq_five` proves that the tensor generating the binary alternating three-by-three matrix space has ordinary tensor rank exactly five. Its three flattened slices are `[10,68,160]`, packed in row-major order. The explicit five-term `upper` decomposition is checked on all twenty-seven coefficients.

`Quadratic.sigma` is the linear map taking a matrix to the six formal coefficients of its quadratic polynomial. `sigma_ker` proves that its kernel is exactly `altSpace`, with dimension three. A rank-one matrix with zero image is zero. `Fibres.product_fibre` proves that two binary rank-one products with equal formal quadratic images are equal or transpose. Eight kernel chunks cover all 4096 four-factor inputs, including zero factors.

`Dimension.productSpan_dim_ge_five` gives the main lower-bound argument for an arbitrary number of supplied rank-one generators, with zeros and repetitions allowed. A hypothetical containing space of dimension at most four would have quadratic image dimension at most one. The nonzero generators then lie in one fibre, so their span is contained in the span of one matrix and its transpose, of dimension at most two. This contradicts the contained three-dimensional alternating kernel. `Main` translates slice containment to the ordinary tensor lower bound.

Every theorem uses only `propext`, `Classical.choice`, and `Quot.sound`. All finite checks are evaluated by the Lean kernel; there is no native decision premise or imported finite classification axiom. `verification.json` records the frozen source inventory and chunk evidence.

This is a binary local matrix-space theorem. The dimension-five/six superspace classifier and the full actual FLAG `(5,4,5)` completion bridge remain separate pending work. No global tensor-rank-nineteen or scalar-extension claim is made.
