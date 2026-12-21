# One-row projection floor two

Project one factor of the binary alternating three-form to a nonzero one-dimensional row. The remaining two-factor matrix is alternating of rank two. A decomposition with r ordinary terms expresses that matrix as a sum of at most r rank-one matrices, so r is at least two. Zero and repeated original terms are permitted.

The [formal proof](../../../lean/sl3_F_2/alternating_three_projection_rank2_F2/Main.lean) checks the contraction coefficients and verified binary row rank for all seven nonzero three-bit rows. It also checks the canonical two-term upper algorithm on all nine tensor coefficients. Its exact trust set is the three standard axioms, with no native decision premise; [verification.json](../../../lean/sl3_F_2/alternating_three_projection_rank2_F2/verification.json) freezes the source inventory.

This is a local binary projected-rank result. The full actual FLAG reduction and global ordinary rank bound nineteen remain separate pending goals.
