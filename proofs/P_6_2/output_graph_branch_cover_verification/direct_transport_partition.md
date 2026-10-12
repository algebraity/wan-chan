# Bounded literal forward-transport getters

The direct transport certificate has one forward matrix and representative
address at each of 71,524 global normalized-vertex addresses. An additive
literal partition keeps these records in the same order, in blocks of at most
64. The exact natural getter selects block `i / 64` and offset `i % 64`; the
dispatcher selects the corresponding literal block by bounded comparisons and
returns an empty block after the last index. Out-of-range element access returns
the default record. The partial final block contains all remaining valid
addresses.

For each `i < 71524`, natural quotient and remainder identify exactly its
original record. The forward matrix columns keep their actual-to-representative
orientation. The separately supplied inverse record at the same global address
must still pass both actual five-dimensional composition checks. Matrix
invertibility is a checked field fact, not a consequence of this partition.

Family-local normalized address `j` is converted to global address by
`familyOffsets[f] + j`, with `f < 14` and `j < familyCounts[f]`. The unchanged
offset and count arrays partition the entire global interval in the original
family order. The forward and inverse getters must use that same address;
mixing a local index with a global index would not select the intended witness.
Every target point-set and heavy-multiplicity transport check remains required.

An export binding compares all original record constructors, order, offsets
and counts with the bounded partition. Formal certificate acceptance can check
the actual matrix and target predicates directly on these new literal records;
it does not need to normalize the older flat array as a logical premise. The
partition changes evaluation layout only and contributes no algebraic
assumption to the complete obstruction.
