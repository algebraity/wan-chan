The theorem [`fastTarget_eq`](Agent4FastTargetEquality.lean) identifies the scalar lookup with the original [`getNormalizedTarget`](NormalizedTargets.lean) at every index used by the raw-cover checker:

```text
f < 14, i < targetLengths[f]!
  ⇒ fastTarget f i = getNormalizedTarget f i.
```

The fourteen family lengths total 71,524. The scalar lookup stores the same values in 2,242 chunks of 32 entries, grouped into 148 parts. Balanced dispatch selects the family, part and chunk; it does not change the family-local index or the target value. The 287 original array blocks, including each final partial block, are individually bound to the scalar lookup. Fourteen family theorems and the final theorem cover every bounded index. The [mathematical derivation](../../../proofs/P_6_2/output_graph_raw_syndrome_cover_verification/normalized_target_getter_verification.md) was written before these checks.

The [scoped acceptance record](../../../results/P_6_2/output_graph_raw_syndrome_cover_verification/target_getter_scoped_verification.json) authenticates 466 successful Lean source/object records: 163 literal lookup sources, one generic equality interface, 287 finite block checks, fourteen family wrappers and one total endpoint. The public sources are byte-identical copies of the checked sources. The record pins Lean 4.34.1 and the mathlib revision; the reported theorem axioms are `propext` and `Quot.sound`. The original acceptance record and its hashes remain unchanged. This scoped record does not independently rebuild the complete transitive import closure.

[`adjacent_block_target_sound`](TargetSubstitution.lean) substitutes this bounded equality into the actual raw-cover checker. Its transport branch tests the target index before lookup, so no equality outside the family length is required. The conclusion is the original complete block predicate, including record validity and adjacent ordering. This component proves a lookup substitution; exhaustive raw-stream acceptance and the tensor-rank conclusion require their separate certificates.
