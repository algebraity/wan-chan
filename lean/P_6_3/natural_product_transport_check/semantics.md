# Natural checks for actual polynomial transports

Status: the complete generic bridge passed a scratch kernel check with
standard axioms only and is promoted byte for byte. Source, object, command,
and public rebuild provenance is in [verification.json](verification.json).
No finite transform record is asserted by this module alone.

[NatTransportCheck.lean](NatTransportCheck.lean) retains actual full F3
multiplication on independent six-coordinate inputs and all eleven output
coordinates. `fullProduct_sparse_convolution` proves the coefficient formula
sum_a a[a] b[k-a], using zero for invalid k-a. `fullProduct_single` proves
that monomials of degrees i and j multiply to the actual monomial of degree
i+j, which is at most ten. `matrix_mulVec_single` identifies each transformed
monomial with the corresponding actual input-matrix column.

`NatProductTransport p q` quantifies all input monomial degrees i,j and every
output degree k. It checks the natural residue modulo three of the actual
input entries' convolution against the natural representative of q[k,i+j].
`nat_product_transport_sound` applies the already checked natural-dot cast
bridge to prove the original field equality at each coordinate, yielding
`ProductTransport p q`. The frozen bilinear `transported_product` theorem
therefore extends this coefficient identity to every independent input pair.
Values two are field scalars throughout; no parity, scalar normalization,
GL2 substitution theorem, or external evaluator correctness is a premise.

Each of the forty-eight immutable transform records must separately pass all
396 such actual coefficient checks. The original compensation order
outputInverse * output = identity must also be checked; the generic
`matrix_identity_of_nat_check` bridge certifies that original field identity
from its natural matrix checks. Input-matrix inversion is not needed by the
frozen `transport_lower` lemma. Neither transport labels nor group enumeration
completeness are relied upon to infer an actual coefficient equality.

All three printed theorem axiom lists contain only `propext`,
`Classical.choice`, and `Quot.sound`. No `native_decide` or new axiom is used.
Matching full analytic derivation and independent Agent 2 source review:
[proof.md](../../../proofs/P_6_3/natural_product_transport_check/proof.md).
