# Semantic correspondence of the H7 first-form profiles

`Profiles.lean` proves an exact integer counting statement for lists of binary
linear forms on a three-dimensional space. Its final theorem is
`TanukiC62.HyperplaneProfiles.forms_perm_canonical`. The accompanying analytic
result is `proofs/C_6_2/local_hyperplane_profiles/proof.md`.

A form is a `Fin 8` integer whose three low bits are its coefficients in the
ordered basis of H. `dot a h` is the parity of the ordinary coordinate dot
product. Thus `weight fs a` counts exactly the list entries whose form takes
value one at input `a`; repetitions contribute with their multiplicity, and
zero forms are allowed in the initial list. The target lower profile is
`[0,4,4,4,2,4,4,4]`, corresponding to the actual multiplication contraction
ranks for H = span(1,theta,theta epsilon) in the separate native-algebra proof.

The theorem assumes at most seven columns and these eight scalar inequalities.
It proves that the entire list is a permutation of one of the seven explicit
canonical lists. In particular its length must be seven and there are no zero
forms. No premise about the second input forms or the output vectors is used.
The permutation statement permits repeated forms and will be used to reindex
whole summands, never just one tensor factor.

`weighted_counts` and `sum_counts` relate list multiplicities to weights and
length. `profile_arith` derives bounds on all eight multiplicities using
integer arithmetic. Its finite remainder is checked by ordinary kernel
`decide` on 432 bounded tuples. This is an exhaustive bounded classification,
not a floating-point optimization or an imported theorem. `classified_counts`
identifies each tuple with the corresponding canonical list;
`List.perm_iff_count` supplies the final list permutation.

The file is checked with Lean 4.34.1 and mathlib v4.34.1 using
`.work/agent3/check.sh`. Printed axiom audits contain only Lean/mathlib's
standard `propext`, `Classical.choice`, and `Quot.sound`; there are no `sorry`,
custom axioms, or `native_decide`. This result proves the counting/profile
classification. The separate H tensor proof must supply actual coefficient
semantics and the contraction inequalities before claiming a tensor-rank bound.

`Reordering.lean` closes the bridge to arbitrary actual field-valued H formulas.
It uses the checked complete three-bit representation of every covector,
converts contraction-rank cardinalities to the integer list weights, and
applies the classification. Equal form counts give equal-cardinality fibers;
`Equiv.ofFiberEquiv` supplies a permutation of the seven summand positions,
including repeated forms. `exact_reindexed` applies that same permutation to
both covectors and the output vector and proves coefficient invariance by
`Equiv.sum_comp`. Its final theorem `exact_h_reordered` therefore covers every
actual seven-term ordinary H formula, not merely formulas supplied as mask
lists. The reordering proof also passes the standard-axiom audit.
