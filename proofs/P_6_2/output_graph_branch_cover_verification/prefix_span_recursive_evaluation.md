# Exact recursive evaluation of the packed prefix span

The original `prefixSpanNat(p,d,q)` in `PackedPrefix.lean` XORs eight terms,
indexed by i=0 through 7. Term i is `(p >> (11*i)) mod 2048` when i<d and bit i
of q is one, and is zero otherwise. Thus it ignores every index at least
min(d,8). This fixed eight-element construction can be replaced by an exact
recursive computation; this is an evaluator equality, not an additional code
or tensor constraint.

For natural p,d,q define F recursively in d as follows:

    F(p,0,q) = 0.
    F(p,d+1,q) = 0                         if q=0;
                 ((p mod 2048) if q is odd else 0)
                   XOR F(p >> 11,d,q >> 1) otherwise.

The equality to prove, without bounds on any of the three natural arguments,
is

    prefixSpanNat(p,d,q) = F(p,min(d,8),q).

First establish, by induction on n, that F(p,n,q) is the XOR over indices
0≤i<n of `(p >> (11*i)) mod 2048` multiplied by the Boolean selector for bit i
of q. Here multiplication by a Boolean means choosing the term or zero. If
q=0, every selector is zero, which justifies the early return. Otherwise the
recursion separates index zero from the remaining indices. Bit zero is one
exactly when q is odd. For each remaining index i, the shift identities give

    bit_i(q >> 1) = bit_(i+1)(q),
    (p >> 11) >> (11*i) = p >> (11*(i+1)).

The first follows from the definition of binary digits, and the second from
associativity of right shifts and 11+11*i=11*(i+1). The induction hypothesis
therefore identifies all remaining terms exactly. XOR has zero as its neutral
element and is associative, so the recursive grouping has the same value as
the original left fold. This proves the asserted finite-XOR description.

Put n=min(d,8). In the original eight-element fold, precisely the indices
below n can contribute: for i<8, i<d is equivalent to i<n. Every other term
is zero. Deleting those neutral terms and applying the description of F proves
the displayed equality, including d=0, d≥8, q=0, and queries with higher bits.
It does not require the packed prefix to satisfy any depth bound.

`rowQueries` maps each saved selected q to the pair
`(prefixSpanNat(p,d,q), weight(2^d+q))`. Substitute the evaluator equality in
its first component, leaving the weight index and value unchanged. Array-map
extensionality gives equality of the complete query arrays, in their original
order. Substituting that array equality in `NatRows.rowCheck` or
`PayloadRows.payloadRowCheck` gives identical Boolean results. The row depth,
packed-prefix bound, every reference bound, descriptor comparison, actual
weight, child-candidate array, transition reference and edge conjunction are
all retained. Consequently acceptance computed with the recursive span
implies the exact original predicate at the same row, and the existing block,
parent-binding and case-exclusion theorems apply unchanged.

Only a kernel-checked evaluator equality and its substitution theorem justify
using this computation. A native speed measurement is not a premise. The
candidate reduces the repeated fixed eight-entry construction, especially
for q=1, where it reads one eleven-bit prefix image and then stops; no timing
improvement is asserted by this proof.
