# Complete actual raw-stream acceptance

The endpoint [RawExpectedFrameGetterV2.lean](RawExpectedFrameGetterV2.lean)
defines `TanukiP62.RawSyndromeCover.CertificateData.expectedFrameRawGet` at
the actual type `Fin (getRawFrame f).expectedLength`. Its theorem
`expected_frame_raw_accepted` has no finite verification hypothesis: for every
`f < 14`, that getter satisfies `AcceptedFrame` for the actual saved frame,
the exact `targetLengths[f]!`, and `getNormalizedTarget f`.

The fourteen actual record counts are
`[1562275,657800,177100,33649,4845,1540,560,105,153,230230,53130,8855,1140,231]`.
They total 2,731,613 records in 10,677 blocks of at most 256 and 344 literal
parts. There are 10,663 active boundaries between blocks in the same family.
These are complete fixed finite domains, including their partial final blocks.

Each imported numerical acceptance theorem proves the original `blockCheck`.
The part wrappers retain that exact predicate, the exact block size, and each
active boundary. `Hierarchical.CheckedParts` joins the original ordered blocks
without dropping any case. `FiniteCertificateBlocks.get_checked` and
`get_strict` then give actual record acceptance and global strict order.
`accepted_frame_of_stream` supplies the independently established
fourteen-family domain and cardinality facts. Thus equal-cardinality strict
enumeration gives full domain coverage rather than merely acceptance of a list.
This is the [hierarchical stream argument](../../../proofs/P_6_2/output_graph_raw_syndrome_cover_verification/hierarchical_stream_assembly.md).

[RawAcceptedFramesV2.lean](RawAcceptedFramesV2.lean)'s
`hierarchical_raw_accepted` combines the fourteen accepted
streams by their exact family index. The final
`hierarchical_length_expected` theorem equates each literal stream count with
the actual frame's `expectedLength`. Equality elimination in
`accepted_frame_length_transfer` keeps `i.val` unchanged, so the final getter
still selects original block `i.val / 256` and offset `i.val % 256`.
No equality with the old flat dispatcher is needed: the accepted-stream theorem
and the final certificate use this same hierarchical getter. The
[expected-length proof](../../../proofs/P_6_2/output_graph_raw_syndrome_cover_verification/expected_frame_getter.md)
explains this dependent index join.

Consequently `expected_frame_raw_accepted` supplies exactly
`TanukiP62.FinalCodeCover.RawStreamAccepted expectedFrameRawGet` in
[ConcreteFiniteFields.lean](../final_code_cover_composition/ConcreteFiniteFields.lean).
It introduces no new assumption about coordinate maps, direct transports,
representative addresses, or saved graph exclusion. Those are separate concrete
inputs to `certificate_of_raw_and_saved_graphs`. This endpoint closes raw-domain
acceptance; the tensor-rank lower endpoint also requires the independent saved
graph exclusions and final certificate composition.

The [final producer scope](raw_stream_join_verification_010.json), together with
the nine earlier frozen scopes, authenticates the byte-identical accepted
sources and the fixed project imports before and after their compilation.
Printed endpoint axioms are limited to `propext`, `Quot.sound`, and
`Classical.choice`. Producer provenance and a separate fresh check of the whole
public import closure are distinct verification scopes.
