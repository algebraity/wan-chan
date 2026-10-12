# Necessary joint prefix/output profile for P_6(2)

**Status: PROFILE_SAT_VERIFIED.** Every original clause passed direct model checking. Necessary prefix/output data alone supplies no tensor decomposition.

This instance keeps three actual eight-bit prefix outputs and thirteen
eight-bit tail outputs. Whole tail rows are sorted by their integer masks;
zero and repeated rows remain permitted. All 255 unconditional support
bounds and the 342 saved prefix-conditioned support bounds are included.
It is a necessary condition for ordinary full-polynomial formulas of
length at most sixteen.

- Started UTC: 2026-10-11T16:01:51.410203+00:00.
- Stopped UTC: 2026-10-12T01:05:57.041217+00:00.
- Latest recorded update UTC: 2026-10-12T01:05:42.653276+00:00.
- Search portfolio size: 4.
- Time limit: 0 seconds; zero means unlimited.
- Variables: 4236; clauses: 430961.
- Baseline: 128 consecutive primary bits, 4,236 variables and 430,961 clauses.
- Baseline CNF SHA-256: `71a7492fdfa847adc1adb694c78c0b9b24c0cd0fd120905fa31593c8ed7ea419`.
- Verification: All profile original clauses and255actual output weights checked; no tensor decomposition asserted.

No additional packets applied.

The [analytic projection](../../../proofs/P_6_2/prefix_refined_output_profile_projection/proof.md),
[complete Lean projection](../../../lean/P_6_2/prefix_refined_output_profile_projection/Complete.lean),
[semantic explanation](../../../lean/P_6_2/prefix_refined_output_profile_projection/semantics.md),
[independent formal check](../prefix_refined_output_profile_projection/formal_verification.json),
and [exact literal audit](../../../lean/P_6_2/prefix_refined_output_profile_projection/emitter_audit.json)
bind every ordinary formula to this separate necessary instance. The
[conditional support proof](../../../proofs/P_6_2/all_prefix_conditional_output_support/proof.md)
and [complete theorem](../../../lean/P_6_2/all_prefix_conditional_output_support/Complete.lean)
establish all 342 bounds from saved actual-coordinate inverse minors.

[Reconstruction](../../../code/P_6_2/prefix_profile_reconstruct.py) authenticates
every ordered original and artifact hash. [Independent replay](../../../code/P_6_2/prefix_profile_stream_verify.py)
passes derived proofs through an anonymous RAM pipe to a separate RUP
checker. No derived proof bytes or private process state are published.
A necessary-profile SAT result supplies no input factors or exact tensor
formula. A refutation requires the complete projection and independent
verification before any ordinary rank conclusion.

The [saved SAT model and reproducible verification](sat_verification.md)
provide the complete Boolean assignment, the actual prefix/output words,
and a fresh check against all 430,961 reconstructed original clauses,
all 255 output weights and all 342 conditional bounds.

An [independent review](../../../proofs/P_6_2/prefix_refined_output_profile_sat_verification/review.md)
and [frozen binding](../../../proofs/P_6_2/prefix_refined_output_profile_sat_verification/agent4_binding.json)
authenticate all public inputs and check the assignment with a separate
literal and bit-dot-product evaluator. They establish the same necessary-profile
satisfiability result and no tensor-rank consequence.
