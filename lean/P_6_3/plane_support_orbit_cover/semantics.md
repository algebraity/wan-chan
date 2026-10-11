# Explicit cover of the retained plane-support bounds

Status: new literal witness data promoted after independent manual API and
native reload review. Shared Nat constructors replace repeated per-record
index proofs. Every representative literal and every cover triple is retained
exactly. Elaboration and each actual finite field
check are recorded separately in [verification.json](verification.json).
This export itself proves no whole cover theorem, tensor rank result, or
Boolean packet approval.

[PlaneCoverData.lean](PlaneCoverData.lean) contains 526 actual representative
`CompactSupportData.PlaneWitness` records with input coordinate left inverses
and selected actual output-product-minor right inverses. The new array
retains all actual vectors, degree indices, field inverses and q. Its typed
accessor uses `Fin 526` and the exact bounded array index.

`compactCover` quantifies the complete original `Fin 946` plane domain;
`sameColorCover` quantifies the complete original `Fin 10706` plane domain.
Each record has a typed `Fin 526` representative, an original `Fin 48`
compact polynomial-transport index, and an actual two-by-two matrix decoded
in row-major base-three order. The intended verified equation is exactly
P * source[a] = sum_b W[a,b] * target[b]. This source-image inclusion direction
transfers representative support to the original target pair. The required
numerical comparison is max(8,q_target) <= max(8,q_source).

The original compact and same-color exports and every original target-index
binding remain unchanged. No orbit enumeration, group completeness, basis
reduction algorithm, reverse inclusion, or inverse embedding is a premise of
the finite support theorem. Every one of the 11,652 exact target records must
pass all twelve actual field equations and its bound comparison. The
139,824 field-entry equations cover the original domains in full, including
repeated ambient planes.

Representative input and output inverse identities must also pass kernel
checks. Every referenced polynomial transport needs its actual 396 tensor
coefficient equations and original outputInverse * output = identity. The
checked generic transported-inclusion lemma then gives inherited support at
least max(8,q_target) for every retained plane and every exact ordinary
length14 formula with independently chosen factors. This replacement route
need not prove the unused original target inverse identities; its conclusion
is the required original target support statement.

The authenticated native reload audit checks saved literal codes, exact
original target order, all source bindings, all field equations and dominance
comparisons without any orbit discovery or RREF routine. That evidence is
separate from kernel proof terms and is not assumed as a trusted premise.
The numeric and typed source hashes are recorded in the manifest.

Matching complete analytic proof:
[proof.md](../../../proofs/P_6_3/plane_support_orbit_cover/proof.md).

The optimized constructor accepts Nat codes and creates indices using
`% 526` and `% 48` with shared proven bounds. The independent payload
comparison verifies all raw codes were already bounded and all records are
retained. Final kernel checks inspect every actual typed source, transport
and field embedding; they do not assume the native comparison as a theorem.
All 48 transports and output-left-inverse identities are separately kernel
checked in [CompactTransportChecks.lean](../natural_product_transport_check/CompactTransportChecks.lean).
The failed scaffolding check and stopped repeated-proof build are retained
separately and contribute no proof evidence.
