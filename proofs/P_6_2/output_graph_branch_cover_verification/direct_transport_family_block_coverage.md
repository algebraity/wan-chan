# Family blocks cover every actual direct-transport address

For a family `f < 14`, let `N_f` be its literal normalized target length and
`O_f` its global offset. Both are the fixed values from the complete normalized
classification. The families occur consecutively, so `O_0 = 0`,
`O_(f+1) = O_f + N_f`, and `O_13 + N_13 = 71524`.

Divide the local indices of this family into blocks of sixty-four. Block `b`
has length

\[
n_{f,b}=\min(64,\,N_f-64b).
\]

Its finite check visits exactly the offsets `j` in `List.range n_(f,b)` and
checks the original direct-transport predicate at the actual local index
`i = 64b+j`. The predicate reads its forward and inverse witnesses at global
address `O_f+i`, while its normalized singleton target is read at the same
family-local index `i`. A destination representative is read at the forward
witness's global representative index, and its compact address is bound to
the full record at that index. Local normalized indices and global table
addresses are used in these different roles explicitly.

For any `i < N_f`, put `b = i / 64` and `j = i % 64`. Euclidean division gives
`i = 64b+j` and `j < 64`. Since `64b+j < N_f`, one also has
`j < N_f-64b`. Hence `j < n_(f,b)`, so the accepted block includes the predicate
at this exact original index. Conversely each offset checked in such a block
is below `N_f`; this follows from `j < N_f-64b` and the nonempty block bound.
The final partial block is covered with its actual length. Blocks beyond the
family's range are empty.

Apply this argument independently to all fourteen families. Their disjoint
offset intervals cover every address below 71,524, with no omitted boundary
or partial-block entry. The block theorem supplies the original complete
transport predicate, including its matrix/inverse identities, singleton
image, heavy multiplicities, marked point, family-local target and global
destination bounds. It does not replace those predicates by a weaker address
test. Actual representative semantics and the compact-address equality are
supplied by their separate checked theorems.
