# Input unions on the actual normalized T₇ tails

The checked joint endpoint adds support at least nine on input bits zero and one, and at least eleven on bits zero, one and two, separately in the two independent input families. Its one final assignment retains the original coefficient circuit, shape and comparators, every preceding packet, and exactly the same sixty output flags and their union condition. The new clauses use only existing positive input primaries.

The [analytic proof](../../../proofs/T_7_2/residual_input_flag_unions/proof.md) and [seven-minor certificate](../../../proofs/T_7_2/residual_input_flag_unions/certificate.json) precede the formalization. The tensor is the genuine residual six-by-six-by-seven product inherited from `F2[x]/(x^7)`, with its degree-six output coordinate retained. `ResidualSupportPacket.all_counts` already proves all actual contraction inequalities through saved inverse minors. The actual input masks one through seven have thresholds `[6,6,6,5,6,6,6]`. Zero and repeated factors are allowed before normalization, and the support theorem requires no outside lower bound.

[Core.lean](Core.lean) specializes these existing inequalities directly through `queryTwo` and `queryThree`. The finite kernel equalities `pointwise_two` and `pointwise_three` check every seven-bit word, including zero and arbitrary higher bits. The first three nonzero parity queries count exactly twice the OR of bits zero and one; the first seven count exactly four times the OR of bits zero, one and two. Checking all 128 words includes every six-coordinate residual input word and establishes that the extra bit does not affect either identity.

`input_count_sum` exchanges finite sums on the same fifteen tail positions. The checked threshold sums are eighteen and forty-one, so `union_counts_of_support` gives `18 ≤ 2*card` and `41 ≤ 4*card`. Natural-number arithmetic yields the bounds nine and eleven. `normalized_input_union_counts` applies this proof to each input family separately using the existing first- and second-family actual support theorems. It asserts no equality of those families or their active sets.

`wordTwo` and `wordThree` are explicit Boolean ORs of the original primary bits. `input_union_clauses_of_normalized` uses the proved subset-cardinality equivalence: at least nine true values among fifteen means every seven-tail subset has a true value; at least eleven means every five-tail subset has a true value. These clauses expand to fourteen and fifteen positive primary literals, respectively. No independently chosen parity evaluation, auxiliary variable, gate or flag is introduced.

[Packet.lean](Packet.lean) constructs a single final normalized formula and then proves all new union conditions on its unchanged input words. `input_union_same_final_formula_extension` explicitly retains shape, the fourteen comparators, the original coefficient circuit, projected-output support, all monomial bounds, input caps four through seven, the fixed four-query small-output clauses on the same sixty `out` flags, high input caps eight through 63, the output-union clauses, and low input caps one through three. `ordinary_bound_iff_input_union_packet` preserves the unrestricted ordinary length-at-most-seventeen existence equivalence. Forward zero-padding includes length zero; reverse circuit soundness supplies a genuine seventeen-term ordinary formula. The actual quotient interpretation and input-functional completeness are inherited from the baseline.

The [pure nine-field certificate](../../../proofs/T_7_2/residual_input_flag_unions/packet_literal_certificate.json) contains exactly 18,876 clauses and 270,270 literals with zero new variables. Its canonical mathematical SHA-256 is `936bad54d7a1a2e6c5909aafedf052a84a83e3b14c348b7334bbc3e1027a37c3`. Clause order is first input family then second, the two-bit union block then the three-bit block, lexicographic increasing tail subsets, and increasing tail index then increasing coordinate within each clause. Tail `s` is full slot `s+2`. Literal numbers are `1 + 7*(s+2) + i` and `120 + 7*(s+2) + i`. The ceiling stays 12,352. The count identities are kernel checked as `2*(choose(15,7)+choose(15,5)) = 18876` and `2*(choose(15,7)*14+choose(15,5)*15) = 270270`.

The unchanged [numeric emitter](../../../code/T_7_2/input_flag_unions.py) and [read-only verifier](../../../proofs/T_7_2/residual_input_flag_unions/verify.py) can be compared with this exact literal scope. Such executable binding and production insertion have separate review gates; the mathematical certificate contains no approval field.

[core_verification.json](core_verification.json) checks the complete 51-source core closure with one fresh command, and [packet_verification.json](packet_verification.json) checks the complete 153-source joint closure with one fresh command. Dependencies are exact accepted source/object reuses tied to their original successful producers. Each new command has genuine source pins made before execution, exact regular imported-object manifests before compilation, and after-command checks proving source and import stability. All printed axioms are in `propext`, `Classical.choice` and `Quot.sound`.

A fresh public-source reproduction is:

```sh
python3 code/T_7_2/verify_formalizations.py \
  --target T_7_2/residual_input_flag_unions/Packet.lean \
  --build .work/reproduce_T7_input_unions/olean \
  --output .work/reproduce_T7_input_unions/verification.json
```

Choose a new empty build and output path. The pinned toolchain is Lean 4.34.1, commit `5045d0056413266e57c625dcd7c365b10e377c52`, and mathlib revision `d13f23b723b8a846827a245b89c10fc7d3f11612`. These necessary clauses preserve the ordinary existence question; they supply no SAT, UNSAT or exact-rank conclusion.
