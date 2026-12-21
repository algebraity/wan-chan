# Separate review of exact relation-map minimalization and capacities

PASS for the complete proof-first abstract lemma and its stated necessary H11/AH-seven interface. I read the entire README, SHA256 `c5ad2fda1ceecfa9caa08ff747b329e17e458760d826ec46ba3abaa2a2f06a9d`. This is a mathematical review only: no finite, negative, Lean, production, H11-exclusion or global-rank gate is asserted, and no exploratory code was run. H12 and H13 are explicitly outside the application.

## Exact image and general-field deletion

The hypothesis **Psi(ker beta)=L** is essential. Surjectivity of beta gives dim ker beta=n-b. The exact image has dimension j, so n>=b+j. If n>b+j, rank-nullity supplies a nonzero delta in ker beta with Psi(delta)=0. At a coordinate k with delta_k nonzero, the general-field correction d-(d_k/delta_k)delta has zero kth coordinate. Its retained beta image and Psi image are respectively zero and the original Psi(d). The signs and division in this formula are correct over arbitrary fields; addition is the F2 specialization, not a general-field convention.

The retained beta stays surjective because the same beta(delta)=0 expresses the removed b_k as a linear combination of the other original columns. They are unchanged and hence still nonzero. Every vector of the retained beta kernel lifts by inserting zero at k to a vector of the original kernel, on which the correction map returns the original retained vector. Thus correction-and-deletion maps onto the full new beta kernel, not merely a selected subspace. The retained Psi image is exactly L in both directions. Each iteration preserves these facts, so at size b+j its kernel has dimension j and maps onto L, giving the claimed isomorphism. The argument also handles j=0; the terminal retained middle columns then form a basis.

Neither distinctness nor projective normalization of the middle columns, parity of a relation, independence of third columns, nor a constant third evaluation is used. The retained c_i are the same original columns. This is a quotient of coefficient relation maps and does not remove an asserted tensor summand from a full decomposition. In particular image containment in L, a larger image containing L, or the image of only a proper subspace of ker beta would not justify the rank-nullity count or the final isomorphism onto the specified L.

## Simultaneous middle-subspace capacities

Fix one retained minimal relation map, so Psi is injective on its entire beta kernel. For any middle subspace U, let I_U be the retained original positions with b_i in U. The kernel of their restricted middle map has dimension N_U-r_U. Its zero extension to all retained positions is an actual subspace of the same original beta kernel. Its Psi image lies both in L and in the canonically embedded U tensor C. Injectivity therefore gives

`N_U-r_U <= dim(L intersect (U tensor C))`,

and hence the stated two inequalities. These hold simultaneously for all U for that one chosen retained support. They do not permit independently selecting a different retained support for each U.

For a nonzero v, c maps to v tensor c injectively over a field. Thus the dimension of the intersection with <v> tensor C equals dim F_v, yielding the projective multiplicity bound 1+dim F_v. In a rank-one-free L, every F_v is zero, so at most one retained column lies on each projective direction; over F2 these are distinct nonzero middle vectors. For U=0 the count is zero because the original retained b_i are nonzero. Higher-dimensional capacities constrain the full supported relation space and can be stronger than testing whether some nonzero output matrix has its image in U. None of these necessary dimension bounds is a sufficiency theorem for possible c_i.

## Exact original H11 interface

The application retains the original source, selected and other families, I5/H11/G2 slots, selected thirteen-live premise, full AH rank seven and restricted BH rank four. The actual third-x zero block gives row(A_H) contained in ker(B_H restricted to W_x) inside the same eleven-coordinate coefficient space. The first has dimension seven and the second has dimension eleven minus four, also seven. Thus they are equal. This is the exact equality required for the abstract image hypothesis, not merely a dimension comparison in unrelated factor spaces.

The same two full C_G columns kill x, so their span has dimension at most two inside the seven-dimensional Ann(x). It can always be extended to an actual two-space Q there, even if it has smaller dimension or includes a zero relaxed column. With R=Ann(Q), the original I is middle-zero and G third-zero on V times W_x times R. The unchanged H11 therefore supplies the actual cross. Its first-slice image is precisely Psi(row(A_H)); equality of the coefficient subspaces makes this **exactly Psi(ker beta)=L_R**. All original restricted H middle columns are nonzero by the selected liveness hypothesis, so the abstract assumptions are satisfied.

The minimalization is allowed to lower the number of retained columns below eleven when the actual first-image dimension j is below seven. It preserves their original b_h and restricted c_h and the same full actual L_R. Retained columns still have their original x evaluation one, but a later necessary-condition relaxation may forget that condition and the discarded columns. Such forgetting cannot invalidate a negative obstruction if every relaxed candidate is eventually excluded; finding a relaxed candidate would not produce a decomposition or upper bound.

All actual two-spaces Q in Ann(x) must be covered. There are 2,667, not only planes contained in the twelve earlier special U3 spaces. Extra actual first kernels and lower j must remain in that complete domain. No exploratory finite census or suggestion of a large excluded subset is counted as an accepted negative input by this review.

## Boundary and independence

The exact row equality is specific to the stated **H11/AH-seven/BH-four** interface. At H12 or H13 with those same ranks, ker beta has dimension eight or nine while row(A_H) still has dimension seven. The actual cross supplies only Psi(row(A_H)); no identity of its image with Psi of the larger full kernel has been derived. Applying this minimalization to that larger kernel would therefore require an additional theorem. **H12 and H13 are excluded from this application, not excluded as decompositions.**

Root authors this abstract statement and its proposed actual application; I previously reviewed related binary coefficient-kernel quotients and original H interfaces. This is a separate full mathematical/interface review with that overlap disclosed, not independent discovery. The abstract linear-algebra proof is valid over any field, while the displayed actual domain and future finite use are F2-specific. It gives no algebraic-closure tensor-rank bound, no accepted H11/AH-seven obstruction, no whole H11/H12/H13 or global result, and no actual Lean or production change. The ordinary binary interval remains **18–19**.
