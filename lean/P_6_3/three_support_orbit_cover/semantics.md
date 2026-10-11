# Explicit three-dimensional support cover

Status: literal data only. Kernel elaboration, selected source averaging and
all target field identities are recorded separately in
[verification.json](verification.json). No unconditional support, tensor rank
conclusion or Boolean packet approval follows from the export.

[ThreeCoverData.lean](ThreeCoverData.lean) selects 1,510 exact original
`SameColorSupportData.threes` indices with `Fin 1510 -> Fin 13800`;
every original witness remains unchanged. Each of the 13,800 target indices
has a typed source selector, an original transport index and an actual
three-by-three embedding. The required actual field equation is
`P * source[a] = sum_b W[a,b] * target[b]`, for all three rows and six
input coordinates, together with `target.lower <= source.lower`.
These 248,400 equations must be kernel checked against the original bases.

Selected source bounds require their 13 referenced plane supports, actual
canonical D embeddings, activity cap 12 and strict integer averaging
threshold. The 235,560 selected plane-embedding equations are separate finite
obligations. Transported inclusion then inherits the original target bounds;
unselected targets' D, plane references and thresholds are unused by this
replacement proof and no averaging claim is made about those fields.

Shared Nat constructors use `% 13800` for original source indices and
`% 1510`, `% 48` for cover selectors. Independent payload comparison verifies
all old codes were bounded and all source indices and cover triples are
unchanged. Actual kernel checks inspect typed indices and field matrices;
native comparison is provenance evidence rather than a Lean premise.

No group completeness, orbit classification, RREF routine, reverse inclusion
or inverse embedding is assumed. All 48 transports and output-left-inverse
identities are separately kernel checked in
[CompactTransportChecks.lean](../natural_product_transport_check/CompactTransportChecks.lean).

Matching complete analytic proof:
[proof.md](../../../proofs/P_6_3/three_support_orbit_cover/proof.md).
