# Binary affine/minor certificate engine

This directory currently contains the generic algebraic engine for the proposed full FLAG-no-five composition. It does not yet contain that actual-tensor conclusion.

`BooleanPolynomials` represents monomials by finite sets of variable indices. It proves evaluation respects multiplication by union because F2 variables satisfy square=self. A recursive toggle normalization cancels repeated monomials in characteristic two. Exact equality of the resulting coefficient sets therefore proves a polynomial identity for every assignment, without enumerating free assignments or using native evaluation. `rank_one_minor` proves every substituted ordinary slot matrix has zero two-by-two minors; `certificate` and `contradiction_certificate` interpret exact XOR combinations.

`AffineRecovery` proves necessary source-row recovery. A checked XOR of original equations expresses a pivot coordinate through an explicit tail. If this holds for all coordinates, every actual solution is its displayed affine image evaluated at its own free coordinates. Neither surjectivity nor Gaussian/RREF completeness is assumed. `AffineTerms` proves the corresponding statement for arbitrary linear entry readouts and connects their forms to the polynomial representation.

`MatrixMinors` packages thirteen full seven-by-seven ordinary rank-one slot matrices, retaining zero factors and arbitrary multiplicities. `CertificateRounds` turns a checked minor XOR into a new necessary affine equation, and carries rank-one slot conditions through substitutions whose entry identities have been proved at the actual coordinates.

`CoefficientLeaf` is a specialized single-minor leaf: it keeps all 196 original coefficient equations, explicit source-XOR certificates for four entries, their actual free-coordinate map, and an exact constant-one normalized minor. Its soundness theorem assumes the original equations and the necessary zero minor. Actual decompositions must still be mapped into that coefficient system by a separate semantic bridge.

All six generic sources freshly compiled with exactly `propext`, `Classical.choice`, and `Quot.sound`. The replay also checks all64 real representative14 product leaves, as documented in the matching static-replacement directory. No new native premise or Gaussian completeness assumption is introduced. Verification and source pins are in `verification.json`.

Remaining actual no-five obligations include the complete11520-to64 first-code cover, actual whole-term representative transports, actual near/line-domain and original-coefficient equation instantiation, all required capacity/linear-separator leaves, and the other product-certificate families. The certified ordinary tensor interval remains18–19.
