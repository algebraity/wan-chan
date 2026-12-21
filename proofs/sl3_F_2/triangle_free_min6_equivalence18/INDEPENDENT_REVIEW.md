# Independent review of the two coordinate classes

The explicit witness packet correctly reduces the complete336 normalized
code cover to exactly two coordinate-equivalence classes. It does not use
the external catalogue. Generic Lean composition and complete physical
orientation coverage remain pending.

Each witness gives a genuine permutation of all eighteen coordinates and
an invertible eight-dimensional binary basis map. Its eight displayed row
identities prove inclusion of the transformed source basis in the target
code. Invertibility and equality of dimensions then prove equality. No
graph-isomorphism computation or canonicalizer is trusted. The targets are
covered cases0 and2. They are inequivalent because their numbers of
weight-six words are nineteen and twenty, and coordinate permutations
preserve these counts.

[independent_audit.py](independent_audit.py) independently checked every
permutation, every basis map, all2,688 row identities and all86,016 word
images. It reconstructed the two canonical column lists directly from
their generator matrices and confirmed all source hashes. All336 cases
map to one of the two targets:240 to the nineteen-word code,96 to the
twenty-word code. Exact results are in
[independent_audit.json](independent_audit.json).

The tensor use of a coordinate permutation must move whole summands, with
the same permutation in all three families. The code-basis change is not
assumed to preserve the physical trace tensor. Instead an arbitrary GL8
orientation remains free in a complete query. The fixed canonical column
order cannot be combined with an additional generic whole-term lexicographic
constraint unless coverage is separately proved. The authored README
states both restrictions correctly.
