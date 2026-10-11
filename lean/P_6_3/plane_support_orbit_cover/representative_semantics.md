# Every retained representative minor is valid

Status: all526 actual representative inverse obligations passed kernel checks
with only standard axioms. Independent Root fresh checks remain pending in
[representative_verification.json](representative_verification.json).

[Representatives.lean](Representatives.lean) assembles the exact original
Fin526 domain from seventeen32-member blocks. Each block checks actual
representative field values via the frozen natural sparse-product predicate;
[SparseMinorCheck.lean](../sparse_product_minor_check/SparseMinorCheck.lean)
proves these natural checks are the actual independent-input left-inverse
and actual polynomial-product-minor right-inverse identities over F3.

[FiniteIndices.lean](FiniteIndices.lean) proves every original bounded index
is its quotient/remainder block index. The final partial block wraps extra
entries to already checked representatives; this adds duplicates without
omitting any original index or changing any witness. The field q, input
coordinates, degree indices and inverse matrices are retained.

Each representative consequently supplies its actual support bound max8q.
The complete target cover theorem still requires every original target
containment and bound comparison. No packet approval or global rank follows
from this representative result alone. The matching complete proof is
[proof.md](../../../proofs/P_6_3/plane_support_orbit_cover/proof.md).
