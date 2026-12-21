# Ordinary pair transformations for the actual T₇ tensor

The [analytic proof](../../../proofs/T_7_2/ordinary_pair_transformations/proof.md) is formalized for the actual seven-coordinate spaces over `F2 = ZMod 2`. Every represented coefficient has target `[i+j=k]`, including the zero products of degree at least seven. The two input factors remain independent. Arbitrary list length, zero factors and repeated triples are permitted.

[Semantics.lean](Semantics.lean) defines complete triples, their coefficient sum and `Equivalent` as equality at every actual coordinate triple. Its list-to-`Fin length` conversion proves `Exact` equivalent both to the ordinary coefficient equations and to reconstruction of multiplication in `F2[x]/(x^7)`. Permuting complete triples and replacing any coefficient-equal contiguous sublist preserve this semantics.

[Flips.lean](Flips.lean) proves both ordered XOR replacements and their involutions for each of the three possible shared-factor slots. Its finite scalar identity and vector cancellation proofs work even when a replacement becomes zero. Choosing the shared slot changes which actual coordinate is factored out; it does not impose any symmetry on the target tensor. [MaskArithmetic.lean](MaskArithmetic.lean) identifies addition of actual seven-bit vectors with the native bounded word XOR, including its exact value without overflow.

[Compression.lean](Compression.lean) proves deletion of any term with a zero factor, the three two-shared-factor merges, and replacement of any complete equal-factor group by a factorization of its actual remaining-slot seven-by-seven matrix. `matrix_rank_factorization` constructs the new factors from a basis of the column space. `fixed_group_compression` gives exactly `Matrix.rank` replacement pairs, also when that rank is zero. The actual resulting list length is the old length minus the selected group size plus that matrix rank; the separate length lemmas prove strict shortening when fewer terms replace the group. [Complete.lean](Complete.lean) also permits deletion of a group whose common factor is zero.

[BasisChanges.lean](BasisChanges.lean) kernel-checks all six invertible binary two-by-two matrices and their two-sided inverses. For `M = B*C.transpose`, the identity `(B*S)*(C*T.transpose).transpose = M` follows from `S*T = 1` and gives replacements in each actual shared slot. When the original two columns of both `B` and `C` are independent, `unique_two_column_factorization` proves every other two-column factorization of this same matrix is obtained from a unique invertible `S`. Checked left inverses construct that change directly. `complete_two_term_replacements` identifies the six resulting ordered pairs exactly with the original pair, its swap, the two ordered flips and their swaps. Thus there are three unordered replacements. This classification explicitly assumes equality of the remaining-slot matrix and independence of the original columns. A zero common factor is handled by deletion and does not supply a matrix equality from tensor equality alone.

[Ranks.lean](Ranks.lean) proves that the independent case has matrix rank two, and that dependence of either remaining column pair gives rank below two. The general compression theorem therefore provides a strictly shorter replacement in the dependent case.

`ConstructionStep` in [Complete.lean](Complete.lean) is either a permutation of complete triples or a local replacement with proved coefficient equality. `ConstructionChain` is its reflexive transitive closure. `finite_sequence_preserves`, `construction_preserves_coefficients` and `construction_preserves_genuine_quotient` prove that any finite chain of these justified operations preserves all 343 actual coefficient equations and genuine quotient multiplication. Reverse merging is also permitted by symmetry of coefficient equality. The concrete flip, merge, zero-deletion and group-compression theorems supply the required local equality premises.

[complete_verification.json](complete_verification.json) authenticates the complete nine-source project closure. The final module is freshly compiled with genuine before-command source pins and exact regular imported-object commitments, rehashed after completion; its eight dependencies are exact accepted source/object reuses with references to their successful original producers. The seven new modules each have a separate successful producer receipt: [semantics](semantics_verification.json), [flips](flips_verification.json), [compression](compression_verification.json), [basis changes](basis_verification.json), [ranks](ranks_verification.json), [mask arithmetic](mask_verification.json), and [complete chains](complete_verification.json). All reported theorem axioms are confined to `propext`, `Classical.choice` and `Quot.sound`. The toolchain is Lean 4.34.1, commit `5045d0056413266e57c625dcd7c365b10e377c52`, with mathlib revision `d13f23b723b8a846827a245b89c10fc7d3f11612`.

These are universal coefficient-preserving construction tools. They establish no improved upper bound, no global lower bound, and no formal exhaustion of a native move component. Any newly proposed literal witness requires a separate exact coefficient and quotient certificate. The reproducible [native identity checks](../../../proofs/T_7_2/ordinary_pair_transformations/verify_native_identities.py) corroborate the constructors on stated finite examples; the universal equalities above come from the Lean proofs.

A fresh public-source reproduction, with no accepted-object reuse, is:

```sh
python3 code/T_7_2/verify_formalizations.py \
  --target T_7_2/ordinary_pair_transformations/Complete.lean \
  --build .work/reproduce_T7_pair_transformations/olean \
  --output .work/reproduce_T7_pair_transformations/verification.json
```

Use a new empty build and output path. This checks the entire actual project closure and leaves the solver state unchanged.
