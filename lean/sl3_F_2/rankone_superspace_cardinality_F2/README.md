# Six-point bound for five-dimensional alternating superspaces

`Main.dimension_five_rankOnePoints_le_six` proves that every five-dimensional binary matrix space containing `AltThree.altSpace` contains at most six nonzero rank-one matrices. The supplied space need not be rank-one spanned. No superspace catalogue or finite enumeration of spaces is assumed.

Restrict the formal quadratic coefficient map to the containing space. Its kernel is the three-dimensional alternating space, so its image has dimension two and exactly four binary vectors. Every nonzero rank-one matrix has nonzero image. Each image fibre contains at most two matrices, using the compiled factor-swap theorem: equal quadratic products differ only by transpose. Summing the three nonzero fibres gives the bound six.

The theorem and its finite-set fibre-counting lemmas compile with exactly `propext`, `Classical.choice`, and `Quot.sound`. This package adds no native premise and imports the separately frozen, parent-audited rank-five foundation. `verification.json` records the source inventory and exact axiom output.

This proves the dimension-five counting dependency for the actual FLAG `(5,4,5)` reduction. The dimension-six subset completeness and full actual-decomposition bridge remain pending. No global rank-nineteen or scalar-extension conclusion is claimed.
