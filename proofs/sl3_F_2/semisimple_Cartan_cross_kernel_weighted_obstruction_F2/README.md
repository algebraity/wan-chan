# Weighted Cartan codes and small cross residuals

This strengthens the [standalone Cartan cross-code obstruction](../semisimple_Cartan_cross_kernel_obstruction_F2/README.md) in two directions needed when one extra original term participates. Both are conditional statements about full physical binary factors; neither assumes an unproved global rank or SEM live bound.

Fix distinct commuting SEM inputs x,z. The earlier proof supplies the actual cross map on W_x/span(z) and W_z/span(x), with three matching commuting axes and six independent off-diagonal images. It has no two-dimensional injective commuting graph.

## Weighted covering codes

Suppose H has at most eleven terms, its full A columns have rank at least six, and only H represents the actual restriction V_A times W_x_B times W_z_C. Put r_h=C_h(x), s_h=B_h(z). Suppose the full slices are

`sum_H r_h A_h tensor B_h=M_x`, `sum_H s_h A_h tensor C_h=M_z`.

Assume the weighted evaluation maps b↦(r_h B_h(b)) on W_x and c↦(s_h C_h(c)) on W_z both have rank four. Finally assume the supports of r and s cover H: for each h, at least one of r_h,s_h is one. These conditions are inconsistent.

Indeed the two weighted codes U,V lie in the kernel of the original full A column map, of dimension at most five. Their intersection has dimension at least three and defines a graph with injective projections. The anchor(z,x) belongs to it, because both weighted words there are r*s. This common word is nonzero by injectivity, since z and x are nonzero.

For a matching word f, each original unweighted product B_h(b)C_h(c) equals f_h. If r_h=s_h=1 this is f_h squared, which equals f_h over F2. If one weight is zero, matching forces the opposite factor value to zero, and both product and f_h are zero. Covering excludes the case of two zero weights. Hence

`tau(-,b,c)=sum_H A_h f_h=0`.

The graph is a commuting graph through(z,x) of dimension at least three, contradicting the actual quotient bound. It is essential that the code maps include the weights; an unweighted map need not lie in the full A kernel. No equality between individual A columns is inferred from a missing weight.

## A four-dimensional graph cannot hide in a small residual

Suppose H has exactly ten terms and full A rank six. Assume the unweighted full slice identities, the two rank-four radical evaluation maps, and B_H(z)=C_H(x)=the all-one word as in the earlier theorem. Suppose on V_A times W_x_B times W_z_C the actual tensor equals these ten H terms plus an arbitrary residual whose full first-factor image is contained in a subspace Z of dimension at most two. These conditions are also inconsistent.

The two four-dimensional codes lie in a kernel of dimension ten minus six equals four, so they coincide. Their matching graph has dimension four, contains(z,x), and induces an invertible graph between the two three-dimensional quotient spaces. On this graph, the H contribution cancels by the binary square identity, so every actual cross output lies in Z and spans at most two dimensions.

In the actual matching-axis bases, an invertible graph is specified by L in GL3(F2). Its cross output has the six independent coordinates v_i(Lv)_j for i≠j. The verifier enumerates all168 invertible maps and all seven nonzero inputs, with image-span ranks distributed as follows: one map has rank three, eighteen rank four, eighty-seven rank five and sixty-two rank six. In particular every such graph has actual output span at least three, a contradiction.

This finite binary GL3 calculation is a complete analytic case enumeration of a precisely stated three-dimensional linear graph. The graph is derived from the original full code maps; it is not a coordinate normalization of the decomposition. The six independent actual cross images make its coordinate image rank equal to its physical full covector image rank. A single extra ordinary summand has residual first image dimension at most one and is covered automatically.

## Verification and scope

The verifier pins the completed168-pair actual cross-map proof, rechecks the six-image ranks in every record, checks all six weighted coordinate truth cases, and generates all168 invertible quotient maps with their seven full cross-coordinate outputs. The full mathematical argument above supplies the two code-map implications. It does not presume that arbitrary unweighted codes satisfy the weighted slice identities.

Run `python -B proofs/sl3_F_2/semisimple_Cartan_cross_kernel_weighted_obstruction_F2/verify.py` after freezing. Independent and fresh root replays pass. Lean composition and production admission remain pending. No extension-field conclusion follows from the binary square and finite-field graph calculation. The full tensor rank remains18–19.
