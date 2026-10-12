# Check literal parent payloads without repeated getter evaluation

This is an evaluation optimization for the exact [cached row
schema](cached_row_schema.md). It preserves every comparison, query and edge
condition in the original row predicate. A node payload consists of the actual
raw node, span index, stabilizer mask, ordered transition references and
descriptor reference. All child values still come from the same case getters.

Let `C` be a case lookup and `P(i)` its total bundled row getter. The lookup's
five parent getters are the corresponding projections of `P(i)`. Define the
payload edge predicate at index `i` by the original edge conjunction, replacing
only the repeated parent getter calls with projections of a supplied payload
`p`. Thus its candidate and earlier-index bounds are unchanged; it compares the
same child depth and extended prefix, uses the same ordered transition index,
checks the same parent/candidate/child span references and checks the same
stabilizer recurrence. The child getter, transition getter and fixed-mask
getter are unchanged.

Define the payload row predicate in the same way: substitute `p` for parent
getter calls in the original conjunction. It retains the depth and packed
prefix bounds, every shared-table bound, exact descriptor span/stabilizer/basis
fields, bounded selected masks, exact reconstructed actual queries, exact child
candidate array, equality of transition and edge array lengths, and the payload
edge check for every edge at its original array index.

If `p = P(i)`, each substituted parent projection equals its original getter
value. Rewriting these five projection equalities gives equality of the payload
edge predicate and the original edge predicate, then equality of the complete
payload row predicate and `rowCheck(C,i)`. This is equality of the actual Boolean
predicates. It does not rely on a successful native audit, nor on a weaker
necessary condition replacing an original conjunction.

For a literal block `B` with block number `b` and block length limit `64`, the
bounded checked proposition is the Boolean conjunction over `B.toList.zipIdx`:
for every literal pair `(p,j)`, accept the payload predicate at `i=64*b+j`.
Its Boolean conjunction meaning gives the individual acceptance for every
`j < B.size`. The exact total case dispatcher and array getter imply
`P(64*b+j)=B[j]` for such offsets in that block. Apply the preceding predicate
equality to conclude the original row predicate at each corresponding index.

For the final case theorem, take any `i < C.nodeCount` and put `b=i/64` and
`j=i%64`. The checked literal block sizes and case count must prove
`j < (block(b)).size`, including the partial last block. The natural division
identity gives `64*b+j=i`. Exact bounded dispatch identifies that block with
its accepted literal array. Its individual payload acceptance therefore proves
`rowCheck(C,i)=true`.

The block-size, dispatcher and projection bindings are required mathematical
premises of this transfer. An empty fallback block cannot stand in for an
uncovered in-range index. The theorem does not require accepting out-of-range
rows. Every child edge retains its original earlier-index and node-count checks,
and the root retains its separate explicit bounds and state checks. Consequently
the same typed extraction and conditional tree-induction theorems consume the
result. Original frozen inputs and earlier accepted row checks remain unchanged.
