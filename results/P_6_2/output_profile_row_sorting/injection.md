# Sorting the thirteen-column necessary output profile

**Verification: applied and checked. No profile refutation or rank conclusion.**

Whole profile columns and their 247 parity states can be permuted together
without changing any of the 255 support inequalities. Sorting the unsigned
eight-bit words therefore preserves satisfiability. Equal and zero words
are allowed. This ordering concerns the standalone profile only.

- Profile search started UTC: 2026-10-11T14:05:06.142899Z.
- Sorting packet published UTC: 2026-10-11T14:11:12.237203Z.
- Added UTC: 2026-10-11T14:11:13.003004Z.
- All four original processes' acknowledgments observed UTC:
  2026-10-11T14:13:48.870682Z; learning was retained.
- Search stopped: not stopped; no SAT or UNSAT result.
- Addition: 156 variables, 648 clauses and 1,788 literal occurrences.
- Complete sorted profile: 3,471 variables and 144,688 clauses.
- Ordered CNF SHA-256:
  `0bd8c935171ef8bd31284c232bc77d268a3a2c6de1a5769e12206f1976f460da`.

The [analytic proof](../../../proofs/P_6_2/output_profile_row_sorting/proof.md),
[Lean sorting theorem](../../../lean/P_6_2/output_profile_row_sorting/Sorting.lean),
[semantics](../../../lean/P_6_2/output_profile_row_sorting/semantics.md),
[fresh independent compilation](formal_verification.json), and
[literal audit](../../../lean/P_6_2/output_profile_row_sorting/emitter_audit.json)
bind the exact twelve comparators, including all 65,536 possible primary
pairs for each comparison. The literal audit checks representative
comparators at two fresh-variable allocations and all twelve ordered
clause blocks. The complete formal dependency closure has 77 modules.
The [independent review](../../../proofs/P_6_2/output_profile_row_sorting/agent4_review.md)
also checks the entire row permutation and both authenticated closures.

[Injection metadata](injection.json) authenticates every approved artifact.
[Exact reconstruction](../output_profile/epoch1_reconstruction.json) binds
all ordered profile originals. The [profile result](../output_profile/result.md)
and [formal ordinary-bound projection](../../../lean/P_6_2/output_profile_projection/Projection.lean)
explain the conclusion's scope: a satisfying profile alone gives no tensor
formula, whereas an independently checked refutation would exclude every
ordinary formula of length at most sixteen.
