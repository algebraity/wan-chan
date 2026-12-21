# Independent review of actual Frobenius permutations

The closed Frobenius package preserves the actual ordinary multiplication
tensor of `F2[x]/(x^7)` under all six global factor permutations, with
the required two seven-coordinate output reversals. Its universal
coefficient and genuine quotient statements quantify arbitrary formula
length and retain independent input factors, arbitrary outputs, zero
terms and repeated terms. These statements provide construction
operations; they do not supply a shorter formula or exhaust an orbit.
The [original-component binding](agent4_frobenius_component_binding.json)
records this scope separately from any additional fresh Root gate.

The [analytic proof](proof.md) identifies a covector with an actual output
using the pairing `lambda(a*z)`, where `lambda` takes the coefficient of
`x^6`. In the actual monomial basis this pairing has matrix
`J(i,j)=[i+j=6]`. Hence `J` reverses all seven coordinates and `J^2=I`.
The top coefficient of the triple product is the symmetric tensor
`K(i,j,l)=[i+j+l=6]`. Truncation removes every degree above six;
there are no cyclic or wrap-around terms.

[Core.lean](../../../lean/T_7_2/ordinary_frobenius_permutations/Core.lean)
checks every actual index triple in the identity
`tensor i j l.rev = symmetricTensor i j l`. The equivalence between
ordinary and Frobenius coefficient equations reverses the original output
and uses the involution to recover every original coefficient. The six
permutation cases commute scalar products and preserve the same integer
degree sum. The complete table is, in order,
`012, 021, 102, 120, 201, 210`; finite kernel checks prove both that each
row is bijective and that every permutation is listed.

Precisely, an ordinary term `(alpha,beta,gamma)` first becomes the source
triple `(alpha,beta,Jgamma)`. New slot `i` takes source slot `p[i]`, and
the selected new output is reversed again. Both reversals are present
in the actual definitions. Applying one common `p` to every summand
reorders the complete exact trilinear identity; reversing its new output
recovers the same ordinary tensor `[i+j=k]`.

The original exactness premise matters. The result is preservation of an
exact complete formula under a global transformation. It does not state
that independently permuting individual terms preserves their sum, or
that these transformations are local `Equivalent` replacements of
arbitrary partial sums in the separate pair-construction chain.
Their composition with other justified construction operations preserves
exactness when the required premise holds at each stage.

[Words.lean](../../../lean/T_7_2/ordinary_frobenius_permutations/Words.lean)
defines actual bounded seven-bit reversal as
`sum_i bit_i(word)*2^(6-i)`. The all-128-word check proves this value is
unchanged by the bounded constructor's modulus. The coordinate theorem
identifies it with `J` at each of the seven coordinates. The first,
second and output word constructors are separately equated to their
vector meanings, including both reversals and leading zero bits.
The actual word coefficient and quotient theorems then follow for every
length. No native mask oracle is a hypothesis of those theorems.

[Complete.lean](../../../lean/T_7_2/ordinary_frobenius_permutations/Complete.lean)
proves the top-coordinate interpretation in the genuine quotient,
including the case when the first basis product vanishes by truncation.
It exposes preservation for any `Equiv.Perm (Fin 3)`, using the exhaustive
six-row table, and proves actual seven-bit reversal is an involution.
The quotient endpoint equates reconstructed coordinates with
`coordinates (fromCoordinates a * fromCoordinates b)` for every actual
input pair. It inherits the complete quotient/coefficient bridge; no
symmetry of the two input factors is assumed.

The read-only [independent verification script](verify_frobenius_bindings.py)
authenticates the accepted original Core, Words and Complete producer
scopes and their recursive five-source closure. It also checks 896
word-coordinate cases, 128 word involutions, all 2,058 actual
target/permutation cases and 48 scalar-product reorderings. As an
additional finite exercise it transforms the unchanged certified
eighteen-term witness under each common permutation, verifies 2,058
actual coefficient equations and all 98,304 transformed formula/input
pair evaluations. These native cases corroborate literal constructors;
the universal preservation claims are the kernel proofs.

The [original final receipt](../../../lean/T_7_2/ordinary_frobenius_permutations/complete_verification.json)
has SHA-256 `fd173bc0390f54d0c6fccf46f208fefc6ac0f912dfe3fc242035716490a4d539`.
Its complete five-source scope contains one fresh Complete command and
four exact original accepted object reuses. The original scopes retain
five distinct before-command manifests, ten actual imported
source/object tuples and thirty standard axiom reports. Original
successful object bytes and actual imported tuples are physically
rehashable; equality of sources is never used to infer equality of
objects. Only `propext`, `Classical.choice` and `Quot.sound` occur.

Lean is 4.34.1, commit `5045d0056413266e57c625dcd7c365b10e377c52`, and
mathlib is `d13f23b723b8a846827a245b89c10fc7d3f11612`.
The [formal semantic correspondence and reproduction](../../../lean/T_7_2/ordinary_frobenius_permutations/semantics.md)
gives a fresh-source check in a new empty build. No frozen pair,
normalization, packet or rank artifact is altered. This independent
review runs no compiler, solver or native construction search.
