# Closed T6 projection support in the actual T7 residual

**Status: CHECKED.** [verification.json](verification.json) authenticates the complete thirty-five-source dependency closure for [Projection.lean](Projection.lean), with three fresh kernel commands and thirty-two accepted source/object reuses. [packet_verification.json](packet_verification.json) authenticates the thirty-six-source closure for [Packet.lean](Packet.lean), adding one fresh kernel command. The preserved before-command manifests match their recorded digests and embedded import tuples. All source and object hashes stayed unchanged during these checks. Only the standard axioms `propext`, `Classical.choice` and `Quot.sound` occur.

[The mathematical proof](../../../proofs/T_7_2/residual_projection_support/proof.md) starts with the genuine six-by-six-by-seven residual tensor `[i+j=k]`. Projection deletes output coordinate six, producing exactly multiplication in F2[x]/(x^6). `projected_output_support` removes terms with zero projected outputs and enumerates the remaining subtype without changing either input family. It applies the already closed theorem `TanukiT62.KerA2Exclusions.ordinary_length_at_least_thirteen` to that actual T6 formula. Consequently at least thirteen projected outputs are nonzero. Neither a conditional rank-fourteen theorem nor an external `NoThirteen` hypothesis is used.

`normalized_triplet_clauses` applies this result to the same fifteen residual triples supplied by the checked bilateral normalization. The first two T7 triples are fixed at `(64,1,64)` and `(1,64,64)`; their input restrictions vanish. All seven coordinates of each remaining output are retained until the explicit projection. The two input families stay independent and zero or repeated terms are allowed.

The finite Boolean identities `flag_exact` and `positive_low_iff_bit` check all 128 output masks. A projected output is nonzero exactly when at least one of its bits zero through five is true. The generic [SubsetCardinality.lean](../contraction_support/SubsetCardinality.lean) theorem identifies a lower bound of thirteen true flags among fifteen positions with one positive clause for every three-position subset. Thus `TripletClauses` is exactly 455 clauses, each containing the eighteen actual output literals at those three tail positions; it introduces no variables and has 8,190 literals. Tail position `s` always denotes original formula position `s+2`.

`same_final_formula_extension` constructs one final assignment satisfying all shape clauses, the fourteen exact comparators, the original baseline AND/XOR circuit, and these triplet clauses together. Its baseline and comparator auxiliaries are rebuilt for that assignment. `ordinary_bound_iff_projection_packet` includes arbitrary lengths at most seventeen through zero-padding and proves the converse from the original circuit. Its right-hand side has no coefficient, normalization, rank or certificate premise beyond the displayed Boolean predicates.

The field and Boolean packet semantics are accepted. Any production append must additionally bind the integer literals to the three selected tail positions and the output bit indices; this component alone does not record a search update or an UNSAT result.

Reproduce the complete kernel closure with the pinned Lean 4.34.1 and mathlib revision recorded in the audits, using a new empty scratch root:

```sh
python3 code/T_7_2/verify_formalizations.py \
  --target T_7_2/residual_projection_support/Packet.lean \
  --build .work/reproduce_T7_projection/olean \
  --output .work/reproduce_T7_projection/verification.json
```

Omitting reuse options checks the complete public closure afresh. The two published audits instead record the exact successful producer versions and authenticated reuses; equality of source hashes is not substituted for equality of object hashes.
