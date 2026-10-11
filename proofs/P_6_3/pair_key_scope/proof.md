# Structural list equality supplies complete same-color pair coverage

Status: exact native key/payload audit passed; the proposed list equality and generic membership theorem await Lean checks. This note verifies no pair annihilation, support bound or search packet. Original numerical and typed data are unchanged.

Let `colors` be the actual original `Fin 364 → Nat` table. Define `expectedPairKeys` by traversing `List.finRange 364` in its ordinary increasing order for the left index, then that same list for the right index, filtering for `i<j`, equal colors and color below four, and mapping the retained pair to `364*i.val+j.val`. Let `originalPairKeys` be `(SameColorSupportData.pairArray.map (fun p => p.key)).toList`.

The finite statement to check is simply

```text
originalPairKeys = expectedPairKeys.
```

The two lists are natively exactly equal, with 16,218 entries. All original keys are unique and strictly increasing, starting at 370 (indices 1 and 6) and ending at 131766 (indices 361 and 362). The four nonevaluation color populations are 103,91,91,75, so their unordered-pair count is `choose(103,2)+choose(91,2)+choose(91,2)+choose(75,2)=16218`. The original typed source uses direct structure records, rather than a `makePair` wrapper. Every one of its `(key,seed,transport)` literal triples matches the corresponding original numerical record; all seed values are below 492 and all transport values below 48, so their `Fin` numeral conversion does not alias another index.

For any two distinct bounded indices i,j with the same color below four, let m=min(i,j) and n=max(i,j). Then m<n, and both are in `List.finRange 364`. The filter retains n for the left index m, so the canonical key `364*m.val+n.val` occurs in `expectedPairKeys`. List equality makes it occur in `originalPairKeys`.

Membership in a mapped list gives an original record whose key equals this canonical key. Every original array element has a bounded array position. The array has length 16218 and the original `pairs` accessor uses that same bounded position, so there exists `p : Fin 16218` such that `(SameColorSupportData.pairs p).key` is the desired key. This is sufficient for witness coverage. It never calls `binaryLookup` or assumes that the implementation of binary search returns a complete result.

The key uniquely identifies the ordered bounded pair: dividing `364*m.val+n.val` by 364 gives m.val, and its remainder is n.val, since `n.val<364`. Consequently a separately checked annihilation theorem for every original pair record, indexed by the quotient/remainder of that record's key, applies to the requested two rows. Symmetry exchanges the two rows if their original order was reversed.

The actual seed-support and both field annihilation conclusions remain separate finite obligations. Exact list equality alone supplies a matching record and no correctness of its source seed, transport or field equations. The remaining rank-fifteen route can therefore consume record membership together with those per-record theorems, avoiding repeated pair-by-pair binary-lookup checks and any ambient graph classification premise.

The exact old numerical source is bound to SHA-256 `7faf39ea81b1db19a9a6db99e4963cf7f7ae1e77c8379551f612243090c385c4`; the old typed source remains `d31234678ee2c82a5f10567ca34c498f6599af5950dfe32474e00d7912bdf3b6`. The new `PairKeyScope.json` retains expected and original keys, all typed record triples, the original colors, complete domains and source bindings. `PairKeyScope.lean` only defines the expected list, original list and equality interface; it contains no admission or claimed finite theorem. Agent 2 owns the generic list-membership implication, and Agent 3 owns the finite equality and field closure.
