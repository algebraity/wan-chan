# All original polynomial transports and output compensation

Status: complete finite field checks passed with kernel-reduced decisions and
standard axioms only. Source and object provenance is in
[finite_transport_verification.json](finite_transport_verification.json).

[CompactTransportChecks.lean](CompactTransportChecks.lean) quantifies every
original `Fin 48` compact transport record. For each it proves the actual
`ProductTransport` identity for all6*6*11=396 monomial/output coefficients,
then the original actual matrix identity outputInverse * output = I11.
The total product-coefficient scope is19,008 entries. The natural residue
checker is converted to both original field statements using the checked
generic bridges; every value two remains a scalar in F3.

The compensation multiplication order matches `transport_exact` and
`transport_lower`. The frozen bilinear proof upgrades the396 coefficient
identities per record to all independent polynomial input pairs. This
result does not assert an input inverse identity or rely on GL2 substitution,
group enumeration, symmetric factors, or a native certificate premise.
Input inverses are not required for this support-transport inference.

The original compact transform table is unchanged. These closed transform
premises can be reused by plane, three-space, and hyperplane covers only
after their actual inclusion identities and complete target scope are proved.
No final rank bound or Boolean packet approval is asserted here. The analytic
proof is [proof.md](../../../proofs/P_6_3/natural_product_transport_check/proof.md).
