# General matrix radical defect

`Linear.linear_radical_defect` proves

`rank(B ∘ C) + rank(B_R) + rank(C_R) ≤ dim V`

when `B_R ∘ C=0`, `B ∘ C_R=0`, and `im C_R ⊆ im C`.
The proof applies rank-nullity first to B restricted to im C, then to B_R.
The subimage im C_R lies in the first kernel, and im C lies in the second.

`Matrix.matrix_radical_defect` specializes this to arbitrary-field matrices:

`rank(B Cᵀ) + rank(L B) + rank(L C) ≤ number of columns`

under `L(B Cᵀ)=0` and `(B Cᵀ)Lᵀ=0`.
`FiniteSum.sum_radical_defect` provides the identical bound for a finite sum
of outer products. All three modules compile with only propext,
Classical.choice and Quot.sound. The subsequent plane-live12/13 arguments
still require separate formal composition; this lemma alone asserts no new
bound on the actual tensor.
