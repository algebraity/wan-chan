# Support of the four existing output flags

The checked joint endpoint preserves the ordinary length-at-most-17 existence equivalence after appending 3,003 positive clauses on the sixty existing small-output flags. It retains the same final primary assignment, comparators, original coefficient circuit, projected-output support, nineteen monomial supports, input caps 4 through 7, all four small-output XOR equations and counts, and the input caps 8 through 63. No new variable or XOR gate is allocated.

The [full mathematical proof](../../../proofs/T_7_2/residual_output_contractions/proof.md) precedes the Lean source. For the actual residual multiplication with two six-dimensional input factors and all seven output coordinates, the fifteen nonzero combinations of the existing queries 65, 72, 80 and 96 have actual masks

```text
65,72,9,80,17,24,89,96,33,40,105,48,113,120,57
```

Their already certified inverse-minor lower bounds sum to 84. `combinationMask` stores each corresponding query address `mask - 1`; `threshold_sum` checks the exact sum. `union_support` applies the existing `ResidualSupportPacket.all_counts` at those fifteen actual addresses, so it uses the unchanged full residual contraction matrices and both independent input factors. It needs only the checked lower bounds; it makes no additional exact-rank or complete-orbit claim.

For every actual seven-bit output word, `pointwise_count` kernel-checks that the number of true evaluations among these fifteen covectors equals eight times the indicator that some existing query evaluates to one. `combination_count_sum` sums this identity over the same fifteen tail positions and interchanges the two finite sums. Thus the union cardinality satisfies `84 <= 8 * cardinality`, which implies `cardinality >= 11`.

`existing_flags_exact` uses the retained XOR clauses to identify each old flag with its actual query evaluation. The union is explicitly `out 0 s || out 1 s || out 2 s || out 3 s`. Its identity holds for the already assigned flags, without changing any earlier state. `union_clauses_of_normalized` then uses the proved subset-cardinality equivalence: at least eleven active tails is equivalent to every five-tail subset containing a true flag. Each such clause is the disjunction of its twenty existing flags. There are `choose(15,5) = 3,003` clauses and `3,003 * 20 = 60,060` literals.

`output_union_same_final_formula_extension` constructs one assignment satisfying all seven packets. `ordinary_bound_iff_output_union_packet` proves both directions for arbitrary ordinary coefficient formulas of length at most seventeen, including zero-padding from length zero. Its four query families are fixed in their original order through `SmallOutputClauses (fun j : Fin 4 => j)`. The backward implication uses the retained original circuit. The actual quotient interpretation is inherited from the baseline; no symmetric-input or minimality premise appears.

The exact numeric payload is the [nine-field literal certificate](../../../proofs/T_7_2/residual_output_contractions/packet_literal_certificate.json), with flag variable `12293 + 15*j + s`. It uses lexicographic five-tail subsets and, inside a clause, tail-major then query-major order. The variable ceiling stays 12,352. Numeric literal binding and solver insertion are separate gates.

The complete source/object audits are [union_verification.json](union_verification.json) (50 sources, one fresh universal union check) and [packet_verification.json](packet_verification.json) (149 sources, one fresh joint endpoint). Each records the exact original successful producer for reused objects, genuine source pins before commands, actual regular imported-object tuples before the new compiler command, and unchanged sources and inputs afterward. The reported endpoint axioms are only `propext`, `Classical.choice`, and `Quot.sound`.

A fresh public-source reproduction is:

```sh
python3 code/T_7_2/verify_formalizations.py \
  --target T_7_2/residual_output_contractions/Packet.lean \
  --build .work/reproduce_T7_output_union/olean \
  --output .work/reproduce_T7_output_union/verification.json
```

Choose a new empty build and output path. The verifier pins Lean 4.34.1 (commit `5045d0056413266e57c625dcd7c365b10e377c52`) and mathlib revision `d13f23b723b8a846827a245b89c10fc7d3f11612`. This endpoint itself neither inserts solver clauses nor refutes an ordinary seventeen-term formula.
