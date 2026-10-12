# Compact representative addresses

For each of the 2,431 saved representative codes, retain the ordered address
triple `(familyIndex, normalizedIndex, singletonWord)`. The first coordinate
selects one of the fourteen canonical families. The second is the representative's
index within that family; it is not the global representative index. The third
is its actual singleton membership word. These are exactly the corresponding
fields of the complete representative record, without altering the syndrome,
generator, domain basis or weight data.

Store the triples in consecutive arrays of at most sixty-four entries. Define
the block getter by a balanced comparison tree on the block index, with the
empty array outside the thirty-eight blocks. For a natural index `i`, read block
`i / 64` at offset `i % 64` with the default address as fallback. The final
block has sixty-three entries. Thus the getter selects the original triple
for `i < 2431` and returns the default address for `i >= 2431`: in the latter
case either the block is outside the dispatch range or the offset is beyond
the final block's actual length.

For each actual representative record, check that its three address fields
equal this compact getter at its global index. This finite equality is the
binding used by the transport theorem. A checked direct transport from a
normalized vertex may then compare its destination to the compact triple,
while the representative-code theorem supplies the actual syndrome and
generator semantics of the record at that same destination. The two checks
compose by substitution. Replacing a large record lookup by the compact
address therefore removes no destination or family condition.

This is a lookup and provenance lemma. It does not assert that a destination
transport is correct merely because an address exists. The actual invertible
five-coordinate map, heavy multiplicities, singleton image, marked-point
condition and destination bounds remain obligations of the transport checker.
Acceptance of representative codes and exhaustion of the failed embedding
trees remain separate obligations.
