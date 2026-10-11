# Canonical coordinate-kernel activity caps

Status: both complete finite cap statements passed kernel checks using
`decide +kernel`, and their sources are promoted byte for byte. Both public modules were also
independently built successfully for stable assembly imports. Their source,
object, and command provenance is in
[canonical_activity_verification.json](canonical_activity_verification.json).
The sources import the immutable actual-field compact data; no data export
is edited or assumed correct by an external computation.

[CanonicalKernel3Activity.lean](CanonicalKernel3Activity.lean) proves
`ActivityCap CompactSupportData.kernels3 12`: every actual F3 coordinate
functional on three coordinates is active on at most twelve of the thirteen
listed two-row kernel members. The quantified domain consists of all 27
functionals, including zero. Zero is active on no member, as required by the
indicator factor in `ActivityCap`.

[CanonicalKernel4Activity.lean](CanonicalKernel4Activity.lean) proves
`ActivityCap CompactSupportData.kernels4 39` for all 81 actual F3
four-coordinate functionals, including zero, on the forty listed three-row
kernel members. Activity means that at least one actual field dot product is
nonzero; coefficient 2 is retained. These are the precise caps required by
the frozen `averaging` and `averaged_lower` lemmas.

The checks unfold the immutable kernels and ternary digit decoder and reduce
the full finite proposition in the Lean kernel. No native computation axiom,
Boolean parity substitution, projective enumeration correctness assumption,
or omitted nonzero case is a premise. Both theorem axiom lists contain only
`propext`, `Classical.choice`, and `Quot.sound`.

These common coordinate caps apply to compact seed families once the actual
nested-family embeddings have been checked. Their reuse for the separate
same-color data also requires explicit actual equality or row inclusion with
fixed family-member indices; the C-alignment and D-family scope are separate
obligations. This module alone proves no rank conclusion or Boolean packet
approval. The analytic count argument appears in
[proof.md](../../../proofs/P_6_3/compact_support_averaging_lower_bound/proof.md).
