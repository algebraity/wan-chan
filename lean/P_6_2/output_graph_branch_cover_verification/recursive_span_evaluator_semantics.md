# Exact recursive evaluation of the original prefix span

[RecursiveSpanEvaluator.lean](RecursiveSpanEvaluator.lean) formalizes the
[analytic recursive evaluation proof](../../../proofs/P_6_2/output_graph_branch_cover_verification/prefix_span_recursive_evaluation.md).
`prefix_span_fast_eq` proves, for every natural packed prefix, depth and query,
that its recursive evaluator equals the original fixed eight-coordinate
`prefixSpanNat`. No packed-word bound, valid-row assumption or query bound is
needed for this equality.

The proof separates the recurrence without an early return (`spanCore`) from
the recurrence that stops when the remaining query word is zero (`spanEarly`).
Induction proves that a zero query has zero core and that early stopping
preserves the value. `prefix_span_cap` uses each original `Fin 8` index bound
to show that replacing any depth by its minimum with eight preserves every
selector. `core_bounded` proves the nine possible capped depths using the
original eight-term fold, exact shift identities and XOR associativity.
Together these establish the universal evaluator equality.

`fast_queries_eq` substitutes that equality into the complete selected-query
array, preserving its order and each original weight index `2^depth + q`.
`fast_payload_eq` retains all original depth, prefix, span, stabilizer,
descriptor, basis-weight, query, child and edge checks. `fast_block_eq` proves
equality with the entire original `PayloadRows.blockCheck` Boolean, and
`original_block_of_fast` transfers an accepted recursive block to that exact
original predicate. The existing parent-binding, block-size, universal-row
and graph-exclusion proofs can therefore consume the original conclusion
without any new mathematical premise or coefficient relabeling.

The [successful kernel audit](../../../results/P_6_2/output_graph_branch_cover_verification/recursive_span_evaluator_verification.json)
authenticates the accepted public source and object, together with all 201
exact imported project source/object pairs. Its input commitments precede
compilation and are rechecked afterward; every imported pair matches the
already accepted recursive dependency closure. The theorem axioms are among
`propext`, `Classical.choice` and `Quot.sound`.

This is an evaluator equality, not an additional tensor constraint. It accepts
no finite branch census and establishes no rank endpoint by itself. Any finite
use must still check the requested original rows, roots and case bindings.
