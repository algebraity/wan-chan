# Semantic verification: first-input contraction and minor certificates

The complete analytic proof is [proof.md](../../../proofs/C_6_2/contraction_rank_constraints/proof.md).
`Contraction.lean` compiled successfully using Lean 4.34.1 and mathlib
`d13f23b723b8a846827a245b89c10fc7d3f11612`. All four printed theorems report
only standard `propext`, `Classical.choice`, and `Quot.sound`; there is no
`sorryAx` or custom axiom.

The formalized result is the **first-input** contraction inequality, the exact
multiplication matrix correspondence, and the general invertible-minor
lower-rank principle. Broader slot inequalities, polynomial gcd ranks, and
full-spectrum explorations were archived under `.work/agent2`; they are not
claimed by this result. The public analytic proof states exactly the checked
fragment.

`matrix a` has row/output index `k` and column/second-input index `j`, with
entry `sum_i a_i T_{i,j,k}`. `mulVec_is_convolution` proves that multiplying
this matrix by every second-input vector gives exactly convolution. Combined
with the genuine quotient correspondence in `encoding_semantics/Quotient.lean`,
this is the matrix of multiplication by the actual quotient element with
coordinates `a`.

`contraction_entries` derives its entries directly from ordinary tensor
coefficient identities, with arbitrary independent input families `u,v` and
output family `w`. For a fixed input `a`, `zero_or_one` checks that every
field scalar is zero or one. The active subtype contains precisely the
summand indices whose first-input scalar evaluation equals one.
`contraction_rank_bound` factors the multiplication matrix into the matrix
of active output columns and the matrix of active second-input rows. The
factorization is proved entry by entry, including elimination of inactive
terms. Mathlib's proved rank-of-product inequality and rank-at-most-number-
of-columns inequality then give the bound by the **number of active terms**.
Zero or repeated factors remain allowed throughout; no minimality or
symmetric-decomposition assumption is needed.

`minor_rank_lower` says that a square submatrix multiplied by an explicitly
supplied matrix equals the identity only if the full matrix has rank at
least the minor's size. It invokes identity-matrix rank, product rank, and
submatrix rank inequalities. Its row and column maps need no separately
assumed injectivity; the verified inverse equation itself makes any
problematic duplicate rows/columns impossible. This lemma turns explicit
finite inverse certificates into actual linear-algebra rank lower bounds.

Reproduce with the local scratch Lean/mathlib environment documented in
`../encoding_semantics/semantics.md`, after compiling its imported quotient
module:

```
.work/agent3/check.sh lean/C_6_2/contraction_rank_constraints/Contraction.lean
```
