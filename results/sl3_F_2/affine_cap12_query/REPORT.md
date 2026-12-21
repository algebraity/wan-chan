# Verified finite affine-cap classification leaf

The certified ordinary rank remains **18–19**. A finite query encoding at
least twelve selected nonzero vectors of F2^5, no zero-sum triple, and no
functional constantly one on the set returned UNSAT_VERIFIED. It supports
only the affine-cap classification leaf; no tensor or physical orientation
equations are present. The exact Lean semantic model and finite refutation replay now pass;
complete tensor classification composition remains pending.

The [frozen proof specification](../../../proofs/sl3_F_2/affine_cap12_query/README.md)
and [independent emitter review](../../../proofs/sl3_F_2/affine_cap12_query/INDEPENDENT_REVIEW.md)
verify all 155 triples, 31 kernel clauses and the positive counter. The
[positive control](run1/control.json) passed all 768 CNF clauses and the
intended counter model; its decoded twelve-point set is sum-free and affine.
It ran from 18:02:18.201001 to 18:02:18.259510 UTC (0.059 seconds).

The [negative query](run1/query.json) ran from 2026-10-14T18:02:18.266094+00:00 to
2026-10-14T18:02:18.981060+00:00, elapsed 0.715 seconds, with 337
variables and 768 clauses. Its exact formula SHA256 is
`bfaf3630e8c165b98d7564f711f8da695e88c693bb84b21a0e56428d850f82eb`. Solver exit 20 and independent checker exit 0 with
VERIFIED establish the finite CNF refutation. The full
[run metadata](run1/status.json) and [run report](run1/REPORT.md) record all
input and binary hashes, process handles and timing.

The 7,418,021-byte proof remains exclusively in a retained anonymous
RAM memfd under live holder 879240. Root independently rehashed
it after solving. The [driver](../../../code/sl3_F_2/hold_affine_cap12_ram.py)
reproduces both control and query while retaining a negative history for
Lean. No proof history is written to disk or released before formal review.
No global rank bound or production tensor clause follows from this leaf alone.


The [Lean semantic review](../../../lean/sl3_F_2/affine_cap12_query/README.md)
and [formal verification](../../../lean/sl3_F_2/affine_cap12_query/verification.json)
confirm the exact intended theorem: every sum-free set of at least twelve
nonzero F2^5 vectors is contained in a functional-one affine hyperplane.
Verification ran from 18:10:44.377717 to 18:11:15.451236 UTC. Kernel replay
exhausted its 12 GB limit after 28.518 seconds; native replay passed in
2.519 seconds. Its exact trust extension is one premise,
`Sl3Rank.RamAffineCap12.verified._native.native_decide.ax_1_1`, in addition
to the three standard axioms. It is absent from the current production
formula's unchanged 124-axiom set.

The [independent parent audit](parent_audit.json) inspected the full theorem
signature and qualified axiom set, checked source/artifact identities and
rehashed the live proof. It passed from 18:15:24.703660 to 18:15:26.678919 UTC
(1.975 seconds). The [parent reproducer](../../../code/sl3_F_2/verify_affine_cap12_parent.py)
and [Lean replay recipe](../../../code/sl3_F_2/verify_affine_cap12_lean_ram.py)
are available. This completes only the finite affine-cap leaf; residual
normalization, lift semantics and code equivalence are still needed for
a universal tensor constraint.
