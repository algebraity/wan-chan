# Independent actual-coordinate review

The [independent verifier](independent_verify.py) reconstructs every emitted clause from the original primary and factor-coordinate intervals. The [saved review](agent4_review.json) records exact agreement at three starting variable counts: zero fresh variables, 39 exclusions of simultaneous input pairs with masks 1, 32 and 63, and thirteen nonzero coordinate-column clauses. The complete addition contains 52 clauses and 533 signed literal occurrences.

All 12,288 forbidden-pattern truth cases pass. The actual twenty-five-row quotient is independently evaluated on all 3,969 pairs of nonzero six-bit input forms. Its only zero dyads are the three selected prefix pairs. The audit binds all 1,625 old AND scopes to the existing five-by-thirteen coordinate interval and checks all 32 coordinate-column words.

The [analytic proof](proof.md) preserves the tensor by adding a matching tail's output to its prefix output, then replacing that tail by the nonzero pair e1/e0 with output zero. Tail outputs lie in the common evaluation kernel, so all three prefix identities remain true. A common permutation of complete tail triples preserves this condition and product avoidance. The review also checks the coefficient identity, evaluation shape, nonzero rows and sorting on 128 deterministic synthetic shaped arrays. Those arrays are not asserted to be multiplication formulas.

The correctness claim requires a joint existential reconstruction: primary rows, outputs and earlier auxiliary states may change. It does not require an extension fixing an arbitrary old assignment, lower-sixteen minimality, independent dyads or rank exactly five. The full Lean correspondence is authenticated separately in the [formal binding](agent4_formal_binding.md).
