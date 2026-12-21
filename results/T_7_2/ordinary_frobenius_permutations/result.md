# Verified Frobenius slot permutations for ordinary T_7(2) formulas

All six Frobenius slot permutations preserve an exact ordinary formula
for the actual algebra `F2[x]/(x^7)`, at every natural formula length.
The factors remain independent, outputs are arbitrary, and zero and
repeated terms are permitted. These are length-preserving construction
identities, with no improved rank bound or shorter literal witness.

The [analytic proof](../../../proofs/T_7_2/ordinary_frobenius_permutations/proof.md)
uses the nondegenerate pairing given by the coefficient of `x^6` in a
product. Its matrix is the seven-coordinate reversal `J`, with `J^2=I`.
After reversing the output, the actual tensor is `[i+j+l=6]`, invariant
under all permutations of its three slots. Products above degree six
still vanish; no different quotient or wrap-around convention is used.

For each term, form `(alpha,beta,Jgamma)`. Apply the same one permutation
to every term, then reverse the selected new output factor once more.
The exact lexicographic order is `012,021,102,120,201,210`.
This convention requires both output reversals; it does not permit a
separate arbitrary permutation for each summand.

[Core.lean](../../../lean/T_7_2/ordinary_frobenius_permutations/Core.lean)
proves reversal involution, the actual symmetric tensor identity,
exhaustive enumeration of the six permutations and coefficient and
genuine quotient preservation. [Words.lean](../../../lean/T_7_2/ordinary_frobenius_permutations/Words.lean)
binds exact seven-bit reversal, including leading zero bits, to the
three transformed factor constructors for every word below 128.
[Complete.lean](../../../lean/T_7_2/ordinary_frobenius_permutations/Complete.lean)
exposes universal endpoints for arbitrary slot permutations and proves
that the top coordinate of the genuine quotient triple product is the
actual symmetric tensor. The [semantic correspondence](../../../lean/T_7_2/ordinary_frobenius_permutations/semantics.md)
explains the complete coefficient, word and quotient interpretations.

The [five-source release audit](formal_verification.json) contains three
fresh successful kernel commands and two authenticated original
quotient/mask objects. Sources and actual imports are pinned before
each command and rehashed afterward. All five actual object byte strings
match their accepted original producers. The accepted reports use only
`propext`, `Classical.choice` and `Quot.sound`.

The [original-component review](../../../proofs/T_7_2/ordinary_frobenius_permutations/agent4_frobenius_review.md)
and [binding](../../../proofs/T_7_2/ordinary_frobenius_permutations/agent4_frobenius_component_binding.json)
retain the original producer scope. The separate
[release review](../../../proofs/T_7_2/ordinary_frobenius_permutations/agent4_frobenius_release_review.md)
and [immutable release binding](../../../proofs/T_7_2/ordinary_frobenius_permutations/agent4_frobenius_release_binding.json)
also authenticate the actual fresh release gate, its original input
manifests and all five original/fresh object comparisons. Independent
finite checks verify all six transformed versions of the unchanged
eighteen-term witness, with 343 coefficients and 16,384 actual input
pairs per version. The universal preservation theorem comes from Lean.

Fresh reproduction from public sources requires the pinned Lean and
mathlib versions in the [common instructions](../rank17/reproduce.md):

```sh
python3 -B code/T_7_2/verify_formalizations.py \
  --target T_7_2/ordinary_frobenius_permutations/Complete.lean \
  --build .work/reproduce/T_7_2/frobenius-permutations/olean \
  --output .work/reproduce/T_7_2/frobenius-permutations/verification.json
```

Use new empty build and output paths. The historical independent release
check additionally requires the retained original objects and manifests:

```sh
python3 -B proofs/T_7_2/ordinary_frobenius_permutations/verify_frobenius_release.py
```

These identities can be used alongside the
[verified pair transformations](../ordinary_pair_transformations/result.md).
Any proposed shortened formula still needs its own complete literal and
quotient certificate. The certified rank interval remains sixteen to eighteen.
