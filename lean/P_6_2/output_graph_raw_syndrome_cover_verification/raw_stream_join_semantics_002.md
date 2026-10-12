# Exact raw-stream joins: verification scope 002

The [verification record](raw_stream_join_verification_002.json) authenticates 306 published
Lean sources that have passed isolated compilation. Each published source is
byte-identical to its accepted source. The recorded project imports were pinned
before compilation and checked again afterward; each corresponding published
import has the same source digest. Printed theorem axioms are limited to
`propext`, `Quot.sound`, and `Classical.choice`.

The `RawPartFFPPPLookup` definitions group the original 256-record blocks in
sets of at most 32. Their `RawPartFFPPPAccepted` companions prove the original
`blockCheck`, the exact active or partial block size, and every active boundary.
No record test is weakened. `RawFamilyFFParts` keeps the original block order;
`RawFamilyFFAcceptedV2` uses the accepted part theorems and
`Hierarchical.CheckedParts` to prove the entire finite stream is checked and
strictly ordered. These joins implement the
[hierarchical stream proof](../../../proofs/P_6_2/output_graph_raw_syndrome_cover_verification/hierarchical_stream_assembly.md).

`TanukiP62.RawSyndromeCover.accepted_frame_length_transfer` transports `AcceptedFrame`
along equality of stream lengths while keeping the natural record address.
The expected-length getters use this theorem and `RawExpectedLengthFacts` to
express the same record at `Fin expectedLength`, as proved in the
[expected-length correspondence](../../../proofs/P_6_2/output_graph_raw_syndrome_cover_verification/expected_frame_getter.md).

This scope contains 151 accepted part joins and
1 complete family joins. The JSON lists their exact indices.
It records whether the full fourteen-family expected-length getter is included.
Only included endpoints are asserted by this scope; an exact tensor-rank result
also requires the separate concrete graph-exclusion and final composition.

For the two first-part sources, the initial producer records predate per-command
input manifests. The identical sources were recompiled in a separate immutable
import root. The record includes those fresh checks and distinguishes their
object digests from the initial producer objects; it does not retrospectively
attribute an input manifest to the initial compilation.
