# Assemble the complete accepted heavy-shape streams

The immutable heavy certificate has six unmarked streams of cardinalities
`1,31,465,4495,31465,169911`, for heavy-set sizes zero through five, and four
marked streams of cardinalities `31,930,13485,125860`, for heavy-set sizes one
through four. A marked empty heavy set has no possible distinguished member,
so its stream is empty. The ten stored streams contain 346,674 records.

Each stream is stored in consecutive blocks of at most 256 records. For a
stream of length `N`, the checked size of an active block `b` is
`min(256,N-256*b)`. The original total getter reads block `i/256` at position
`i%256`, with the record's default value as fallback. For every `i<N`,
Euclidean division and this exact size prove that the offset is within that
actual block. The getter therefore reads its checked record; no fallback is
used. The standard array get-element/get-default identity relates this
original getter to the generic stream getter without altering either value.

An accepted Boolean block supplies two facts. First, every actual array member
passes the complete unchanged `recordCheck` for its marked status and heavy-set
size. Second, every adjacent pair inside that block has strictly increasing
`recordKey`. Extracting the former from `List.all` uses the actual bounded array
element's membership in `toList`. Extracting the latter from `toList.zipIdx`
uses that element's exact original index and the checked successor bound.
It does not replace the records or their indices by an independent list.

The checked cross-boundary inequality compares the last actual member of block
`b` to the first member of block `b+1`. If the next block is active, the exact
size formula gives size 256 for block `b`, so its last index is 255. Thus this
inequality is exactly the generic stream's boundary premise. The final partial
block needs no nonexistent successor boundary.

For an adjacent original index pair `i,i+1<N`, either `i%256<255`, in which case
both are consecutive elements in the same block, or `i%256=255`, in which case
they are the last and first elements across an active boundary. The accepted
within-block or boundary fact therefore makes the total getter's keys strictly
increasing at every adjacent original pair. Chaining these inequalities gives
strict monotonicity on `Fin N`. This is the `CheckedStream.get_strict` argument;
`CheckedStream.get_checked` supplies every original record's complete check.

For unmarked size `k`, the exact stream length is `choose(31,k)`. For marked
size `k`, it is `choose(31,k)*k`, since a set of `k` nonzero syndrome points has
exactly `k` possible distinguished marks. These are also the proved cardinalities
of the actual finite shape domains. The ten literal lengths satisfy those
identities directly. For marked size zero both the finite domain and `Fin 0`
stream are empty, so record acceptance and strict monotonicity are vacuous and
the cardinality equality is zero.

Consequently each applicable stream supplies precisely `AcceptedFrame`:
all complete record checks, strict total key order, and the exact finite-domain
cardinality. Equal-cardinality coverage and injectivity then give every possible
actual heavy set, and every distinguished member when marked. These ten frames
plus the empty marked-zero frame supply the whole `AcceptedShapes` structure:
all unmarked sizes at most five and all marked sizes at most four.

The concrete assembly must bind each balanced block-dispatch branch to its
unchanged named literal block, include every checked block size and boundary,
and use the exact corresponding marked status and heavy cardinality. Numerical
record checks alone do not prove exhaustive coverage without those size,
ordering and cardinality joins. No outside classification, executable orbit
minimum or native census total replaces these premises.
