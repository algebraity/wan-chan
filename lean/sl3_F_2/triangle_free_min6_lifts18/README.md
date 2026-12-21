# Normalized minimum-six triangle-free lifts

`Parameters.valid_parameters_exist_of_cap_unsat` proves the complete mathematical normalization for a full-support binary eighteen-column family with minimum six and no six-triple. It uses the affine-cap refutation as an explicit UNSAT premise and constructs a `Frame`, a permutation of its five nonzero support forms, and `Valid` parameters.

The frame contains an invertible input change, the exact six-slot support and twelve-slot residual permutation, and one of the two canonical residual codes. The five forms are nonzero, distinct and numerically sorted; every residual weight-four input has two to four active forms; every pair of weight-six full inputs has a sum of different weight; and an odd row exists. Zeros and repeats are handled in the preceding reduction rather than silently discarded.

All repository mathematical theorems and the exact five-bit truth-table gate specification compile with only `propext`, `Classical.choice`, and `Quot.sound`. The retained affine-cap native certificate is a separate explicitly reported premise. This directory does not assert the 336-code equivalence cover, the actual low-direction theorem, or rank nineteen.
