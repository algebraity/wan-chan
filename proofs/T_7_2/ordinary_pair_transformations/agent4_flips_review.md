# Independent review of list semantics and ordinary pair flips

The accepted modules prove that either flip orientation in any of the
three actual factor slots preserves an ordinary T7 formula, under its
explicit common-factor premise. Both moves are involutions on the ordered
pair. The [immutable scoped binding](agent4_flips_binding.json) authenticates
the actual sources, successful producer objects, import manifests and
native corroboration. It certifies these completed identities without
asserting a seventeen-term witness or completeness of a construction search.

[Semantics.lean](../../../lean/T_7_2/ordinary_pair_transformations/Semantics.lean)
uses a list of triples with independent `first`, `second` and `output`
vectors. A coefficient is exactly `first i * second j * output k`.
`Exact` requires the sum at every one of the 343 actual coordinate triples
to equal the unchanged truncated tensor. In particular products of degree
at least seven have zero output; there is no cyclic wraparound or output
projection. `coefficient_sum_fin` identifies list sums with the indexed
ordinary formula using `Fin ts.length`, with no out-of-range default.
`exact_iff_coefficients` is an unconditional equivalence to the original
ordinary coefficient equations. `exact_iff_genuine_quotient` directly
identifies this with actual multiplication in the quotient via the
baseline's coordinate/from-coordinate maps.

The list types and identities allow empty lists, arbitrary zero factors
and repeated terms; they do not assert that an empty list represents T7.
The first and second families remain independently chosen input covectors
and the third remains the output vector. Reflexivity, symmetry and
transitivity of coefficient equivalence, `exact_of_equivalent`, complete
triple permutations and replacement inside a front/back context provide
the formal composition rules. An arbitrary selected group may be moved
into such a context by a permutation of complete triples. No operation
permutes the three tensor slots or identifies the input families.

[Flips.lean](../../../lean/T_7_2/ordinary_pair_transformations/Flips.lean)
requires actual vector equality of the selected common factor, through
`Shared slot x y` for `slot : Fin 3`. With a common first factor the
replacement is

```text
(a,b,c),(a,d,e) -> (a,b,c+e),(a,b+d,e).
```

The coordinate expansion cancels the cross term twice in characteristic
two. The other two constructors fix the common second or output factor
and apply the same scalar identity in their actual coordinate positions.
They do not apply a symmetry to the tensor. `reverseFlip` first exchanges
the selected inputs to the flip and then exchanges its two results, so
it provides the other ordered orientation. `flip_preserves` and
`reverse_flip_preserves` prove both identities for every actual coordinate.
The two involution theorems use the same `Shared` premise and binary vector
addition cancellation. Distinctness, nonzero factors, linear independence
and minimal length are not additional premises.

The read-only [native identity checker](verify_native_identities.py)
independently matches the literal three-slot constructors and reverse
orientation, checks 192 scalar coefficient cases and 192 ordered-pair
involution cases, and uses seven-bit XOR for pointwise binary addition.
It independently rechecks the unchanged
[eighteen-term witness](../rank_18_upper_bound/witness.json) at all 343
coefficients and all 16,384 actual input pairs. That witness has two,
one and four shared-factor pairs in the first, second and output slots,
respectively. Both orientations of all seven pairs give fourteen actual
replacement tests with 4,802 coefficient checks. They all retain eighteen
positions and the same actual tensor. These finite tests corroborate the
binary interpretation and do not replace the universal kernel theorems,
run a construction search, or provide a new shorter certificate.

The [physical binding checker](verify_flips_bindings.py) authenticates
the original successful
[three-source semantics audit](../../../lean/T_7_2/ordinary_pair_transformations/semantics_verification.json),
SHA-256 `7cd0619b909d0c6e1df091a9b1b14446125662b04a1c7ecf1352f15c0a6e3034`,
and [four-source flips audit](../../../lean/T_7_2/ordinary_pair_transformations/flips_verification.json),
SHA-256 `e26f558ccd6584040fd37ac8f5fb1271a3d9b13c38ab1d5476a2124830d79201`.
Each has one fresh successful target command and exact original accepted
object reuses for its remaining sources. Sources, actual original producer
objects, copied objects, unique original before-command manifests, and
imported source/object tuples are physically rehashed. The scopes contain
three/six actual import tuples and fifteen/twenty standard axiom reports,
respectively. Their provenance is complete; source equality is not used
to infer object equality. Only `propext`, `Classical.choice` and
`Quot.sound` occur in the accepted reports. Lean is 4.34.1, commit
`5045d0056413266e57c625dcd7c365b10e377c52`, with mathlib revision
`d13f23b723b8a846827a245b89c10fc7d3f11612`.

The broader [analytic proof](proof.md) also describes zero deletion,
merges, whole-group rank compression, and GL2 basis changes. Those are
outside this immutable two-module release scope and require their own
accepted source/audit bindings. In particular the classification of
invertible two-by-two changes is distinct from completeness of arbitrary
rank-two factorizations, and neither would imply that all shorter tensor
formulas are reachable by flips. A concrete seventeen-term upper bound
still needs its literal ordinary witness, all actual coefficient equations
and quotient interpretation verified. This review changes no search state,
runs no Lean or solver process, and makes no rank exclusion claim.
