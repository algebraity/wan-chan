# Low input caps on the normalized T7 tails

The checked joint endpoint preserves the ordinary length-at-most-seventeen existence equivalence with the new caps for input masks 1, 2 and 3 in both independent families. Each mask can occur at most three times among the fifteen tails. The complete assignment also satisfies all seven preceding packets, including the same sixty output flags and their union condition. No new variable is allocated, and no frozen earlier source is modified.

The [mathematical proof](../../../proofs/T_7_2/residual_low_input_caps/proof.md) and [actual cover table](../../../proofs/T_7_2/residual_low_input_caps/cover_table.json) precede the formalization. The closed internal support certificate supplies three exact root-199 covers: covector 1 uses edge 0, child 198 and map 0 with support bound 13; covector 2 uses edge 1, child 197 and map 0 with bound 14; covector 3 uses edge 2, child 197 and map 3 with bound 14. `low_root_cover` composes the actual saved tensor isotopies and parent-kernel coordinate equations. `low_first_support` applies each child's universal support theorem; the second family follows by actual commutativity. These child bounds are not inferred merely from the final lower-sixteen inequality.

The root basis is the actual ordered monomial basis, and its evaluation identity is the already checked `ResidualTailCaps.root_forms`. The generic binary annihilator theorem therefore identifies active forms on the indicated kernel with forms outside `{0,q}`. The full-formula support bounds are exactly `[13,14,14]`, allowing arbitrary zero or repeated forms before normalization.

Both normalized prefixes consist of masks 64 and 1, in opposite orders. `first_prefix_count` and `second_prefix_count` check their active counts `[1,2,2]` in the full seven-dimensional coordinates. Thus mask 1 has precisely one canonical occurrence in each family, in opposite slots. It is explicitly removed: `13 - 1 = 12`. Neither prefix matches masks 2 or 3, and both are active: `14 - 2 = 12`. `full_bound_split` and the checked seventeen-position cardinality split retain this distinction in the clause proof.

Every tail input lies in `1,...,63`. On this range the checked `different_word_exact` identifies the six-literal difference predicate with actual activity outside `{0,q}`. `clauses_of_support` proves at least twelve good tails and, through the proved subset-cardinality equivalence, every four-tail clause. Equivalently at most three tails match the mask. The nonzero range is essential when replacing kernel activity by word inequality; no such nonzero premise is imposed on the unrestricted formula before normalization.

The exact scope uses both input families, masks 1, 2 and 3, and every increasing four-tail subset. Each clause has twenty-four signed literals, six for each tail. A set bit of the forbidden mask gives a negative input literal. The counts are `2 * 3 * choose(15,4) = 8,190` clauses and `8,190 * 24 = 196,560` literals, with zero new variables. The [nine-field literal certificate](../../../proofs/T_7_2/residual_low_input_caps/packet_literal_certificate.json) uses family order first then second, mask order 1/2/3, lexicographic subsets and increasing coordinates. Tail `s` is full slot `s+2`; its input literals are `1 + 7*(s+2) + i` or `120 + 7*(s+2) + i`. The variable ceiling remains 12,352. There is no window-only replacement and no new second-family sorting condition.

`low_same_final_formula_extension` constructs one formula satisfying the original circuit, shape and comparators, projection, monomials, input caps 4 through 7, the four output XOR counts, input caps 8 through 63, the output union and the new low input caps. `ordinary_bound_iff_low_input_packet` proves both directions. Zero-padding covers every ordinary length at most seventeen, including zero; the reverse direction is original circuit soundness. The four query families and existing output flag assignment are unchanged. The actual quotient interpretation is inherited from the baseline, with independent input factors and arbitrary output vectors.

[core_verification.json](core_verification.json) checks the complete 147-source core closure with one new command, and [packet_verification.json](packet_verification.json) checks the complete 151-source joint closure with one new command. Accepted objects are reused only with exact original successful producer and source/object digests. Both fresh commands have genuine source pins before execution, exact regular imported-object manifests before compilation, and unchanged sources and imports afterward. All printed theorem axioms are in `propext`, `Classical.choice`, and `Quot.sound`.

A fresh public-source reproduction is:

```sh
python3 code/T_7_2/verify_formalizations.py \
  --target T_7_2/residual_low_input_caps/Packet.lean \
  --build .work/reproduce_T7_low_input_caps/olean \
  --output .work/reproduce_T7_low_input_caps/verification.json
```

Choose a new empty build and output path. The verifier pins Lean 4.34.1 (commit `5045d0056413266e57c625dcd7c365b10e377c52`) and mathlib revision `d13f23b723b8a846827a245b89c10fc7d3f11612`. Numeric independent binding and actual solver insertion are separate gates. This mathematical endpoint itself neither changes solver state nor rules out seventeen terms.
