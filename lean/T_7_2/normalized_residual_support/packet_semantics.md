# Exact residual support packets on one final ordinary formula

**Status: CHECKED.** [evaluation_verification.json](evaluation_verification.json) records the complete twenty-six-source closure for the selected-bit evaluation interface, with two new commands and twenty-four accepted source/object reuses. [monomial_verification.json](monomial_verification.json) records the complete forty-five-source closure for [Monomials.lean](Monomials.lean), with three new commands and forty-two accepted reuses. The isolated external before-command manifests match their embedded tuples and digests. Every source and imported object remained unchanged. All endpoints use only `propext`, `Classical.choice` and `Quot.sound`.

The [full residual proof](../../../proofs/T_7_2/normalized_residual_support/proof_rendered.md) gives the actual input and output-functional support bounds and their same-formula extension. [The accepted minor semantics](semantics.md) explains the checked 190 inverse minors. The following Boolean layer evaluates those very functionals; no new matrix, tensor or lower-bound assumption is introduced.

[Evaluation.lean](Evaluation.lean) selects coordinate bits in increasing index order. Its generic filtered-list sum theorem identifies Boolean XOR with the exact F2 dot product. Input selections use the six actual residual input coordinates; output selections use all seven actual output coordinates. The output dot product reverses neither the stored vector nor its coordinates. Finite nonemptiness checks cover all 63 nonzero input masks and all 127 nonzero output masks.

[SelectedXor.lean](../contraction_support/SelectedXor.lean) adapts the previously proved generic Boolean chain to the T7 baseline gate definitions. The first selected primary bit starts the chain; each later bit receives one exact four-clause XOR gate. Soundness and complete extension are proved for every nonempty list. A selection of k bits has exactly k−1 auxiliaries; a singleton has none and its output is exactly its primary bit.

[Packet.lean](Packet.lean) permits any finite list of genuine first-input, second-input or output queries. First and second inputs remain independent. `all_counts` applies the accepted residual minors to the same fifteen normalized tail triples. `all_clauses` converts each actual support bound L to positive clauses over every subset of size 15−L+1. `packet_extension` assigns all evaluation flags and XOR states simultaneously without changing those primaries. Its auxiliary lengths and `packet_flags` soundness expose the exact gates needed for numeric allocation. `ordinary_bound_iff_support_packet` jointly includes the earlier projection triplets, shape clauses, fourteen comparators and original coefficient circuit, with no hidden exact-formula premise on its Boolean side.

[Selections.lean](Selections.lean) checks the concrete monomial masks and singleton selections. First- and second-input thresholds are `[6,6,5,4,3,2]`, with output thresholds `[1,2,3,4,5,6,5]`. These are fifteen-tail counts. The finite identities also check output masks 65,72,80,96, each with threshold six and exactly the lower selected bit followed by bit six. `small_output_gate` identifies their flags with the baseline four-clause XOR predicate and their cardinality clauses with ten-position subsets.

`MonomialClauses` displays the nineteen families directly on primary literals, ordered first-input six, second-input six, output seven. Tail s is always formula slot s+2. There are no flags or new variables for these singleton selections. `monomial_clause_count` checks 22,201 clauses, using the exact binomial subset counts. The separate [integer literal certificate](../../../proofs/T_7_2/normalized_residual_support/monomial_literal_certificate.json) records the physical emitter's allocation; independent literal review remains necessary before a production append.

`monomial_same_final_formula_extension` constructs one formula meeting all nineteen monomial families, all 455 projection clauses, the existing shape and comparator clauses, and the original AND/XOR coefficient circuit together. `ordinary_bound_iff_monomial_packet` includes arbitrary ordinary lengths at most seventeen by zero-padding and obtains the converse solely from that coefficient circuit. The final Boolean assignment has no assumed minimality, nonzero output, equal input factors or external `NoThirteen` premise.

Reproduce this complete public closure afresh with a new empty scratch root and the pinned toolchain recorded in the audits:

```sh
python3 code/T_7_2/verify_formalizations.py \
  --target T_7_2/normalized_residual_support/Monomials.lean \
  --build .work/reproduce_T7_residual_monomials/olean \
  --output .work/reproduce_T7_residual_monomials/verification.json
```

The published audits distinguish new commands, original producer versions and authenticated exact object reuses. They establish field and Boolean semantics; they contain no search-result or packet-insertion claim.
