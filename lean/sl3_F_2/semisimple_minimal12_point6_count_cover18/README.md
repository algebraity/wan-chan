# Conditional profile-count bounds

[NatBounds.lean](NatBounds.lean) derives all fifteen multiplicity caps from the two six-count totals and displayed pencil inequalities, without assuming a multiplicity bound. [Full proof and remaining scope](../../../proofs/sl3_F_2/semisimple_minimal12_point6_count_cover18/README.md), [frozen receipt](bounds_verification.json).

[BoundedCompositions.lean](BoundedCompositions.lean) proves generic tuple-enumeration completeness, exact reconstruction and closed lengths483/131. [Isolated receipt](composition_verification.json).

[Main.lean](Main.lean) now proves the complete conditional268-output cover, using31 exhaustive check chunks and exact tuple lookup semantics. [Full isolated receipt](verification.json). Actual decomposition→count premises,40-profile normalization, physical transport and whole point-six remain separate.

[ProfileHistogram.lean](ProfileHistogram.lean) supplies the original twelve-profile encoding, multiplicities and exact full-decomposition point weights on the four-space. [Scope](../../../proofs/sl3_F_2/semisimple_minimal12_point6_count_cover18/HISTOGRAM_LEAN_SEMANTICS.md), [receipt](histogram_verification.json). The actual canonical numerical constraints remain separate.
