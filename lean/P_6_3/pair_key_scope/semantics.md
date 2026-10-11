# Exact original pair key list scope

Status: definitions only. The actual original key-list equality remains
pending in [verification.json](verification.json).

[PairKeyScope.lean](PairKeyScope.lean) defines all required lexicographic
pairs from the immutable original Fin364 colors: i<j, equal color, color<4.
Its original key list projects the full16218 original pairArray records.
Kernel equality of these actual lists, followed by bounded array/list
membership, establishes a matching original record for every required pair.
No cardinality-only argument, key lookup implementation or graph orbit
completeness premise substitutes for that full equality. Actual record
annihilation, seed support and transport validity remain separate obligations.

Matching complete analytic proof:
[proof.md](../../../proofs/P_6_3/pair_key_scope/proof.md).
