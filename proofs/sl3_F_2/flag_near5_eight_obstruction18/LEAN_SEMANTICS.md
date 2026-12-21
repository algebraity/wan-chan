The full reviewed weight-eight obstruction now has an actual theorem in the
[matching Lean folder](../../../lean/sl3_F_2/flag_near5_eight_obstruction18/README.md):
`Sl3Rank.Sl3.FlagEight.flag_impossible`.
Its only premises are an actual ordinary binary tau decomposition, r≤18,
FLAG membership, and point weights `(5,8,5)`.

The rank-two argument is implemented by padding the active pair products with
all four basis products of their two containing planes, instead of selecting
a basis from the supplied active products. The same-D coefficient identity is
proved for every full-mode projection. The actual zero U-cube with remaining
middle rank three would make the augmented rank-one span at most six, while
containing Alt3 and the full tensor product of the two planes. The generic
binary span obstruction proves this impossible, including equal and unequal
planes and zero aggregate middle coefficients. Thus the remaining span is
proper. The actual one-row pair-space image then identifies it with the first
opposite active plane.

All remaining-slot products and all full lifts are retained. Physical paired
point counts are bound to the original factors, giving two middle FLAG
weights four and one opposite point weight at most five. The earlier actual
R9 tight-four consequence forces that weight at least six. The same actual
decomposition is used throughout; no catalogue or independent GL3 factor
normalization is assumed.

The actual theorem has exactly the three standard axioms and the inherited
certified FLAG rank-thirteen premise. No new native premise, solver refutation
or caller-supplied rank/plane/point-floor assumption is used. The generic
four-basis compression and binary plane span obstruction are standard-axiom
only. See the [eighteen-source inventory](../../../lean/sl3_F_2/flag_near5_eight_obstruction18/verification.json)
and [fresh-source replay](../../../code/sl3_F_2/verify_flag_eight_obstruction18_lean.py).
The earlier geometry-only report is preserved as a historical dependency.
The global interval remains18–19 and production admission is separate.
