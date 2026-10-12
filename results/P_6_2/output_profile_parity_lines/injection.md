# Existing output parity relations

**Status: APPLIED_VERIFIED.** This addition makes no satisfiability or rank
claim. Both searches were already running and have not stopped.

For each of 748 canonical nonzero mask triples `a < b < c` with `a xor b = c`,
the thirteen existing output flags satisfy the frozen four-clause XOR
encoding. The selected triples meet one of the masks 1, 73, 146, 170, 219
or 255. The identity uses linearity of evaluation, independently of any
contraction lower bound. Every old assignment value is retained.

The [analytic proof](../../../proofs/P_6_2/output_profile_parity_lines/proof.md),
[line and standalone-profile theorems](../../../lean/P_6_2/output_profile_parity_lines/Lines.lean),
[complete joint theorem](../../../lean/P_6_2/output_profile_parity_lines/Complete.lean),
[semantic correspondence](../../../lean/P_6_2/output_profile_parity_lines/semantics.md),
[complete 89-module compilation](../../../lean/P_6_2/output_profile_parity_lines/verification.json),
and [fresh independent compilation](formal_verification.json) establish the
mathematical extension. Printed dependencies use only `propext`,
`Classical.choice` and `Quot.sound`.

The [emitter](../../../code/P_6_2/output_profile_parity_lines.py),
[literal audit](../../../lean/P_6_2/output_profile_parity_lines/emitter_audit.json),
[independent native review](../../../proofs/P_6_2/output_profile_parity_lines/agent4_review.md),
and [formal binding addendum](../../../proofs/P_6_2/output_profile_parity_lines/agent4_formal_binding.md)
bind all 748 triples and the exact old primary/DAG literal IDs in both
allocations. The addition uses no fresh variables, 38,896 ternary clauses
and 116,688 signed literal occurrences.

| Search | Started UTC | Added UTC | Variables after | Clauses after | Evidence |
| --- | --- | --- | ---: | ---: | --- |
| Ordinary tensor, epoch 9 | 2026-10-11T13:19:53.153060Z | 2026-10-11T14:52:45.045810Z | 21,268 | 325,155 | [Injection](../rank16/output_parity_lines_injection.json), [exact reconstruction](../rank16/epoch9_reconstruction.json) |
| Necessary profile, epoch 2 | 2026-10-11T14:05:06.142899Z | 2026-10-11T14:52:38.780625Z | 3,471 | 183,584 | [Injection](profile_injection.json), [exact reconstruction](../output_profile/epoch2_reconstruction.json) |

All twenty original tensor processes and all four original profile processes
acknowledged this addition with their learning retained. The injection
records contain the packet digests and every bound artifact hash. Both
searches remain inconclusive; any terminal refutation requires independent
RAM replay and a final formal-scope audit. A satisfying necessary profile
alone supplies no tensor decomposition.
