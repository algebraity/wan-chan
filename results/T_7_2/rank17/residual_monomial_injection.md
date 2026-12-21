# Verified monomial support bounds applied to the T_7(2) search

The third packet adds nineteen monomial support families: 22,201 positive
clauses, 231,330 literals and no new variables. It passed its complete joint
Lean check and independent mathematical, data and literal review before
insertion. The continuing search has 12,292 variables and 64,548 clauses
at epoch three.

The [actual residual support proof](../../../proofs/T_7_2/normalized_residual_support/proof.md)
uses the six-by-six-by-seven tensor `[i+j=k]`. The six monomial thresholds
are `[6,6,5,4,3,2]` separately in each input family. The seven output
thresholds are `[1,2,3,4,5,6,5]`. Output coordinate six remains present.
For a threshold L among fifteen tails, every subset of size 16-L has
one positive clause on its corresponding actual primary bits.

The [actual joint equivalence theorem](../../../lean/T_7_2/normalized_residual_support/Monomials.lean)
`TanukiT72.ResidualSupportPacket.ordinary_bound_iff_monomial_packet`
retains the original multiplication circuit, bilateral shape, fourteen
comparators, all projected-output clauses and all nineteen monomial
families together. It includes zero-padding for every natural length at
most seventeen and proves the converse from the original circuit. The
two input families remain independent; zero and repeated terms are allowed.

The [clean forty-five-source compiler audit](residual_monomial_formal_verification.json)
records nine fresh kernel commands and thirty-six exact accepted object
reuses. The [packet semantics](../../../lean/T_7_2/normalized_residual_support/packet_semantics.md),
[independent review](../../../proofs/T_7_2/normalized_residual_support/agent4_monomial_review.md)
and [independent binding](../../../proofs/T_7_2/normalized_residual_support/agent4_monomial_binding.json)
authenticate the actual source/object closure, all 190 inverse-minor
records, nineteen singleton predicates, subset cardinalities and every
ordered integer clause. Historical compilation versions are retained
with their actual provenance limits, separately from this clean scope.

The [public literal certificate](../../../proofs/T_7_2/normalized_residual_support/monomial_literal_certificate.json)
contains the exact mathematical packet; its
[generator](../../../code/T_7_2/residual_monomials.py) reproduces the
ordered literals. The [insertion receipt](residual_monomial_injection.json)
identifies the approval and reconstructed epoch-three circuit. The
[live record](status.json) reports the continuing or terminal search
state. These necessary conditions do not themselves establish an exact rank.
