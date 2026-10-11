# Width-thirty-two caches preserve every actual retained record

Status: separate literal cache export and independent saved-data payload audit passed. Actual full-record kernel equalities, row-size/count proofs and guarded getter agreement remain pending. This appendix approves no field inverse, inclusion, support bound, rank result or search packet. Original witness arrays and cover exports are unchanged.

The new namespace `TanukiP63.ChunkedSupportData` contains ordered arrays of record arrays. Each inner array has exactly thirty-two entries. For each table with original length \(N\), entries zero through \(N-1\) are the original complete records in the original order. The final row is padded only with copies of that table's original first record. No field projection or reduced surrogate record is substituted.

| New table | Original length | Rows of 32 | Padding copies |
|---|---:|---:|---:|
| `planeChunks` | 10,706 | 335 | 14 |
| `threeChunks` | 13,800 | 432 | 24 |
| `seedChunks` | 492 | 16 | 20 |
| `pairChunks` | 16,218 | 507 | 6 |
| `sameColorCoverChunks` | 10,706 | 335 | 14 |
| `threeCoverChunks` | 13,800 | 432 | 24 |
| `planeRepresentativeChunks` | 526 | 17 | 18 |
| `threeRepresentativeChunks` | 1,510 | 48 | 26 |

The first four tables retain the actual witness types and constructor fields from [SameColorSupportData](../../../lean/P_6_3/same_color_support_rank_15/SameColorSupportData.lean). Plane records retain both field vectors, minor size, selected input/output coordinates, every inverse coefficient and input inverse. Three and seed records retain their entire bases, every referenced lower-dimensional index, every embedding coefficient and assigned lower bound. Pair records retain their key and original bounded seed/transport choices.

The next two tables retain the actual types and payloads of [PlaneCoverData.sameColorCoverArray](../../../lean/P_6_3/plane_support_orbit_cover/PlaneCoverData.lean) and [ThreeCoverData.coverArray](../../../lean/P_6_3/three_support_orbit_cover/ThreeCoverData.lean). The last two retain the complete plane representative records and the original bounded three representative indices from those same sources.

All plane, three, seed and cover records reuse the corresponding frozen field constructors with exactly the original literal arguments. Thus base-three vector, matrix and cube decoding retain their dimensions and field order; natural coordinate-index decoding retains its original radix and order. The separate shared pair constructor uses `seed % 492` and `transport % 48` to build the original `Fin` fields. Every original literal is below those bounds, so these conversions equal the original indices. The reused cover constructors similarly preserve all representative/transport indices, and the reused original-three-index constructor preserves all its indices below 13,800. No raw out-of-range value is permitted to alias a different record in the audited export.

For a fixed original table and its new blocks, the formal equality required is
\[
\operatorname{oldArray.toList}
=\operatorname{take}\!\left(N,
\operatorname{flatMap}(\operatorname{Array.toList},\operatorname{blocks.toList})\right).
\]
This is equality of the actual full records, including function-valued field components, not merely equality of natural-number proxies. The native comparison binds the exact literal arguments; a kernel proof must establish their link to these original actual record values. Reusing identical original constructors permits structural reduction of those values without introducing any external generator-correctness hypothesis.

The separate generic chunk bridge uses the explicit premises
\[
N\le32\,\operatorname{blocks.size},\qquad
\forall b:\operatorname{Fin}(\operatorname{blocks.size}),
\ \operatorname{blocks}[b].\operatorname{size}=32.
\]
For an actual index \(i<N\), these imply \(i/32<\operatorname{blocks.size}\) and \(i\bmod32<32\). The quotient/remainder identity
\[
32(i/32)+(i\bmod32)=i
\]
identifies the corresponding nested record with entry \(i\) of the flattened list. Taking the first \(N\) entries preserves that entry. Combining this with the full-record list equality proves the cached guarded getter agrees with the original bounded getter. The bridge needs no default record, `Inhabited` instance, field theorem or equality of unused padding with an abstract neutral element.

The native generation audit checks every one of 67,758 original positions, every original constructor payload, all source bindings, all index bounds and each padded suffix. The independent reload audit reads the saved numerical export and new typed source, then compares each original position with block `i/32`, offset `i%32`, and all 146 padding positions with the exact original first payload. Every row is checked to have width thirty-two, and every shared bounded-index conversion is checked to preserve its literal value. The independent audit imports no discovery generator and launches no compiler or solver.

The original typed witness source remains bound to SHA-256 `d31234678ee2c82a5f10567ca34c498f6599af5950dfe32474e00d7912bdf3b6`, the retained plane cover source to `172eb0811e6eb4d3cb5fd204d71eb7c5201bc26ba9fafb2d9014d8d58ca6c3bf`, and the retained three cover source to `29cfa8b8f866440bc4be29a7864b9108557be9159792dca359380e69b5350ce3`. The new numerical cache export is bound to `cc2e585451e61a94e69a63d5c6814584da00a3eb53c9bdce9924cbb3471d95ff`, and its initial typed scratch source to `59732012afa87c3c6ca7a9b18edbac11e09bb6a2ef6c8a9974c83f3b0f3ee3eb`. Public promotion requires its own unchanged-source/object audit.

After actual full-record getter agreement is proved, a finite predicate checked on a cached record transfers to the original record at the same index. Cache elaboration by itself proves none of those predicates. All inverse, inclusion, support, complete pair scope, capacity and final rank obligations remain separate, as described in the [candidate completeness audit](../../../results/P_6_3/rank14/candidate_rank15_completeness_review.md).
