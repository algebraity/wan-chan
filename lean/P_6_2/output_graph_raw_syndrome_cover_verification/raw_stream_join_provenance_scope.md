# Scope of the first raw-join verification records

[Scope 001](raw_stream_join_verification_001.json) contains one accepted source:
`RawLengthTransfer.lean`. It proves the generic dependent-length transfer and
contains no first-part compilation.

The first-part provenance paragraph in
[the scope 001 correspondence](raw_stream_join_semantics_001.md) describes the
checks actually recorded in [scope 002](raw_stream_join_verification_002.json).
Scope 002 includes the two first-part sources and their separate fresh
recompilations, with actual pre-compilation import manifests. It explicitly
distinguishes the initial and rechecked `RawPart00000Accepted` object digests.
The earlier scope's source and verification record remain unchanged.

The [normalized provenance record](../../../results/P_6_2/output_graph_raw_syndrome_cover_verification/raw_stream_join_normalized_002.json)
preserves the exact accepted commands and source/object commitments for the
combined 307-source scope. None of these partial records asserts acceptance of
all fourteen raw streams or an exact tensor rank.
