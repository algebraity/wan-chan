# Verified residual projection constraints applied to the T_7(2) search

The second packet adds 455 positive clauses and no variables. It was
applied after its complete Lean and independent literal checks passed.
The continuing search has 12,292 variables and 42,347 clauses at epoch two.

The [analytic projection proof](../../../proofs/T_7_2/residual_projection_support/proof.md)
starts with the genuine six-by-six-by-seven normalized residual and
deletes output coordinate six. The resulting tensor is exactly T_6(2).
The closed analytic T_6(2) lower bound thirteen implies that at least
thirteen of the fifteen tail outputs have a nonzero low-six-bit projection.
Every three tail positions must therefore contain a true output bit
of index zero through five. No conditional rank-fourteen or external
`NoThirteen` hypothesis is used.

The [actual joint equivalence theorem](../../../lean/T_7_2/residual_projection_support/Packet.lean)
`TanukiT72.ResidualProjection.ordinary_bound_iff_projection_packet`
covers every natural formula length at most seventeen, including zero.
It constructs the original multiplication circuit, both fixed socle
triples, the fourteen comparators and all projection clauses on one final
formula. The two input families remain independent; zero and repeated
terms are allowed.

The [clean thirty-six-source kernel audit](residual_projection_formal_verification.json)
records sixteen fresh successful commands and twenty exact accepted
normalization-object reuses. Its original before-command manifests and
actual import versions are retained. The
[semantic correspondence](../../../lean/T_7_2/residual_projection_support/semantics.md),
[independent review](../../../proofs/T_7_2/residual_projection_support/agent4_packet_review.md)
and [independent binding](../../../proofs/T_7_2/residual_projection_support/agent4_packet_binding.json)
authenticate the theorem, its concrete source/object closure and every
integer literal. Older compilation records with limited provenance are
identified separately in that review.

The [public mathematical packet](../../../proofs/T_7_2/residual_projection_support/packet_literal_certificate.json)
contains all 455 clauses and 8,190 literals. The
[generator](../../../code/T_7_2/residual_projection.py) reproduces their
ordered integers. The [insertion receipt](residual_projection_injection.json)
identifies the applied packet and reconstructed strengthened circuit.
The [live record](status.json) gives the search state; this verified
addition alone supplies no SAT, UNSAT or exact-rank conclusion.
