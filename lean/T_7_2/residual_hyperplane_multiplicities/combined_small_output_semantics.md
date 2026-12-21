# Joint input caps and stronger residual output evaluations

**Status: CHECKED.** [combined_small_output_verification.json](combined_small_output_verification.json) authenticates the complete forty-nine-source closure of [CombinedSmallOutputs.lean](CombinedSmallOutputs.lean), with one fresh kernel command and forty-eight exact accepted source/object reuses. The preserved unique before-command manifest matches its digest and embedded tuples. Actual source and object inputs stayed unchanged; only `propext`, `Classical.choice` and `Quot.sound` occur.

`input_and_small_output_same_final_formula_extension` uses one final bilateral normalized formula and constructs its coefficient circuit, comparators and selected output-XOR flags. It simultaneously retains the [four input multiplicity caps in each independent family](input_semantics.md), [all nineteen monomial bounds](../normalized_residual_support/packet_semantics.md), [all projection triplets](../residual_projection_support/semantics.md), shape clauses and original baseline circuit. The selected [stronger output masks](../normalized_residual_support/small_output_semantics.md) are exactly 65,72,80,96, with lower selected bit zero, three, four or five XOR actual bit six and support at least six among the same fifteen tails.

The earlier accepted individual scopes and sources remain unchanged. This additive theorem closes their common-formula join: input caps are necessary on these unchanged primaries, while each fresh output flag is assigned from these same output coordinates. Its converse `ordinary_bound_iff_input_and_small_output_packet` uses the original coefficient circuit alone and includes arbitrary lengths at most seventeen through zero-padding. The Boolean side contains no coefficient, normalization, minimality, equal-input or rank premise.

The freely chosen finite mask list remains an explicit packet parameter. This does not introduce a mathematical assumption: every such choice has a satisfying extension for any exact ordinary formula. Each chosen mask requires fifteen flags and 3,063 new clauses; all four require sixty flags and 12,252 clauses. The numerical packet must separately bind this list, actual tail s+2, fresh flags, exact four-clause XOR order and ten-position positive subsets. No insertion or solver conclusion is asserted here.

Reproduce the complete public kernel closure afresh using the toolchain recorded in the audit:

```sh
python3 code/T_7_2/verify_formalizations.py \
  --target T_7_2/residual_hyperplane_multiplicities/CombinedSmallOutputs.lean \
  --build .work/reproduce_T7_input_small_outputs/olean \
  --output .work/reproduce_T7_input_small_outputs/verification.json
```
