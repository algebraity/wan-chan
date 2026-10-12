# Adjacent-list evaluation of the unchanged raw block predicate

The raw certificate predicate requires every adjacent singleton word in each
stored block to increase strictly. The saved `strictBlockCheck` walks indexed
pairs and retrieves the following entry from the original array each time.
An equivalent sufficient implementation walks the list once: the empty list
and a singleton pass, and a list beginning with `a,b` passes precisely when
`a.singletonWord < b.singletonWord` and the list beginning with `b` passes.

Induction on the list proves that acceptance of this recursive check implies
the required inequality for every index `i` with `i+1` below the length. The
array-to-list conversion preserves both its length and every bounded entry.
Every indexed pair used by the original checker therefore passes its exact
original comparison; the final pair has no following entry and passes by
definition. Consequently the recursive check implies the unchanged
`strictBlockCheck = true`.

For the rest of the block, retain the same `domainCheck`, original witness
tests, and exact target indices. The independently proved coordinate swap
evaluator may replace `imageWord` because it is equal on every natural word
for every one of the saved coordinate maps. Acceptance of the resulting
list-based block evaluator therefore proves the original `blockCheck = true`.
This implication introduces no additional domain, ordering, witness or
cardinality assumption, and no existing certificate or predicate is changed.

The per-block size and cross-block boundary checks remain separate and are
combined with the original block predicate by the existing `CheckedStream`
and cardinality theorem.
