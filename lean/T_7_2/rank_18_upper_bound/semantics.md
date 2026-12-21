# Actual eighteen-term ordinary multiplication witness

**Status: CHECKED.** [Witness.lean](Witness.lean) and its full ten-module public dependency closure passed the ordinary Lean kernel; [verification.json](verification.json) fixes the actual source/object hashes, commands, pinned Lean 4.34.1/mathlib revision, and before/after project input manifests. The upper-witness source and all actual imports stayed unchanged. Reported axioms are limited to `propext`, `Classical.choice` and `Quot.sound`.

The three independent mask lists exactly reproduce the eighteen triples in [witness.json](../../../proofs/T_7_2/rank_18_upper_bound/witness.json). `factor` reads bit i as the actual coefficient in `ZMod 2`. Gamma is an output vector in the genuine ordered quotient basis (1,x,...,x^6), with no coordinate reversal. The input families are independently selected and not identified.

`coefficients_exact` checks all 343 finite coefficient identities with `decide +kernel`. This is an ordinary kernel proof rather than a native oracle or an imported external rank bound. The identity target is the actual truncated tensor `[i+j=k]`; coefficients of degree at least seven vanish. `all_products` applies the already proved general coefficient soundness theorem to every input vector. `quotient_products` applies the genuine quotient multiplication theorem for F2[x]/(x^7).

`ordinary_rank_at_most_eighteen` gives the explicit coefficient formula. `actual_ordinary_rank_at_most_eighteen` uses the complete ordinary-functional coordinate equivalence to give actual F2-linear input functionals and quotient-valued outputs. No lower bound or solver outcome is inferred.

[The mathematical proof](../../../proofs/T_7_2/rank_18_upper_bound/proof.md) and independent native verifier describe and reproduce the same triples. Their 343 coefficient and 16,384 full-input-pair checks corroborate the witness; only the Lean identities supply the formal upper bound.

A fresh public check, with the pinned toolchain and built mathlib, uses a new empty scratch directory:

```sh
python3 code/T_7_2/verify_formalizations.py \
  --extra T_7_2/rank_18_upper_bound/Witness.lean \
  --build .work/reproduce/T_7_2/upper18/olean \
  --output .work/reproduce/T_7_2/upper18/verification.json
```

This public entry point recompiles the actual public dependency closure and audits the inputs; it reuses no retained project object or private proof record.
