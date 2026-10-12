# Cached actual coordinate-map point actions

This is a computation shortcut for the unchanged raw witness predicate. For an actual saved five-column coordinate map c, a32-entry array A is checked at every p<32 against the genuine binary action: A[p]=rawAction(c,p). No new mathematical restriction is imposed.

Every element p of pointList(w) lies below32 by its construction as a filtered range. Thus mapping that list with A[p] yields exactly the same list as mapping it with rawAction(c,p). Applying the same childMask proves that the cached image word equals the original imageWord(c,w) for every natural w, including words whose higher bits are irrelevant to the32-point set.

For each bounded selected map index, the actual checked cache corresponds to that exact original frame.coordinateMaps entry. Substituting the image-word equality into the transport branch preserves transportCheck. All domain, bounds, kind, triple and triangle checks are unchanged. Consequently cached record acceptance implies the original recordCheck exactly. Original strict ordering, block sizes, cross-block boundaries and cardinality premises are still required. Small kernel-accepted scalar cache identities provide the actual action meaning; native cache generation supplies data rather than a logical premise.
