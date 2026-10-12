# Exact raw-certificate evaluators

The public proof explanations are
[coordinate swap evaluation](../../../proofs/P_6_2/output_graph_raw_syndrome_cover_verification/coordinate_swap_evaluation.md)
and [adjacent-list evaluation](../../../proofs/P_6_2/output_graph_raw_syndrome_cover_verification/adjacent_list_evaluation.md).

`WordSwap.lean` proves the effect of each masked shift on every bit below 32.
The masks select exactly one input bit, and the saved five-column map gives
that input index. The initial and final 32-bit masks also prove the required
zero values outside the finite universe, including for arbitrary natural
input words and an empty swap program.

`WordSwapPrograms.lean` combines those facts with the two actual inverse
identities on all 32 points to prove equality with the original `imageWord`.
`WordSwapDataChecks.lean` accepts all ten steps and all 120 saved programs by
ordinary kernel computation. `WordSwapAccepted.lean` checks their exact
columns against all 398 original coordinate maps. Consequently
`family_program_image` applies to every bounded saved map and every natural
word, and `family_swap_block_eq` gives the exact original block predicate.
The complete import closure for these facts is recorded in
[transport_swap_formal_verification.json](../../../results/P_6_2/final_code_cover_composition/transport_swap_formal_verification.json).

`AdjacentListEvaluation.lean` proves that its recursive list check gives
every adjacent inequality required by the original `strictBlockCheck`.
`adjacent_block_sound` combines this with the exact record evaluator equality
and concludes the original `blockCheck = true`. Optimized numerical leaves
export that original conclusion; the stream theorem consumes the same
record predicate as before. Block lengths and cross-block boundaries remain
explicit premises of the separately assembled `CheckedStream`.

These are evaluator proofs for the frozen certificate. They introduce no
additional case restriction or native-checker axiom and, by themselves, make
no global rank conclusion.
