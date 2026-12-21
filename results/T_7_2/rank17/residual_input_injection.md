# Verified input multiplicity caps applied to the T_7(2) search

The fourth packet adds 3,640 clauses, 65,520 signed literals and no
variables. It passed its complete joint Lean and independent literal
checks before insertion. The continuing search has 12,292 variables
and 68,188 clauses at epoch four.

The [analytic input-cap proof](../../../proofs/T_7_2/residual_hyperplane_multiplicities/proof.md)
uses four checked unit isotopies and the closed T_6(2) kernel support
bound thirteen. Each of the words 4, 5, 6 and 7 occurs at most twice
among the fifteen normalized tails, separately in each input family.
The nonzero low-six-bit input range is essential to this consequence.
No outside rank-fourteen or `NoThirteen` premise is used.

Every three-position subset has a clause asserting a coordinate
difference from the forbidden word. A forbidden one bit contributes
a negative literal, and a forbidden zero bit contributes a positive
literal. Each input family has four such 455-clause families. Zero and
repeated terms are still allowed; these are proved necessary caps on
the specific four words after normalization.

The [joint equivalence theorem](../../../lean/T_7_2/residual_hyperplane_multiplicities/Inputs.lean)
`TanukiT72.ResidualHyperplanes.ordinary_bound_iff_input_packet` includes
all ordinary lengths at most seventeen through zero-padding. It builds
the input caps, nineteen monomial support families, projected-output
clauses, shape, fourteen comparators and original multiplication circuit
on the same final formula. The two input families stay independent.

The [clean forty-seven-source compiler audit](residual_input_formal_verification.json)
records two fresh successful kernel checks and forty-five exact accepted
object reuses. The [semantic correspondence](../../../lean/T_7_2/residual_hyperplane_multiplicities/input_semantics.md),
[independent review](../../../proofs/T_7_2/residual_hyperplane_multiplicities/agent4_input_review.md)
and [independent binding](../../../proofs/T_7_2/residual_hyperplane_multiplicities/agent4_input_binding.json)
authenticate the actual unit/inverse transforms, genuine tensor identities,
normalized bridge, complete source/object closure and ordered signed clauses.

The [public mathematical packet](../../../proofs/T_7_2/residual_hyperplane_multiplicities/input_literal_certificate.json)
and [generator](../../../code/T_7_2/input_multiplicities.py) identify the
exact integer clauses. The [insertion receipt](residual_input_injection.json)
records their approval and the reconstructed epoch-four circuit. The
[live record](status.json) gives the actual search state. No rank exclusion
follows from this verified addition alone.
