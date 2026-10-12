# Exact raw-stream length correspondence

[RawExpectedLengthFacts.lean](RawExpectedLengthFacts.lean) proves
`raw_expected_count_frame`: for every family index below fourteen, its
literal raw-stream count equals the actual frame's `expectedLength`.
The literals are the fourteen counts listed in the
[expected-length getter proof](../../../proofs/P_6_2/output_graph_raw_syndrome_cover_verification/expected_frame_getter.md).

The [verification record](expected_length_verification.json) authenticates
the identical published source, its successful isolated compilation, and
the regular source/object import copies pinned before compilation and
checked afterward. The theorem uses only `propext`.

This closes the finite length correspondence used when an accepted
hierarchical getter is expressed at type `Fin expectedLength`. It does
not assert acceptance of any raw records or a tensor-rank lower bound.
