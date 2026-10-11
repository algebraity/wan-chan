# Independent column-space audit by Agent 2

The accompanying `agent2_columnspace_audit.py` independently re-enumerates every normalized output-column choice for each of the seven permitted first-form profiles. It checks the required unit-support bases directly by binary Gaussian elimination, and verifies that its surviving free-column choices equal those in the certificate files. This gives 144 cases for each of the six non-simplex profiles and 40 for the simplex profile, totaling 904.

For each case it forms the twelve-row, seven-column stacked matrix K directly. It then enumerates the four columns of every binary 4-by-4 matrix M and checks membership of every column of the stacked matrices (M L_1, M L_theta, M L_(theta epsilon)) in the column space of K. It uses neither the certificate's left-kernel relations nor the certificate's XOR combinations. Every compatible M has its two radical columns equal to zero, so no compatible M is invertible.

For each non-simplex profile, 36 cases admit 16 compatible matrices and 108 cases admit four; every nonzero compatible matrix has rank two. In the simplex profile, 32 cases admit only the zero matrix and eight admit four matrices, with each nonzero matrix again of rank two. The generated `agent2_columnspace_audit.json` records these counts.

This independently confirms the finite exclusion calculation. It is a separate computational audit, not the Lean kernel proof; the result is authorized for solver use only after Agent 3 approves the complete semantic formalization. Run `python3 proofs/C_6_2/local_hyperplane_rank_8_direct/agent2_columnspace_audit.py` to reproduce it.
