# Independent necessary prefix-profile SAT review

The saved complete assignment satisfies the original necessary joint
prefix/output instance: 4,236 variables, 430,961 clauses and 3,760,452 signed
literals, with no added packets. Its DIMACS SHA-256 is
`71a7492fdfa847adc1adb694c78c0b9b24c0cd0fd120905fa31593c8ed7ea419`.
The [immutable receipt](agent4_binding.json) binds the exact public manifest,
model, witness, implementation, mathematical certificates and review bytes.

The [independent checker](independent_verify.py) authenticates the pinned
artifacts and reconstructs the ordered clauses with the public encoder. It
uses its own literal evaluator to check every clause and rejects missing,
duplicate, zero or out-of-range assignment literals. A separate manual
eight-bit dot-product evaluator recomputes all 255 weights and checks the
original 255 unconditional and 342 guarded conditional records directly from
their unchanged certificate JSON. It does not call the production model or
word checker.

The decoded prefix words are `[143, 62, 151]`. The thirteen sorted tail words
are `[27, 31, 78, 83, 90, 105, 119, 153, 166, 180, 210, 216, 234]`.
These are the actual output coordinates one through eight, with the first
coordinate as the least significant bit. The checker verifies all 3,315 tail
mask atoms, 765 prefix mask atoms and 156 unsigned-comparison states. Together
these independently identify every one of the 4,236 assignment bits from the
displayed words and their comparison states. All weights equal the
[saved mathematical witness](../../../results/P_6_2/prefix_refined_output_profile/witness.json).

The [published verification](../../../results/P_6_2/prefix_refined_output_profile/sat_verification.md)
records the search and its complete Boolean model. The independent check
starts no solver or Lean compiler. Reproduce it from the repository root with:

```sh
python3 -B proofs/P_6_2/prefix_refined_output_profile_sat_verification/independent_verify.py
```

The existing [checked projection](../../../lean/P_6_2/prefix_refined_output_profile_projection/Complete.lean)
and [semantic explanation](../../../lean/P_6_2/prefix_refined_output_profile_projection/semantics.md)
prove the forward implication from an ordinary full-polynomial formula of
length at most sixteen to this condition. The satisfying assignment supplies
only necessary prefix/output data. It supplies neither independent input
factor family nor the full tensor coefficient equations, and therefore gives
no tensor formula or rank bound. Complete analytic graph exclusion and the
final ordinary-rank composition remain separate obligations.
