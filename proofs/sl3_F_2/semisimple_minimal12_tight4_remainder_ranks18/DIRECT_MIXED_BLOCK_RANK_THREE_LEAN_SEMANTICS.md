# Same-original off-radical row ranks at most three

The completed source gate proves the canonical actual `sl3(F2)` statement: for any original decomposition `D` of the actual trace tensor, if the selected middle family has twelve live slots on the radical at `x=64` and point weight four, then one equivalence `e : Fin8 ≃ tightRemainder D` identifies the eight original remainder slots, and **both** matrices of their first/third evaluations on `Z=[2,8,16,32]` have rank at most three. The theorem retains the same original slot equivalence for both outer families. The length `r` is arbitrary.

There is no independently assumed full remainder rank six, row-space disjointness, rank-splitting identity, intrinsic live floor, or at-most-eighteen premise. This is a necessary local bound, not a complete tight-four classification or exclusion.

## The generic original-family argument

`MixedBlockRankThree.lean` supplies three public lemmas. Its eight pair rows are the original products of the two three-dimensional factor families. The alternating-volume identity implies their span contains the alternating slice space, hence their rank is at least five by the inherited `productSpan_dim_ge_five`. For any additional projection `Z`, the zero tensor identity is evaluated in all nine pair coordinates to prove the exact matrix product `projectedThirdRows F Z * suppliedPairRows F.a F.b = 0`. The original eight columns are neither replaced nor normalized. The matrix kernel inequality bounds the sum of these two ranks by eight, so the projected original third-row matrix has rank at most three.

## Actual extraction and both outer families

`CanonicalMixedBlockRows.lean` checks the actual zero block `tau.map quotientRows quotientRows offRadicalRows=0` with a closed kernel proof. It takes the inherited exact eight-slot expression `originalEight D (tightRemainder D) e quotientRows`; the inherited whole-original support argument removes every term outside that same remainder from the quotient block. Its evaluation on the inherited reversed third quotient is the actual alternating tensor with the recorded mode permutations. Applying the generic matrix-kernel argument gives the third-family bound. Applying it to the whole original outer swap `D.swap12.swap23.swap12` gives the first-family bound with the same middle family, the same remainder set and the same `e`.

Live twelve and point weight four are used only to derive the remainder cardinality eight for the joint existential theorem. The one-family bound is parametrized by any equivalence to that original remainder and needs actual evaluation and own point four. The individual full covectors and all off-radical lifts remain original.

## Accepted artifacts and exact scope

The receipt is [`direct_mixed_rows_verification.json`](../../../lean/sl3_F_2/semisimple_minimal12_tight4_remainder_ranks18/direct_mixed_rows_verification.json) with SHA256 `71d20962c3c30ec0b057db603ea8d75d99110ad5c9d1a919b94a03ae5150091a`. It stopped at `2026-10-16T21:07:42.788331+00:00`. Two fresh sources passed; the recorded whole stage duration 1027.728078 seconds includes waiting on the shared compiler/memory gates. Actual compiler durations were 7.487514 seconds in total. All six exact public axiom gates are precisely `propext`, `Classical.choice`, and `Quot.sound`; new native assumptions are zero.

The source and object hashes, original prerequisite receipt, inherited local source/object inventory, compiler/manifest pins and separate logs are retained in the receipt. The two accepted sources and their verifier are frozen. Separate peer review is requested without a duplicate build.

This gate does not establish the 59-frame cover, the residual-pencil finite cover, exact projected pair rank five, the six local cores, the outside completion contradiction, whole SEM12 exclusion, any new production cut, or the global exact rank. The certified global interval remains 18–19.
