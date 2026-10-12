# Independent complete raw-stream binding

The completed `expected_frame_raw_accepted` theorem supplies exactly
`RawStreamAccepted expectedFrameRawGet` to the final code-cover constructor.
Its only index premise is `f < 14`; it has no finite-acceptance or graph-exclusion
hypothesis. This closes raw-domain acceptance. Ordinary rank equality also
requires the independent saved graph exclusions and final composition.

All fourteen frames are covered: 2,731,613 records in 344 literal parts,
10,677 active blocks and 10,663 active consecutive boundaries. Every numerical
pair consumed by the globals equals the previously verified
[complete numerical binding](agent4_complete_numerical_binding.json).
The part joins retain the original `blockCheck`, all active and partial block
sizes, strict adjacent order and the preceding part's actual last block.
`checked_stream_of_parts` preserves global index `32*p+i`.
`accepted_frame_of_stream` combines these checks with the independently checked
frame domain and cardinality, so the strict enumeration exhausts each actual
finite domain. Acceptance of a list alone would not prove this coverage.

`hierarchical_raw_accepted` dispatches to all fourteen exact family endpoints.
The final getter has type `Fin (getRawFrame f).expectedLength` and selects
`FiniteCertificateBlocks.get (hierarchicalRawBlocks f) i.val`.
The accepted length equality changes the index type while retaining `i.val`.
Thus it selects original block `i.val / 256` and offset `i.val % 256`.
The [global correspondence](../../../lean/P_6_2/output_graph_raw_syndrome_cover_verification/raw_stream_global_semantics.md)
and [hierarchical proof](hierarchical_stream_assembly.md) explain these joins.
No equality with an older flat dispatcher is used.

[The consumed-input review](agent4_complete_raw_consumed_inputs.json) independently
rehashed both global source/object pairs and all their actual regular input
objects: 1,572 imports for `RawAcceptedFramesV2` and 1,573 for
`RawExpectedFrameGetterV2`. It preserves each original before-compilation
manifest digest and its exact membership. Its checker is provided
[byte-identically](check_complete_raw_consumers.py); this historical input check
requires the retained sources, objects and manifests named by the producer
records. It performs no Lean compilation or predicate replay.

[The complete public dependency audit](../../../results/P_6_2/output_graph_raw_syndrome_cover_verification/complete_raw_getter_formal_verification.json)
authenticates all 1,574 selected public source/object pairs by successful kernel
records. All are authenticated reuses; none required a new compilation.
[The independent full binding](agent4_complete_raw_binding.json) rehashes the
selected regular copies, resolves every public dependency and binds the exact
producer records and theorem scopes. Its executable checker is
[bind_complete_raw_getter.py](bind_complete_raw_getter.py).

Historical consumed objects and selected closure objects remain separate
commitments. Exactly three modules use different serialized objects:
`HierarchicalStreams`, `AdjacentListEvaluation` and `RawPart00000Accepted`.
Equal source bytes are not treated as equal object bytes. The
[historical supplement](../../../results/P_6_2/output_graph_raw_syndrome_cover_verification/raw_historical_object_versions.md)
retains their original successful commands, unchanged source hashes, object
hashes and standard axiom reports. Those original commands had no recorded
before-import manifests. The later global commands authenticate their exact
retained inputs before and after compilation; the final selected closure uses
its separately authenticated versions. No historical audit is rewritten or
credited with a manifest it did not record.

Lean 4.34.1 and mathlib `d13f23b723b8a846827a245b89c10fc7d3f11612` are pinned.
Reported axioms are limited to `propext`, `Quot.sound` and `Classical.choice`.
No native rank computation, external rank theorem or SAT result supplies a
correctness premise. This binding does not assert graph exclusion or rank 17.
