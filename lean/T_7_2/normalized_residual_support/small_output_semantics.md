# Four stronger residual output evaluations

**Status: CHECKED.** [small_output_verification.json](small_output_verification.json) authenticates the complete forty-six-source closure of [SmallOutputs.lean](SmallOutputs.lean), with one fresh command and forty-five exact accepted source/object reuses. The unique before-command manifest and all embedded tuples match their preserved files. Sources and objects remained unchanged. Only standard `propext`, `Classical.choice` and `Quot.sound` occur.

The four actual output masks are 65,72,80,96: respectively coordinate six XOR coordinate zero, three, four or five. [The residual contraction proof](../../../proofs/T_7_2/normalized_residual_support/proof_rendered.md) and the already checked minor table give support at least six among the fifteen residual outputs for each mask. This is the actual restricted six-by-six Hankel bound; it requires no external rank premise.

`SmallOutputClauses chosen c out` permits any finite choice of those four evaluations. Each chosen evaluation has fifteen flags, each defined by exactly the baseline four-clause `XorCNF` on its lower bit and bit six. It then requires one positive clause on every ten-position subset. `small_output_extension` proves these direct gate and cardinality predicates from the exact residual support. There are fifteen variables and 3,063 clauses per selected mask: sixty XOR clauses and 3,003 subset clauses. Selecting all four uses sixty variables and 12,252 clauses. No separate chain auxiliary or unproved exact evaluation flag is present.

`small_output_same_final_formula_extension` preserves all nineteen monomial bounds, all projection triplets, the normalized shape, fourteen comparators and the original coefficient circuit together on one final formula. All new output flags are assigned from that same formula. `ordinary_bound_iff_small_output_packet` includes arbitrary lengths at most seventeen by zero-padding and has no exact-formula, normalization, lower-bound or certificate premise on its Boolean side. The list of chosen masks is a freely selected packet parameter; repeated or empty selections remain sound.

This accepted semantic layer does not claim that an integer clause emitter or a production insertion has been reviewed. Those steps must bind each chosen mask, actual tail slot s+2 and fresh flag identity separately.

For a fresh complete check with the toolchain pinned in the audit:

```sh
python3 code/T_7_2/verify_formalizations.py \
  --target T_7_2/normalized_residual_support/SmallOutputs.lean \
  --build .work/reproduce_T7_small_outputs/olean \
  --output .work/reproduce_T7_small_outputs/verification.json
```
