# Cross-mode weight13 at all206 rank6 directions in length18

## Statement

Let τ be the sl3(F2) symmetric trace tensor. For each of the206 binary directions x with contraction rank6, every length18 decomposition satisfies

    wt_a(x)+wt_b(x) ≥ 13,
    wt_a(x)+wt_c(x) ≥ 13,
    wt_b(x)+wt_c(x) ≥ 13.

Equivalently, at most one of the three families has weight6 at x. The directions are all existing classes5,6,25 and27. No distinctness, nonzero-factor condition, flag bound, certified3D tensor rank, pencil tensor rank or prior tensor-rank lower bound is required.

## Complete proof

We prove a generic implication. Let x,y be distinct nonzero binary vectors such that the contraction M_x=τ(x,-,-) has matrix rank6, y lies in its radical, and both contractions at y and z=x+y have rank at least4. Suppose the symmetric alternating tensor τ has18 summands a_t⊗b_t⊗c_t.

Every family has weight at least6 at x and at least4 at y and z, by the matrix-rank slice bound. Suppose two families, say a and b, both have weight6 at x. Their slice decompositions attain matrix rank. Since τ is symmetric alternating, x is in the radical of M_x, and the checked tight-slice radical theorem gives

    a_t(x)=1 ⇒ b_t(u)=c_t(u)=0 for every u∈ker M_x,
    b_t(x)=1 ⇒ a_t(u)=c_t(u)=0 for every u∈ker M_x.

At u=x, the6 active a-slots and6 active b-slots are disjoint, and c vanishes on those12 slots. Its weight is at least6, so it is active precisely on the remaining6 slots. Thus all three families have weight6 at x, and their active sets partition all18 summands. The same tight-slice theorem now applies to c as well.

Let G be the six slots active in family a at x. At u=y, the radical vanishings at the b and c groups show that a_t(y)=0 outside G. Inside G, a_t(x)=1, so binary linearity gives

    a_t(z)=a_t(x)+a_t(y)=1+a_t(y).

Outside G both evaluations at y and z vanish. The y and z support sets are consequently disjoint complements within G, yielding

    wt_a(y)+wt_a(z)=|G|=6.

Both nonzero contractions have rank at least4, so the slice bound gives wt_a(y)+wt_a(z)≥8. This is a contradiction. Two families cannot both have weight6 at x.

Each family weight at x is at least6. If a pair had sum at most12, both would equal6, which was excluded. Thus every pair has sum at least13. The reasoning is invariant under permuting the modes because the trace tensor is symmetric.

For actual sl3, every nonzero binary direction has contraction rank4 or6. Each rank6 contraction has a two-dimensional radical containing x. Hence that radical contains y outside{0,x}, and z=x+y is also nonzero. Both have contraction rank at least4. `directions.json` supplies such an explicit y for every one of the206 rank6 directions. Each listed matrix equation M_x y=0 and each rank is directly checked against the actual trace tensor; Gaussian nullspace discovery is not a premise.

The original122-direction derivation required y to have rank6. The complement identity above, found by Agent4, removes that requirement and gives the stronger206-direction statement using the universal matrix rank4 floor.

## Finite data and packet meaning

The data cover all206 rank6 directions and can be used directly without orbit transport. For each x, a Boolean packet may assert the three positive threshold clauses

    atLeast7(weight_a(x)) OR atLeast7(weight_b(x)),
    atLeast7(weight_a(x)) OR atLeast7(weight_c(x)),
    atLeast7(weight_b(x)) OR atLeast7(weight_c(x)).

The mathematical result guarantees at least one true weight threshold in every pair. Canonical intended threshold values extend every valid decomposition to sound one-direction positive cardinality counters. Three clauses per direction give618 such clauses; gate costs depend on available counters. Agent3 must formalize the implication and verify packet composition before Agent1 admits it.

The independent audit constructs the tensor from packed3×3 matrix multiplication and checks ranks by exhaustive row-span cardinality. It independently checks x,y∈ker M_x, x,y,z≠0 with x≠y, all listed ranks, and completeness of the206-direction witness property. The generic tensor symmetry and alternation are checked from actual matrix coefficients. The formal target uses the existing `tight_slice`, alternation and matrix-rank floors, with no new computational tensor-rank premise.

This proof uses binary complementarity:1+a_t(y) is the opposite of a_t(y). It does not automatically extend to the algebraic closure of F2, where both a_t(y) and1+a_t(y) may be nonzero. The tight-radical facts are field-stable; the complement counting argument needs a separate extension-field proof.
