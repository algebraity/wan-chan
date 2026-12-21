# Projecting rank-one spans containing Alt3

Let S be the alternating 3 by 3 matrix space over F2 and let P contain S. A nonzero row map L:F2^3→F2 gives dim L(P)≥2 because L(S) is the two-dimensional image of a rank-two alternating matrix. This holds for arbitrary P.

Now suppose P is spanned by rank-one matrices and L has two independent rows. Its image Q is again rank-one spanned and contains the three-dimensional space L(S). The rank-one matrices belonging to L(S) span only a two-dimensional subspace: this is checked for all 42 ordered independent binary row pairs by the frozen projected slice-space records. If dim Q≤3, containment and dim L(S)=3 give Q=L(S). Every rank-one generator of Q would then belong to that two-dimensional subspace, a contradiction. Therefore dim Q≥4.

The exact linear projection maps, product identities, and alternating slice identities are formalized in [the matching Lean directory](../../../lean/sl3_F_2/alternating_three_projection_span_floors_F2/README.md). Their finite coordinate checks use the Lean kernel, with no new native premise. Zero and repeated supplied product generators are allowed.

These are dependencies of the grouped-product step in [the pending full FLAG obstruction](../flag_near5_tight_four_obstruction18/README.md). They do not themselves close that full-completion branch or change the certified interval 18–19.
