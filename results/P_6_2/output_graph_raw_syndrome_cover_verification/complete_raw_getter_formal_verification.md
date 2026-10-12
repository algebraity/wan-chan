# Complete actual raw getter verification

[The complete import audit](complete_raw_getter_formal_verification.json) authenticates the public Lean dependency closure of [RawExpectedFrameGetterV2.lean](../../../lean/P_6_2/output_graph_raw_syndrome_cover_verification/RawExpectedFrameGetterV2.lean). Its theorem `TanukiP62.RawSyndromeCover.CertificateData.expected_frame_raw_accepted` proves, for every natural family index `f < 14`,

```lean
AcceptedFrame (getRawFrame f) targetLengths[f]! (getNormalizedTarget f)
  (getRawFrame f).expectedLength (expectedFrameRawGet f)
```

The audit resolves 1,574 public project sources through authenticated reuse of their successful kernel records. No source required a new compilation.

There is no finite verification premise. This is exactly `RawStreamAccepted expectedFrameRawGet` in [ConcreteFiniteFields.lean](../../../lean/P_6_2/final_code_cover_composition/ConcreteFiniteFields.lean).

The fourteen actual stream lengths are `[1562275,657800,177100,33649,4845,1540,560,105,153,230230,53130,8855,1140,231]`. They cover all 2,731,613 original records, 344 literal parts, 10,677 blocks and 10,663 active boundaries. The imported numerical leaves prove the original `blockCheck`, including exact partial sizes and strict adjacent order. The hierarchical part joins establish strict order across every part boundary, and the accepted frame cardinality theorem turns the strictly ordered stream into exhaustive coverage of each actual finite domain. The [numerical verification](numerical_verification.md) and [hierarchical proof](../../../proofs/P_6_2/output_graph_raw_syndrome_cover_verification/hierarchical_stream_assembly.md) explain these distinct obligations.

`hierarchical_length_expected` equates each literal length with the actual frame's `expectedLength`. Equality elimination in `accepted_frame_length_transfer` retains the original natural record address `i.val`. Thus `expectedFrameRawGet` selects the same original record through the hierarchical block getter; this is the [expected-length correspondence](../../../proofs/P_6_2/output_graph_raw_syndrome_cover_verification/expected_frame_getter.md). The [standalone global correspondence](../../../lean/P_6_2/output_graph_raw_syndrome_cover_verification/raw_stream_global_semantics.md) identifies the full fourteen-family endpoint.

The audit pins Lean 4.34.1 and mathlib revision `d13f23b723b8a846827a245b89c10fc7d3f11612`. Successful producer source/object records are hash-authenticated and copied into a new immutable object directory. The complete public import graph is resolved, and any unrecorded source is compiled. Reported axioms are limited to `propext`, `Quot.sound`, and `Classical.choice`. [Final normalized producer provenance](raw_stream_join_normalized_010.json) retains the exact immutable objects loaded before each accepted command and checked afterward. These historical loaded versions are distinguished from the selected objects in the new closure build; no serialized-object equality is inferred from identical source bytes.

[The historical supplement](raw_historical_object_versions.md) preserves three original successful object versions whose commands did not record before-import manifests. Their later authenticated consumer versions and manifested rechecks are recorded separately.

This closes the actual raw-stream certificate field. All 2,431 saved graph exclusions and the final concrete rank endpoint composition are separate requirements.
