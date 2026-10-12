# Complete per-case saved-weight bindings

The [accepted compilation census](../../../results/P_6_2/output_graph_branch_cover_verification/case_weight_bindings_kernel_verification.json)
covers `Case####WeightBinding.lean` for every case index 0–2,430. Each module's
`weight_array_eq` accepts equality of the entire original case weight array
with the original literal representative's ordered-weight array. Its
`weight_binding` then identifies the case getter at every coefficient index
in `Fin 256`, using [CaseWeightBindings.lean](CaseWeightBindings.lean).

For case index `j`, the literal is precisely representative block `j / 16`,
slot `j % 16`. The stored array and getter retain the same coefficient labels
throughout. Whole-array equality is checked in the ordinary Lean kernel;
the getter theorem substitutes that equality into the original defaulted
array access. The [analytic weight-chunk argument](../../../proofs/P_6_2/output_graph_branch_cover_verification/case_weight_chunks.md)
explains the literal data layout.

The record authenticates all 2,431 current public sources and retained
accepted output objects. Its reported theorem axioms are `propext` and
`Quot.sound`. This is a successful compilation census. It does not claim
a new before-compilation imported-object manifest or independently complete
recursive import closure for every module.

Grouped case checks separately freeze and authenticate their imported
weight-binding objects, accept all original rows and roots, and conclude
exclusion of every necessary linear graph. The actual representative getter
and accepted natural-weight meaning are also supplied separately. Consequently
this complete weight-binding census supplies a required connection but does
not by itself exclude all graphs or establish an exact rank.
