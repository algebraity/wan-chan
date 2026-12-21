The short actual FLAG profile `(5,6,5)` obstruction is proved by
`Sl3Rank.Sl3.FlagSix.flag_impossible` in [Main.lean](Main.lean). Its only
hypotheses are an actual ordinary decomposition `D.eval=tau`, `r≤18`, membership
of the input in the twenty-one `flagsL`, and the three point weights 5,6,5.
Zero factors, repeated factors, and all full-factor extensions are allowed.

The exact qualified axiom set is the three standard Lean axioms plus the
previously certified FLAG restriction premise
`Sl3Rank.Sl3.verify_E12_t12._native.native_decide.ax_1_1`. This adds no native
premise. The generic seven-slot contradiction and all new finite checks use only
the three standard axioms. The retained older 57,071-list negative leaf is not
used.

The actual same-decomposition construction is explicit. `ActualBlocks` and
`ActualLines` give the common five-slot block, the six active middle slots, the
seven remaining slots, and the two nonzero opposite radical lines. They do not
assume those lines differ. `ActualBSpan` proves that the remaining middle
restrictions span all three quotient coordinates, using the actual two-U
alternating slice space and its rank-two one-row images. `ActualAugmented`
retains every remaining product and aggregates the six active products into one
extra product on the two lines. `ActualRankFive` derives augmented AC span
exactly five: the true Alt3 pair space gives the lower bound, and the zero
U-cube with the three independent middle rows gives the upper bound. No rank or
catalogue premise is left to a caller.

The frozen [P5 classifier](P5_CLASSIFICATION.md) applies to this augmented
family. It checks every possible two-dimensional sigma-image basis in Lean and
uses the necessary product-span dimension five to identify one of seven
six-point spaces. In each, every five product types are independent and the
sixth has the equal-coefficient relation. Nonzero products have distinct
ordered factors. In particular the two augmented opposite lines differ.

`AugmentGroups` groups the zero U-cube identity by these six types. The five
non-distinguished groups have a common middle-factor sum h. If h were zero,
rank five would require at least four present non-distinguished groups; every
such group would require two nonzero middle factors, exceeding seven slots.
Thus h is nonzero and all five groups occur. `NonDistinguished` preserves the
unnamed zero-product and distinguished-type slots, and proves both opposite
factors are fixed on each named group by uniqueness of nonzero binary rank-one
factors.

Quotient the first factor by its active line and the middle factor by h. Each
of the five group sums then vanishes. `PartialGroups` and `GenericGroups` give
projected span dimension at most `7−5=2`, without dropping any unnamed slot.
`DoubleMaps` proves the actual Alt3 double-quotient image has dimension three
when the two killed lines differ (all forty-nine binary line pairs are checked
by kernel reduction). `ActualQuotients` puts this actual image inside the
seven-slot projected span: the common five-block and the active line block
vanish under this precise projection. Consequently h equals the first active
line. The CB projection likewise forces h to equal the other line, a
contradiction. This is `DoubleQuotient.seven_impossible`.

`Canonical` instantiates every generic premise from the same actual D. `Main`
uses actual conjugation maps to cover all twenty-one FLAG inputs; the
near-five minimal thirteen-live normal form forces r=18 whenever r≤18, giving
the public at-most-eighteen theorem. No independent coordinate normalization,
minimality, nonzero-factor, or factor-distinctness hypothesis is introduced.

[verification.json](verification.json) pins all ninety Lean sources (seventy
already frozen P5 sources and twenty subsequent sources).
[The reproducer](../../../code/sl3_F_2/verify_flag_six_double_quotient18_lean.py)
hash-checks every source and recompiles the twenty subsequent sources into an
isolated package overlay, followed by explicit actual and generic theorem
aliases. The P5 source/leaf verification remains separately frozen in
[p5_verification.json](p5_verification.json).

This is a local full-completion obstruction. It supplies a dependency of the
pending universal no-FLAG-five composition. It does not prove tensor rank
nineteen, change the certified interval 18–19, or assert a stronger intrinsic
FLAG restriction rank. Production admission remains with the root agent.
