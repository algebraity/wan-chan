# Ordinary rank of T_7(2) is at least sixteen

**Every ordinary bilinear formula for the actual algebra
F₂[x]/(x⁷) has at least sixteen summands.** The lower bound is an
unconditional Lean theorem with a complete internal finite certificate.
Both input-functional families are independent; outputs are arbitrary,
and zero and repeated terms are allowed at every natural formula length.

The [complete mathematical proof](../../../proofs/T_7_2/rank_16_lower_bound/proof.md)
and [literal certificate](../../../proofs/T_7_2/rank_16_lower_bound/certificate.json)
give 200 support nodes, 441 tensor-preserving maps and 2,941 child edges.
The [explicit edge coordinates](../../../proofs/T_7_2/rank_16_lower_bound/edge_containment.md)
prove the actual child-to-parent kernel containment required by the
universal support argument. Twenty plane leaves use point contractions;
ten use the closed square-zero pencil theorem with checked actual slices
and inverse minors. Strict earlier-child indices allow strong induction
through every node.

At the full seven-dimensional root, all 127 nonzero covectors occur.
The child bounds sum to `120*15 + 6*14 + 13 = 1897`, exceeding
`126*15 = 1890`. Exact hyperplane support averaging gives at least
sixteen active first-input forms. Their number is at most the original
formula length, proving the lower bound.

[Complete.lean](../../../lean/T_7_2/rank_16_lower_bound/Complete.lean)
proves the coefficient, genuine quotient-product and arbitrary
quotient-functional statements. Four direct unconditional theorem types
are checked in [EndpointTypes.lean](../../../lean/T_7_2/rank_16_lower_bound/EndpointTypes.lean).
The [semantic explanation](../../../lean/T_7_2/rank_16_lower_bound/semantics.md)
describes the actual finite instance and all interpretation bridges.
No outside rank assertion, orbit census, native-checker result,
`NoThirteen` argument or solver conclusion is a theorem premise.

The [release audit](formal_verification.json) covers all 109 transitive
project source/object pairs. It authenticates 105 exact original
successful compilations and freshly checks four modules: the generic
T₆ quotient and square-zero pencil, then the final T₇ theorem and its
type guards. The fresh commands ran between
2026-10-12T06:04:58.439278Z and 2026-10-12T06:05:17.904298Z.
The [independent final review](../../../proofs/T_7_2/rank_16_lower_bound/agent4_formal_review.md)
and [immutable binding](../../../proofs/T_7_2/rank_16_lower_bound/agent4_formal_binding.json)
physically authenticate all 109 original before-command manifests,
1,956 actual import tuples and the selected source/object bytes.
Their [read-only compiler checker](../../../proofs/T_7_2/rank_16_lower_bound/verify_formal_bindings.py)
and [independent literal checker](../../../proofs/T_7_2/rank_16_lower_bound/verify_lean_literals.py)
retain separate executable verification scopes.

The original [complete audit](../../../lean/T_7_2/rank_16_lower_bound/formal_verification.json)
and [type audit](../../../lean/T_7_2/rank_16_lower_bound/endpoint_types_verification.json)
are also preserved. Two historical generic T₆ producer records lacked
before-command import manifests; the release freshly compiled both
modules with complete provenance. The distinct historical and new
object versions are recorded without equating objects by source hashes.

The [earlier native review](../../../proofs/T_7_2/rank_16_lower_bound/agent4_native_review.md)
and [binding](../../../proofs/T_7_2/rank_16_lower_bound/agent4_native_binding.json)
separately corroborate the full mathematical certificate. Native and
literal checks supply no assumption to the kernel theorem.
Only `propext`, `Classical.choice` and `Quot.sound` occur in the accepted
theorem axiom reports. Lean is 4.34.1, commit
`5045d0056413266e57c625dcd7c365b10e377c52`; mathlib is
`d13f23b723b8a846827a245b89c10fc7d3f11612`.
[Fresh-source reproduction](../../../lean/T_7_2/rank_16_lower_bound/reproduce.md)
checks the entire public closure without retained private objects.

This lower bound used no CDCL refutation. The separate
[rank-seventeen search](../rank17/result.md) began at
2026-10-12T04:36:58.460552Z and remains running, with no stop time or
SAT/UNSAT conclusion. At release it has 12,352 variables and 80,440
clauses after five accepted additions. Its actual numerical snapshot
is preserved separately in the [machine-readable lower-bound record](result.json).
CaDiCaL derived proof clauses are not stored on disk.

Together with the [verified upper bound eighteen](../rank_18_upper_bound/result.md),
this proves `16 ≤ R(T_7(2)) ≤ 18`. The exact rank remains unresolved.
See the [complete algebra summary](../SUMMARY.md) for the current search,
all retained proofs and references.
