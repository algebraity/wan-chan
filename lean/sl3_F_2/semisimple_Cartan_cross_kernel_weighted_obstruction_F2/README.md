# Standalone Cartan graph and weighted-coordinate lemmas

`Graph.lean` proves four ordinary kernel theorems with exactly the standard
three axioms and no native premise. It formalizes the isolated coordinate
graph bound and one weighted-coordinate identity. The complete actual
sl3 Cartan-code obstruction remains a separate bridge obligation.

For an arbitrary full-rank matrix M:F2^3→F2^3,
`graph_image_dimension_ge_three` proves that the span of all six-coordinate
values `(v_i (Mv)_j)_(i≠j)` has dimension at least three. The order is
`(0,1),(0,2),(1,0),(1,2),(2,0),(2,1)`, matching the independently reviewed
analytic certificate. `graph_not_in_dimension_two` consequently excludes
containment of every output in any subspace of dimension at most two.

`graph_rank_ge_three` is the equivalent eight-row matrix-rank statement.
The finite computation covers all 512 possible matrices, selecting the 168
invertible ones by the already proved `rankRows` interpretation. Every column
of an arbitrary M is encoded using the proved complete vector representation;
the caller supplies no finite catalogue membership. All eight inputs are
covered, including zero, and the equality between their full coordinate
outputs and the packed computation is separately kernel checked. The row-rank
interpretation and full vector surjectivity give the actual image-span result.

`weighted_coordinate_product` proves, for arbitrary binary field elements,
that `r=1 or s=1` and `r*b=s*c` imply `b*c=r*b`. In particular it covers a
coordinate with one zero weight without replacing a weighted code by an
unweighted code. This identity uses the field F2 and makes no extension-field
claim.

The actual matching-axis quotient bases, their six independent physical
cross images, the two full original-factor code maps and their dimension
inequalities have not been composed with these standalone theorems in Lean.
The semantic correspondence and precise scope are recorded in
[GRAPH_LEAN_SEMANTICS.md](../../../proofs/sl3_F_2/semisimple_Cartan_cross_kernel_weighted_obstruction_F2/GRAPH_LEAN_SEMANTICS.md).
The separate [general-field analytic observation](../../../proofs/sl3_F_2/semisimple_Cartan_cross_kernel_weighted_obstruction_F2/UNIVERSAL_GRAPH_OBSERVATION.md)
is not yet formalized over arbitrary fields. No production formula or global
ordinary tensor-rank bound is changed.
