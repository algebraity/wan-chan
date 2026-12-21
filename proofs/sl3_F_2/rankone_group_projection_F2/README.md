# Equal-product groups in the nine projected FLAG slots

Let a_t,b_t,c_t be binary three-vectors for nine slots. Suppose every a_t⊗c_t is nonzero, the b_t span dimension three, the sum of a_t⊗b_t⊗c_t vanishes, and both AC and BA product spans contain the three-dimensional alternating matrix space S. Then the AC product span has dimension six and its nine product columns are distinct.

Group equal AC products. A nonzero binary outer product determines its ordered factors, so a and c are individually fixed in each group. Write k for the group count, r for the AC span dimension, s_g for the sum of b in group g, and H for the span of these sums. The zero cube gives `r+dim H≤k`. The original independent B rows also give `r+3≤9`. The ordinary Alt3 floor gives `r≥5`.

Project B by any linear map killing H. Each group now sums to zero. Its group indicator is an independent linear relation among the projected BA columns. More explicitly the disjoint indicator matrix has a right inverse obtained by selecting one slot per group; multiplying the product-column matrix by its transpose is zero. Therefore the projected product span dimension is at most `9−k`.

If r=5, the frozen six-point theorem gives k≤6. When k=5, H=0 and the unprojected BA floor five exceeds `9−k=4`. When k=6, H has dimension at most one; two independent annihilating rows give a rank-one generated image containing a two-row Alt3 image of span dimension at least four, exceeding three. In rank six, the same contradiction handles k=6 or seven. For k=8, H has dimension at most two and a nonzero annihilating row leaves an Alt3 image of dimension at least two, exceeding one. Thus k=9 and r=6.

The [matching Lean package](../../../lean/sl3_F_2/rankone_group_projection_F2/README.md) proves the indicator rank, group-sum identities, factor uniqueness, annihilating row existence, actual projection transport, and the final theorem. All axioms are the three standard Lean axioms; no catalogue or native premise is used. Zero and repeated opposite B vectors are permitted by the generic theorem.

This supplies step 3 of the [full `(5,4,5)` FLAG proof](../flag_near5_tight_four_obstruction18/README.md). The full actual-decomposition bridge and its later finite subset exclusions remain separate pending work. The certified ordinary rank interval remains 18–19.
