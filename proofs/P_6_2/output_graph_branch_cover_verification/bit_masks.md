# Natural-number masks for finite branch coverage

This implements the finite-set operations in [the branch-cover proof](proof.md). A natural number represents a subset of the 2,048 packed output words: word `v` belongs precisely when bit `v` is one. Bitwise AND and OR represent intersection and union. Consequently the checked equality `S AND K = S` implies that every member of the survivor set `S` belongs to the child-image set `K`. This implication does not require any bound on the unused higher bits.

For each `k` from zero to ten, let `L_k` have bit `v` equal to one precisely when `v < 2048` and bit `k` of `v` is zero. Put `d = 2^k`. The operation

```
toggle_k(M) = ((M AND L_k) << d) OR ((M >> d) AND L_k)
```

exchanges the two halves of every consecutive block of length `2d`. At an index `v` whose bit `k` is one, only the first term contributes and its source index is `v-d`. At an index whose bit `k` is zero, only the second contributes and its source index is `v+d`. These indices are respectively `v XOR d`. Thus, for every `v < 2048`, membership in `toggle_k(M)` equals membership at `v XOR 2^k` in `M`, for an arbitrary natural mask `M`.

Applying these toggles at the set bits of an eleven-bit word `a` gives an XOR translation: its membership at `v` equals membership of the original mask at `v XOR a`. This follows by induction over the selected bit positions and associativity of XOR. The XOR sum of the selected powers of two is exactly `a`; this final eleven-bit identity and the literal half-block masks are finite kernel checks.

Translated color masks may be saved in arrays. Their use requires a checked equality to these translation operations, or an equivalent checked recurrence with the same proved membership semantics. The array exporter and its native calculations are not correctness premises. A branch checker intersects authenticated basis, independence, normalization, and selected translated color masks, then checks survivor inclusion in the saved child mask and the actual earlier-child prefix bindings. These operations implement exactly the local obligations in the generic proof.
