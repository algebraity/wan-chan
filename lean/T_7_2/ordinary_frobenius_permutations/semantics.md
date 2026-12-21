# Actual Frobenius factor permutations for T₇

The checked identities preserve ordinary formulas for the actual algebra `F2[x]/(x^7)` under all six Frobenius factor permutations. They quantify every natural formula length, retain independent input factors and arbitrary outputs, and permit zero and repeated factors. The summand index `Fin r` is unchanged, so each transformation preserves length.

The [analytic proof](../../../proofs/T_7_2/ordinary_frobenius_permutations/proof.md), with SHA-256 `16d2ca7cf5dd5fa7275bd6f55da338251c9ff443d6b8d0d1cf950c82f7891818`, precedes this separate formalization. No source from the frozen ordinary-pair proof is changed or imported. Both developments use the same actual quotient and complete seven-bit coordinate conventions.

[Core.lean](Core.lean) defines `reversal v i = v i.rev`; on `Fin 7` this is exactly coordinate `6-i`. `reversal_involution` proves `J² = I`, and `reversal_injective` gives the nondegenerate coordinate identification. The finite kernel check `actual_tensor_reversal` proves, for every actual index triple, `tensor i j (J l) = [i+j+l=6]`. The symmetric tensor therefore has no cyclic or wrap-around terms.

`coefficient_iff_frobenius` proves that the complete ordinary coefficient equations for `(u,v,w)` are equivalent to the trilinear coefficient equations for `(u,v,Jw)`. It uses reversal twice to recover every original output coefficient. `frobenius_permutation` then proves invariance of these equations for all six slot permutations: each reordered scalar product is rearranged by commutativity, and the actual target is unchanged by permuting its integer degree sum. `actual_coefficient_preservation` reverses the selected new output slot and returns to the genuine multiplication tensor `[i+j=k]`.

The exact six-row table is `(0,1,2), (0,2,1), (1,0,2), (1,2,0), (2,0,1), (2,1,0)`. `six_are_permutations` kernel-checks that each row is bijective. `all_permutations_listed` kernel-checks that every `Equiv.Perm (Fin 3)` occurs. Thus the six-case proof has exhaustive permutation scope. The table matches the lexicographic order of the native Python and C++ construction tools.

For each ordinary term the convention is precisely: form source factors `(alpha,beta,Jgamma)`; choose new slot `i` from source slot `p[i]`; apply `J` to the reordered third factor for the actual new output. There is an output reversal before reordering and another after selecting the new output. A plain permutation of `(alpha,beta,gamma)` would have a different meaning. The formulas in these modules use the stated two reversals.

[Words.lean](Words.lean) checks the exact seven-bit sum `J(m) = sum_i bit_i(m)*2^(6-i)` for all 128 words. `reverse_word_value` proves the modulo in the bounded constructor changes no valid value, and `reverse_mask` proves equality with actual vector reversal. `first_words_exact`, `second_words_exact` and `output_words_exact` bind every native word constructor to its corresponding actual transformed factor. `word_coefficient_preservation` and `word_quotient_preservation` then prove its actual coefficient and quotient meanings for arbitrary length.

[Complete.lean](Complete.lean) proves `quotient_triple_top`: the top coordinate of `(basis i*basis j)*basis l` in the genuine quotient is exactly `[i+j+l=6]`. It uses actual nilpotent basis multiplication, including the vanishing case when the first product has degree at least seven. `arbitrary_permutation_coefficients` and `arbitrary_permutation_quotient` expose the universal result for any permutation of the three factors. The latter conclusion is equality of reconstructed coordinates with `coordinates (fromCoordinates a * fromCoordinates b)` for every pair of actual input vectors. This inherits the previously proved complete quotient/coefficient equivalence and does not assume a symmetric decomposition. The checked word reversal is also an involution.

The exact successful producer receipts are [core_verification.json](core_verification.json), [words_verification.json](words_verification.json) and [complete_verification.json](complete_verification.json). The final receipt authenticates the complete five-source project closure: the two original quotient/mask sources and these three new sources. Each new module has a genuine before-command source pin and an exact regular imported-object manifest, rehashed after compilation. Reused objects are tied to the exact successful original source/object producer records. Every reported axiom is in `propext`, `Classical.choice` and `Quot.sound`.

The toolchain is Lean 4.34.1, commit `5045d0056413266e57c625dcd7c365b10e377c52`, with mathlib revision `d13f23b723b8a846827a245b89c10fc7d3f11612`. A fresh public-source reproduction is:

```sh
python3 code/T_7_2/verify_formalizations.py \
  --target T_7_2/ordinary_frobenius_permutations/Complete.lean \
  --build .work/reproduce_T7_frobenius_permutations/olean \
  --output .work/reproduce_T7_frobenius_permutations/verification.json
```

Choose a new empty build and output path. These identities provide construction tools and actual tensor symmetries. They introduce no solver constraint, establish no shorter witness, and prove no completeness or exhaustion of a native formula orbit. Any proposed improved upper bound still requires a separate literal coefficient and genuine quotient certificate.
