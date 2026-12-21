# Exactly two coordinate classes in the triangle-free minimum-six cover

The complete336-lift cover from
[triangle_free_min6_lifts18](../triangle_free_min6_lifts18/README.md)
reduces to exactly two coordinate-equivalence classes. Their weight-six
counts are nineteen and twenty. This classification is derived from the
self-contained residual/lift proof and explicit equivalence certificates;
it does not assume completeness of the918-code catalogue.

The two canonical generator matrices are lift cases0 and2. Each contains
the weight-six row63 and seven lifted residual rows. Their eighteen
nonzero distinct generator columns, viewed in F2^8, are respectively

    [39,83,121,159,173,1,110,182,218,2,28,4,8,16,224,32,64,128],
    [39,83,121,159,235,1,110,182,218,2,28,4,8,16,224,32,64,128].

Only the fifth column differs. These are fixed coordinate orders for a
future tensor query; no generic whole-term lexicographic ordering may be
assumed after applying an unknown physical orientation.

For every one of the336 covered cases, `data.json` gives an explicit
permutation pi of its eighteen coordinates and an invertible row-basis
map H in GL8(F2). For every source generator row g_i, the certificate
checks

    pi(g_i) = sum_j H_(i,j) g'_j,

where g'_j are the corresponding canonical generator rows. Invertibility
of H proves equality of the two full codes after pi. These identities
are checked directly using binary arithmetic by `verify.py`; the method
used to discover the witnesses is irrelevant to correctness. The two
classes are inequivalent because a coordinate permutation preserves the
number of weight-six words and their counts differ.

Consequently every full-support binary[18,8,>=6] code without a weight-six
additive triple is equivalent to one of these two codes. In an actual
ordinary tensor decomposition, the coordinate permutation simply
permutes whole rank-one terms. Its simultaneous action on the two other
factor families preserves the tensor sum. The selected first-family
orientation relative to physical input coordinates remains an arbitrary
GL8 map and must be retained in any complete query.

The classification closes the code-equivalence step, not the physical
orientation step. Generic Lean coverage remains pending; no solver
packet or unrestricted rank19 result is asserted here.
