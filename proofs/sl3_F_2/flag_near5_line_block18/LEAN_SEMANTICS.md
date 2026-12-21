The weight-seven part of the reviewed proof is now formalized in the
[matching Lean folder](../../../lean/sl3_F_2/flag_near5_line_block18/README.md).
The public theorem `Sl3Rank.Sl3.FlagLine.flag_impossible` has only actual
ordinary tau decomposition, r≤18, FLAG membership, and weights `(5,7,5)` as
premises. It covers all zeros, repeats and full-factor extensions.

The formal argument uses the frozen complete P5 classifier in place of the
separate polynomial fibre argument. At weight seven the active defect makes
one opposite block a nonzero line alpha and the other a subspace of some
binary plane with independent beta,gamma. Compressing the active block into
`alpha⊗beta` and `alpha⊗gamma` leaves six real slots. Actual Alt3 containment
and the zero U-cube with middle rank three force the resulting AC span to have
dimension five. P5 forbids both nonzero products with common alpha and different
right factors. Both aggregate middle factors may be zero; the proof retains
them and does not infer nonzero factors from their coefficients.

Every rank, plane choice, pair-space containment, zero-cube identity and
coordinate transport is discharged inside Lean. The actual theorem has the
three standard axioms plus the inherited FLAG rank-thirteen premise, with no
new native premise. The generic compression theorem is standard-axiom only.
The broader all-k rank-one-block lemma in the primary mathematical README is
not yet claimed by this frozen weight-seven verification.

See [source inventory](../../../lean/sl3_F_2/flag_near5_line_block18/verification.json)
and [fresh-source replay](../../../code/sl3_F_2/verify_flag_seven_line_block18_lean.py).
No production formula is changed here and the global rank interval stays18–19.
