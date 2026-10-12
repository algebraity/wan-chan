# Complete typed literal branch corpus

The case census in [row_case_manifest.json](row_case_manifest.json) contains
2,431 ordered representative cases, 4,435,396 rows, 4,432,965 child edges and
9,570,023 selected tests. Each case header dispatches its original literal
blocks through the original balanced getter. Blocks contain at most 64 rows;
parts contain at most 32 blocks. The complete literal corpus consists of
2,431 headers, 4,055 parts and [CachedRowDataTypes.lean](CachedRowDataTypes.lean).

Compiling these 6,487 modules establishes that every original literal is a
well-typed Lean value. Source SHA-256 and byte counts identify every compiled
module with its entry in the frozen original export. Publication preserves
the exact checked bytes; retained object hashes identify the corresponding
compiler outputs. The case manifest also binds the original mathematical
input digests and exact per-case partitions.

The [complete literal compilation record](../../../results/P_6_2/output_graph_branch_cover_verification/typed_row_corpus_formal_provenance.json)
records all 6,487 modules with the pinned Lean and mathlib versions. This scope
is compilation and exact source/object binding only.

Literal compilation does not establish `rowCheck = true`, actual partial-block
sizes, root acceptance or graph exclusion. Those conclusions require the
numerical proofs and exact getter transfer described in
[payload_row_semantics.md](payload_row_semantics.md), followed by
[case_exclusion_semantics.md](case_exclusion_semantics.md). Actual natural
codeword weights and the complete syndrome cover are further obligations
before an ordinary tensor-rank conclusion is possible.
