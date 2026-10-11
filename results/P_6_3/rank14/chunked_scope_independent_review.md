# Independent review of complete cache scopes and finite predicates

Status: Agent 4's read-only semantic review passed. All eight actual full-record cache scopes and all five cached-to-original predicate equalities were reviewed; their successful source/object bindings authenticate. This review launched no Lean compiler or solver and makes no rank-fifteen conclusion. Exact hashes, domains and check records are preserved in [the review record](chunked_scope_independent_review.json).

The [uniform-block bridge](../../../lean/P_6_3/finite_certificate_chunking/UniformBlocks.lean) starts from equality of the original actual record list with the first \(N\) records of the flattened cache. It derives optional-lookup equality, then guarded-getter equality. Its premises include width 32 for every inner array, enough blocks, the original size, and the bounded original index. It uses no default or `Inhabited` record. The `take N` and `Fin N` guards exclude padded entries from every original-domain conclusion.

The eight [scope checks](../../../lean/P_6_3/finite_certificate_chunking/scope_verification.json) cover the complete original record types and domains:

| Records | Original positions |
| --- | ---: |
| Same-color planes | 10,706 |
| Same-color threes | 13,800 |
| Same-color seeds | 492 |
| Same-color pairs | 16,218 |
| Plane cover records | 10,706 |
| Three cover records | 13,800 |
| Plane representatives | 526 |
| Original three-representative indices | 1,510 |

The total is 67,758 original positions. The list equalities concern complete actual records, including field-valued function fields, inverse witnesses, minor indices, embeddings, lower bounds and references. They are not equalities of labels or Nat proxy words. The [new cache data](../../../lean/P_6_3/finite_certificate_chunking/ChunkedSupportData.lean) matches the previously retained export; the immutable original compact, same-color, cover and predicate sources match their held hashes.

The [five predicate equalities](../../../lean/P_6_3/finite_certificate_chunking/CheckInterfaces.lean) retain every conjunct of the original checks. Plane covers preserve the actual representative, input transformation, embedding, target pair and `max 8` lower dominance. Three covers preserve the source's original index, full source and target bases, transformation, embedding and lower dominance. Selected-source checks preserve all thirteen plane embeddings and their strict sum threshold. Seed checks preserve all forty C-family alignment identities, all forty target-three identities, the strict threshold and the support-thirteen requirement. Pair checks preserve the complete key, seed, transport, seed lower bound and both four-vector annihilation families. Each equality rewrites nested getters by complete-record equality and then reaches the original predicate definition exactly.

The source-to-target direction is correct. In row-matrix notation the checked identity is
\[
\text{sourceBasis}\,P^{\mathsf T}=W\,\text{targetBasis}.
\]
Thus each transported source vector lies in the target span. The [actual transport-inclusion bridge](../../../lean/P_6_3/plane_support_transport_cover/NatListInclusion.lean) derives the same field identity from the modular check. A source lower bound valid for every exact ordinary length-fourteen formula transfers to the source image, whose first-covector support is at most the target support. Combined with `targetLower ≤ sourceLower`, this proves the requested target lower bound. The transpose is required by the stored row convention; reversing the inclusion would not justify this inference.

Nested source indices also retain their original meaning. A three representative is an actual `Fin 13800` source index obtained from `Fin 1510`, followed by the getter for that original three record. It is not substituted for the target index. A pair retains its original integer key and actual bounded seed and transport references. The [pair interface](../../../lean/P_6_3/same_color_pair_support/PairRecordSupport.lean) decodes the key endpoints, transports all four vectors of that seed, and obtains support at least thirteen using the seed's universal ordinary-formula lower bound. The natural annihilation checks cast back to the actual field evaluations at both endpoint rows. Full pair-key coverage remains a separate theorem; cache equality or per-record validity does not silently supply it.

No mathematical, field-orientation, metadata or scope gap was found. The eight scope objects and the five predicate-equality object were authenticated against their successful checks. These equalities permit finite tests on cached records to transfer back to the original predicates. They establish no minor, inclusion, averaging threshold or annihilation merely from the existence of a cache. Complete finite validity checks, their bounded-domain assembly, pair-key coverage, classification capacities and final ordinary-rank composition remain separate requirements for the larger same-color result.
