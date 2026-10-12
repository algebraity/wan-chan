# Checked satisfiability of the necessary prefix/output profile

The necessary joint prefix/output instance is satisfiable. This result does
not provide the input factors or a tensor decomposition. It therefore
establishes no rank bound for P_6(2).

The search started at 2026-10-11T16:01:51.410203Z and stopped at
2026-10-12T01:05:57.041217Z, after 32,645.631 seconds, with status
`PROFILE_SAT_VERIFIED`. The [search manifest](status.json) records the
unchanged original instance: 4,236 variables, 430,961 clauses and 128
primary bits, with no added packets. Its DIMACS SHA-256 is
`71a7492fdfa847adc1adb694c78c0b9b24c0cd0fd120905fa31593c8ed7ea419`.

The [complete Boolean model](sat_model.json) contains one signed literal
for each variable: positive means true and negative means false. A fresh
execution of the [saved-model checker](../../../code/P_6_2/verify_prefix_profile_sat.py)
authenticated every original artifact and implementation hash in the
manifest, reconstructed the original clauses, and checked the complete
assignment against every clause. The [verification record](sat_verification.json)
binds the exact manifest, model, witness and checker bytes.

The [mathematical witness](witness.json) has prefix words
`[143, 62, 151]` and tail output words
`[27, 31, 78, 83, 90, 105, 119, 153, 166, 180, 210, 216, 234]`.
Each eight-bit word uses coordinate zero as its least significant bit.
The checker recomputes all 255 nonzero-coordinate output weights, checks
every unconditional lower bound and all 342 prefix-conditioned bounds,
and requires exact equality with the saved witness. The tail words are
sorted as whole words; the three prefix words retain their original order.

From the repository root, reproduce the check without a solver or any
private cache:

```sh
python3 -B code/P_6_2/verify_prefix_profile_sat.py
```

The existing [complete Lean projection](../../../lean/P_6_2/prefix_refined_output_profile_projection/Complete.lean)
and its [semantic explanation](../../../lean/P_6_2/prefix_refined_output_profile_projection/semantics.md)
show that every ordinary full-polynomial formula of length at most sixteen
maps to this necessary condition. Satisfying the condition does not
reverse that implication. The analytic graph exclusions used in the
candidate rank-seventeen proof require additional compatibility conditions.
