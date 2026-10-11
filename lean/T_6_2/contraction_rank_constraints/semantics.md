# First-input contraction and minor certificates for truncated multiplication

**Status: CHECKED.** `Contraction.lean` passed Lean 4.34.1 with mathlib
revision `d13f23b723b8a846827a245b89c10fc7d3f11612`. Its successful source/object
binding and axiom audits are in
[verification.json](../encoding_semantics/verification.json). The four printed
theorems use only standard `propext`, `Classical.choice`, and `Quot.sound`.
There is no custom axiom, `sorry`, or native decision oracle.

The imported [quotient semantics](../encoding_semantics/semantics.md) proves
that the tensor is actual multiplication in F2[x]/(x^6), in basis
1,x,x^2,x^3,x^4,x^5. Here `matrix a` has output row k and second-input column
j, with entry sum_i a[i] T[i,j,k]. `mulVec_is_truncatedProduct` proves that
its action on every b equals the actual truncated product. This concerns the
nilpotent quotient, with no cyclic reduction or cyclic CRT assumption.

`contraction_entries` expands any ordinary coefficient formula directly into
the matrix entries. For a fixed first input a, the scalar `linearEval(u[s],a)`
is either zero or one in `ZMod 2`. Let S be precisely those indices where it
is one. `contraction_rank_bound` proves entry by entry that the actual
multiplication matrix factors as C B, where C contains the actual output
columns for S and B their matching second-input rows. Inactive terms vanish.
The proved rank-of-product and rank-at-most-column-count lemmas give

    rank(matrix a) <= card {s : Fin r // linearEval(u[s],a)=1}.

The two input families and all output vectors remain arbitrary and
independent. Zero and repeated terms are allowed, and no minimality premise
is needed. This is a first-input contraction theorem; broader slot or exact
rank statements require separate proofs.

`minor_rank_lower` supplies the general finite-certificate interface. If an
n-by-n submatrix of an actual six-by-six field matrix A has a supplied right
inverse N, then n=rank(I)=rank(minor*N)<=rank(minor)<=rank(A). The theorem
does not need separate injectivity assumptions on the selected rows and
columns: the verified inverse identity suffices.

Thus a target-specific finite table of actual minors and their inverses can
produce necessary first-form weights after its entries and inverse equations
are checked. This module supplies no such table, no exact rank spectrum, and
no new solver clause by itself. Compile the imported truncated quotient first;
the audit records the subsequent one-thread compiler invocation.
