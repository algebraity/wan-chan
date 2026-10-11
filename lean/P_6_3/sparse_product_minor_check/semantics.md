# Sparse actual-product minor checking

Status: the generic source passed a full scratch kernel check with standard
axioms only and is promoted here byte for byte. Its independent public-module rebuild also passed and is
recorded separately in [verification.json](verification.json). This module
proves an implication from finite checks; it proves no whole plane dataset,
no final certificate closure, and no tensor rank result by itself.

[SparseMinorCheck.lean](SparseMinorCheck.lean) uses the stable namespace
`TanukiP63.Support` and imports the immutable actual witness interfaces.
`productMatrix_sparse` proves, for arbitrary actual input lists, that the
product coefficient at output degree k and second monomial degree j is the
first-input coefficient at k-j when j <= k and k-j < 6, and otherwise zero.
This is exactly the full polynomial tensor with six independently arbitrary
coordinates in each input and all eleven output coordinates over F3. The
valid summation index is unique; the other summands vanish. The statement
retains field coefficient 2 and assumes no symmetric formula.

`nat_dot_mod_sound` proves that equality of natural-number dot-product
residues modulo three implies equality of the corresponding actual F3 dot
products. `nat_product_identity_sound` proves a complete matrix product
identity from these entrywise natural checks. `cast_nat_matrix` proves that
casting the canonical natural representative of every actual field entry
recovers that entry. `matrix_identity_of_nat_check` therefore concludes the
original field matrix identity, in the supplied multiplication order.
Neither an external inversion algorithm nor characteristic-two arithmetic is
assumed.

`sparse_compact_nat_exact` identifies the natural representatives of the
original actual `compactProductMinor` with the sparse evaluator of the same
immutable witness. Its row and column selectors, basis vectors, and retained
inverse are unchanged. `CompactPlaneNatValid` checks both original identities:
the input two-by-two left inverse, and the selected output-minor right
inverse. `compact_plane_valid_of_nat_check` concludes the original actual
`CompactPlaneValid` predicate. The checked foundation then gives support at
least max(8,q) on the actual two-input list, with arbitrary ordinary formula
factors and outputs.

The generic checker is not a finite-data assertion. Individual witnesses or
finite batches must still be proved with kernel-reduced decisions. Input
embeddings, family activity caps, transport identities, cover containment,
and the final ordinary-formula and Boolean extension remain separate
obligations. No `native_decide`, external evaluator axiom, or new trusted
axiom is used. The seven printed theorem dependency lists contain only
`propext`, `Classical.choice`, and `Quot.sound`.

Matching analytic proof:
[proof.md](../../../proofs/P_6_3/sparse_product_minor_check/proof.md).
