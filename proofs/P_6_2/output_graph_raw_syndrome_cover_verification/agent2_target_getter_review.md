The [independent literal verifier](independent_target_getter_binding.py) freshly passed against the public Lean sources. Its [verification record](agent2_target_getter_review.json) authenticates all 163 literal sources, the original normalized-target table, the analytic proof, and the [scoped Lean verification](../../../results/P_6_2/output_graph_raw_syndrome_cover_verification/target_getter_scoped_verification.json).

The verifier uses a restricted parser for decimal constants, division, remainder, guarded branches, and function calls. It checks all 71,524 original target entries against 2,242 scalar chunks, the 148 part dispatchers, and the fourteen family dispatchers. It also checks 4,252 padding indices and the exact outer guards. Those guards and the inspected quotient/remainder addresses establish the same zero defaults for every larger natural index; the global family dispatcher preserves the input index and returns zero for families at least fourteen. Every original block, including each partial final block, has its exact length.

This is an independent native source-binding check, with no new Lean compilation. The scoped Lean record separately supplies the kernel-checked bounded getter equality. Neither check alone is the complete rank certificate.

To reproduce the native check from the repository root, run:

```sh
python3 proofs/P_6_2/output_graph_raw_syndrome_cover_verification/independent_target_getter_binding.py
```
