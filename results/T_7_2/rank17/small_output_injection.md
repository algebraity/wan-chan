# Verified output XOR support applied to the T_7(2) search

The fifth packet adds 12,252 clauses, 120,840 literals and sixty fresh
flags. It passed its complete joint Lean and independent literal checks
before insertion. The continuing search has 12,352 variables and 80,440
clauses at epoch five.

The four actual output queries are 65,72,80,96, in that order. Their
flags evaluate output bits `(0,6)`, `(3,6)`, `(4,6)` and `(5,6)` by XOR.
Each query has fifteen exact XOR gates and requires at least six true
tail flags, expressed by every ten-position positive clause. The
flags occupy precisely variables 12,293 through 12,352. Output coordinate
six remains present; the earlier baseline and comparator variables are
unchanged.

The [joint equivalence theorem](../../../lean/T_7_2/residual_hyperplane_multiplicities/CombinedSmallOutputs.lean)
`TanukiT72.ResidualHyperplanes.ordinary_bound_iff_input_and_small_output_packet`
is used with four queries and `chosen j=j`. It includes every ordinary
length at most seventeen through zero-padding and preserves input caps,
monomial bounds, projection, shape, fourteen comparators and the original
multiplication circuit on the same final formula. The exact XOR flags
are rebuilt from that formula. The input families remain independent,
and zero or repeated summands are allowed.

The [clean forty-nine-source compiler audit](small_output_formal_verification.json)
records two fresh successful kernel checks and forty-seven exact accepted
object reuses. The [combined packet semantics](../../../lean/T_7_2/residual_hyperplane_multiplicities/combined_small_output_semantics.md),
[independent review](../../../proofs/T_7_2/normalized_residual_support/agent4_small_output_review.md)
and [independent binding](../../../proofs/T_7_2/normalized_residual_support/agent4_small_output_binding.json)
authenticate the four actual rank-six output matrices, unique XOR flag
extensions, support counts, complete source/object closure and every
ordered signed clause. All four preceding bindings remain unchanged.

The [public mathematical packet](../../../proofs/T_7_2/normalized_residual_support/small_output_literal_certificate.json)
and [generator](../../../code/T_7_2/small_outputs.py) identify the exact
gate, allocation and subset order. The [insertion receipt](small_output_injection.json)
records the approval and reconstructed epoch-five circuit. The
[live record](status.json) gives the actual search state; these constraints
alone do not establish a rank exclusion.
