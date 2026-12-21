# Closed input multiplicity bounds in the actual T7 residual

**Status: CHECKED.** [core_verification.json](core_verification.json) authenticates the complete forty-six-source closure of [Core.lean](Core.lean), with one fresh command. [input_verification.json](input_verification.json) authenticates the complete forty-seven-source closure of [Inputs.lean](Inputs.lean), adding one fresh command. All remaining dependencies are exact accepted source/object reuses. Unique actual before-command manifests and their embedded tuples have been preserved and rehashed; sources and imported objects stayed unchanged. The endpoints use only `propext`, `Classical.choice` and `Quot.sound`.

The input part of [the complete mathematical proof](../../../proofs/T_7_2/residual_hyperplane_multiplicities/proof.md) transports the closed actual T6 kernel-support bound by four genuine unit isotopies. The corresponding first covector masks are 4,5,6,7, and the already checked T6 normalizer indices are 0,10,22,31. `transformed_active_exact` checks, for every actual six-coordinate covector, that activity on the transformed kernel basis is exactly being outside `{0,h}`. `first_support` applies the existing actual tensor-preserving transport and `ker_a2_support_at_least_thirteen`. This proves at least thirteen original first forms outside `{0,h}` for any exact ordinary T6 formula of any length. `second_support` exchanges the two independent input families. No thirteen-term refutation or external `NoThirteen` premise is used.

`project_residual` drops only output coordinate six from the actual six-by-six-by-seven residual tensor. The resulting fifteen-term formula computes precisely T6. Its input factors are the same normalized tails. Because those input masks lie in 1 through 63, the outside-`{0,h}` support bound says that at most two tails equal h in each input family separately. The two families need not have the same capped positions.

`differentLow` is the disjunction of the six coordinate differences from h. A forbidden one bit contributes the negated primary literal; a forbidden zero bit contributes the positive primary literal. `different_low_exact` checks its field meaning for every actual seven-bit word in the normalized input range. The generic subset-cardinality theorem turns thirteen true difference flags among fifteen tails into one clause on every three-position subset.

`InputClauses` therefore comprises eight families, ordered four forbidden masks in the first input and four in the second. Each family has 455 clauses of eighteen literals, so the entire packet has 3,640 clauses, 65,520 literals and no new variables. Tail s refers to the unchanged actual formula position s+2. `input_clause_count` checks the exact binomial count in the kernel.

`input_same_final_formula_extension` constructs one final assignment satisfying these caps, all nineteen monomial support families, all 455 projected-output clauses, the existing shape clauses, fourteen exact comparators and the original coefficient circuit together. Auxiliaries are rebuilt from that same final formula. `ordinary_bound_iff_input_packet` includes arbitrary ordinary lengths at most seventeen by zero-padding and proves the converse from the original circuit alone. Its Boolean side carries no exact-formula, normalization, minimality, equal-factor or rank premise.

This scope proves the input caps only. The output-group and shifted-input consequences in the mathematical proof require their separate formal endpoints before use. Integer literal allocation and production insertion also remain separate reviews.

To check this complete public closure afresh with the toolchain pinned in the audits:

```sh
python3 code/T_7_2/verify_formalizations.py \
  --target T_7_2/residual_hyperplane_multiplicities/Inputs.lean \
  --build .work/reproduce_T7_input_multiplicities/olean \
  --output .work/reproduce_T7_input_multiplicities/verification.json
```
