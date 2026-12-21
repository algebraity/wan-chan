# Minimal relation maps and middle-subspace capacities

This is a proof-first linear-algebra statement. It gives necessary conditions for the remaining original H11/full-first-rank-seven form. It does not exclude that form, H12/H13 or rank18. No finite, Lean or production gate is claimed. The abstract argument works over any field; the finite application below is only over F2.

## Exact relation-map interface

Let K be a field, B a vector space of dimension b and C a finite-dimensional vector space. Fix n nonzero original columns b_i spanning B and arbitrary columns c_i in C. Define

beta: K^n -> B, beta(d)=sum_i d_i b_i,

Psi: K^n -> B tensor C, Psi(d)=sum_i d_i b_i tensor c_i.

Write D=ker beta and assume the EXACT image Psi(D) is a specified matrix space L of dimension j. Containment in a larger space, or the image of a proper subspace of D, is insufficient for this hypothesis.

There is a subset of these original columns, still nonzero and spanning the SAME B, of size exactly b+j such that its new relation map is an isomorphism from its new beta kernel onto the SAME L. Every retained b_i and c_i is unchanged. This deletes coordinates in a relation map; it does not delete summands from an asserted full tensor decomposition.

Indeed dim D=n-b, so n>=b+j. If n>b+j, choose nonzero delta in ker(Psi|D) and k with delta_k nonzero. For d in D put

P(d)=delete_k(d-(d_k/delta_k)delta).

Both beta(delta) and Psi(delta) vanish. Therefore the retained maps satisfy beta' P(d)=0 and Psi' P(d)=Psi(d). Conversely every d' in ker beta' lifts to D by inserting a zero k coordinate, so P maps onto the new kernel and the new Psi image is exactly L. The retained beta is still surjective: beta(delta)=0 expresses b_k as a combination of the retained b_i. They remain nonzero because they are unchanged. The new kernel has dimension n-1-b. Repeat until n=b+j. Its kernel then has dimension j and maps onto L, so the restriction of Psi is an isomorphism.

No assumption about parity, distinct columns, a constant third coordinate or independence of the c_i was used. Over F2 the pivot coefficient is one and the displayed subtraction is addition.

## Every middle subspace imposes a capacity

Work with the retained minimal relation map, so Psi|D is injective. For any subspace U of B let I_U be its retained original column positions, N_U their number and r_U the rank of their b_i. Relations supported in I_U have dimension N_U-r_U and map into

L_U=L intersect (U tensor C).

Injectivity on D implies

N_U <= r_U + dim L_U <= dim U + dim L_U.

This holds simultaneously for every U. It is a necessary condition, not a sufficient criterion for existence of the original c_i.

For a one-dimensional U=<v>, write F_v={c:v tensor c belongs to L}. Then dim L_U=dim F_v, so at most 1+dim F_v retained columns can lie on that projective direction. If L has no nonzero rank-one matrix then every F_v is zero, and all retained b_i are projectively distinct. Over F2 they are distinct nonzero vectors. For each two-dimensional U, every original three-point line relation must fit the dimension of L_U; the higher-dimensional capacities also constrain combinations of those relations. Counting only the existence of a nonzero matrix in L_U can lose these simultaneous dimension constraints.

## Application to the original H11/full-AH-seven interface

Retain the original binary source A, selected B and other C families, actual SEM x, original I5 and thirteen selected-live positions H11 union G2. Use the usual full outside source identity and mu-one hypotheses: I is middle-zero on W_x, H has C_h(x)=1 and G has C_g(x)=0. Suppose the full H first factors have rank seven and the restricted middle H columns have rank four. Every restricted middle H column is nonzero by selected liveness.

The actual zero-x third slice gives A_H times the transpose of B_H|W_x equal to zero. Thus row(A_H) is contained in ker(B_H|W_x). Both spaces have dimension seven, so they are EQUAL. This equality uses H11; it must not be transferred to H12 or H13, whose selected-middle kernels are larger.

Let Q contain the same full C_G span and be a two-dimensional covector space in Ann(x). Such a Q exists because there are two G slots and both full C_G kill x. Padding a smaller span to Q is allowed and introduces no new nonzero factor assumption. Put R=Ann(Q), of dimension six and containing x. On V times W_x times R, I is middle-zero and G is third-zero, so the SAME H11 supplies the complete actual tensor. Define its actual first-slice image L_R in W_x^* tensor R^*.

For the retained H columns b_h=B_h|W_x and c_h=C_h|R, the image of row(A_H) under Psi is exactly L_R. The preceding equality row(A_H)=ker beta therefore gives EXACTLY Psi(ker beta)=L_R. The abstract theorem applies. Writing j=dim L_R, it produces a minimal relation map of j+four retained original columns. Every point, line and hyperplane U in W_x^* must satisfy the capacity inequality above. If L_R is rank-one-free, those j+four columns must be distinct nonzero vectors among the fifteen points of F2^4.

This is a relaxation: the discarded original columns and the additional requirement c_h(x)=one need not be reconstructed. Consequently failure of these necessary conditions would be a valid obstruction, but satisfying them provides no decomposition and proves no upper bound.

The full set of possible Q consists of all2667 two-dimensional subspaces of Ann(x), with x expressed in the fixed actual basis. No restriction to the twelve special U3 spaces or their74 contained planes is justified. All actual cross coefficients and each L_U must be reconstructed before any finite negative claim. Possible extra first kernels must be retained: some L_R have dimension below seven and therefore use fewer than eleven minimal columns.

## Verification scope and next work

The exploratory scratch census rebuilds literal actual tensor arithmetic and the complete2667 Q domains. It is not a frozen theorem packet and is not an input for Lean or the solver. It suggests that the capacities remove many possible minimal supports; remaining supports and repeated-direction cases require further analysis. A proof eliminating all necessary relation-map interfaces has not been obtained.

Any accepted finite obstruction will need complete source and mathematical review before freeze, positive coefficient certificates or an independently verified exact calculation, unchanged and separate replays, a restored root gate and subsequent actual Lean formalization before production use. The ordinary binary tensor rank remains18–19. The field-independent abstract lemma alone gives no bound over the algebraic closure.
