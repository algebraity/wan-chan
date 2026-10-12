# Complete family-13 raw census verification

[The complete import-closure audit](family13_formal_verification.json) checks all 176 public Lean dependencies of [RawFamily13ExpectedGetterV2.lean](../../../lean/P_6_2/output_graph_raw_syndrome_cover_verification/RawFamily13ExpectedGetterV2.lean). Seven structural modules were freshly compiled in a new isolated object root; 169 earlier accepted mathematical source/object records were authenticated and copied. The fresh declarations use only standard logical axioms.

The endpoint `TanukiP62.RawSyndromeCover.CertificateData.rawFamily13_expected_accepted` proves `AcceptedFrame` for the actual frame-13 getter and its actual expected length 231. It consumes the original numerical `blockCheck` conclusion for every one of the 231 saved records, the exact final block size and strict stream order. The generic stream and equal-cardinality coverage lemmas then establish exhaustive acceptance of the full frame domain. This covers actual normalized-target transports or genuine rejection witnesses rather than an unchecked enumeration claim.

The public sources are byte-identical to the earlier accepted assembly sources. The seven fresh object versions and the earlier accepted object versions are distinct provenance records; the audit identifies the actual fresh objects and all authenticated imports. [The producer normalization](raw_stream_join_normalized_002.md) and [partial numerical audit](numerical_verification_000152.md) remain unchanged.

This closes family 13 only. Exhaustive acceptance of the other thirteen frames and all 2,431 saved graph exclusions are still required for the final unconditional certificate and rank conclusion.
