# Hierarchical assembly of the complete raw singleton streams

This assembly uses the unchanged literal records and their accepted original
`blockCheck` predicates. It groups 256-record blocks into parts of at most
32 blocks, then dispatches over the parts. The largest family has 6,103 blocks
in 191 parts; proofs dispatch over those 191 part certificates. No equality
to the older flat dispatcher is a mathematical premise: the final code-cover
certificate permits any complete checked raw getter.

The fourteen stream lengths are

    1562275,657800,177100,33649,4845,1540,560,
    105,153,230230,53130,8855,1140,231.

They contain 2,731,613 records in 10,677 blocks and 344 parts. Each length is
the actual `expectedLength` of its saved `RawChoiceFrame`, whose required and
available sets and binomial cardinality have separate checked mathematical
meanings. The numbers alone are never used as an enumeration-completeness
premise.

For a family with length N, let P(p,i) be the part getter at part index p and
local block index i. Every literal part getter returns its saved block for
indices below its actual block count and returns the empty array otherwise.
Parts beyond the family's part count also return empty arrays. Define the
global block getter by

    B(b) = P(b div 32, b mod 32).

For each part, the accepted numerical leaves prove its full original block
predicate, the exact size of each literal block, and every relevant strict
boundary. The part certificate must establish these four statements:

1. Every P(p,i) satisfies the unchanged block predicate. Out-of-range arrays
   are empty and the predicate is vacuous there.
2. For i<32 its size is min(256, N−256*(32*p+i)), including the last partial
   block and every inactive local position.
3. If i<32, 0<32*p+i and 256*(32*p+i)<N, the preceding block's last key at
   index 255 is smaller than the current first key. At i=0 the preceding
   array is the separately bound previous-part tail; otherwise it is
   P(p,i−1).
4. Whenever p>0 and the first block of part p is active, that bound previous
   array equals P(p−1,31).

The predecessor of any active noninitial block is full: if its global index
is t>0 and 256*t<N, then N−256*(t−1)>256. Therefore its checked size is 256,
and its numerical boundary using `previous.size−1` has exactly index 255.
This includes the first block of every new part. A first part at global
index zero has no predecessor obligation.

The generic `CheckedParts` theorem now establishes the existing
`FiniteCertificateBlocks.CheckedStream`. For a global block index b, put
p=b div 32 and i=b mod 32. Euclidean division gives i<32 and 32*p+i=b, so the
part size is exactly the required global size. The full block predicate gives
each actual record predicate and each internal adjacent inequality through
`block_record_checked` and `block_adjacent_checked`.

For a boundary at global index t=b+1, use p=t div 32 and i=t mod 32. If i>0,
Euclidean division identifies block b with P(p,i−1). If i=0, then p>0 and
b=32*(p−1)+31; statement 4 identifies block b with the bound previous-part
array. Statement 3 then gives precisely the global boundary. These are all
possible boundaries, with no missing part transition or partial-block case.

The global record getter is the standard 256-block getter
`FiniteCertificateBlocks.get B`. Its checked stream proves every record is
in the actual raw singleton domain and that the singleton-word keys are
strictly increasing across the entire stream. `accepted_frame_of_stream`
uses the independently proved `FrameDomain` and the frame's exact binomial
cardinality to produce `RawSyndromeCover.AcceptedFrame`. The existing finite
cardinality/injectivity theorem therefore covers every actual domain member,
not merely the saved list. Array defaults outside the finite index set do not
enter this argument.

Repeat this construction for all fourteen frames and supply their exact
saved target counts and target getters. This yields the `rawAccepted` field
of the final code-cover certificate, using the hierarchical raw getter.
Original-record Boolean acceptance, all sizes, all boundaries, part/getter
bindings, the fourteen cardinality facts and the final formal assembly must
be kernel checked before this field is unconditional. Computationally faster
numeric leaves are usable only when they export the identical original
`blockCheck` endpoint. No partial numerical portfolio or native census can
replace any of these obligations.
