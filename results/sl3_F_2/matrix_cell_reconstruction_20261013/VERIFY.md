# Exact fixed-family matrix-cell reconstruction

The canonical [reconstruction tool](../../../code/sl3_F_2/reconstruct_matrix_cells.py)
solves the full affine512-coordinate tensor system and enumerates its free
matrix-cell parameters when their count is at most20. It tests every slot
matrix for rank at most one, reconstructs the opposite factors, converts the
trace output using the actual trace Gram matrix, and verifies every candidate
against all512 trace and all512 raw bracket coefficients.

Seven known19-term fixed-family/mode systems have12 free parameters. Each
enumeration examines4096 assignments and finds two distinct rank-one
solutions, each with19 nonzero terms. In total28,672 assignments were
examined and14 solutions fully checked. No18-term witness was found.

The other11 known19 systems and the nine new families702,709,711–717 exceed
the20-parameter limit and are explicitly recorded as skipped. The new
families have500 or640 free coefficients. Every individual slot projection
is unrestricted in its allowed matrix space, so the preceding local
projection filter supplies no obstruction for these families.

[summary.json](summary.json) records the inputs, exact first families,
SHA-256 hashes, UTC start and stop times, ranks, counts and examples. The
experiments invoke no CDCL solver: variable and clause counts are zero and
no proof trace is stored. Individual case JSON files record each outcome.
The mathematical reduction is explained in the
[orientation proof](../../../proofs/sl3_F_2/orientation_linear_span/README.md).

Reproduce:

    PYTHONDONTWRITEBYTECODE=1 python3 code/sl3_F_2/reconstruct_matrix_cells.py --known19 results/sl3_F_2/upper_trace_family_20261013/family_inputs702_717.json --out-dir results/sl3_F_2/matrix_cell_reconstruction_20261013

The separate [verification tool](../../../code/sl3_F_2/verify_matrix_cell_reconstruction.py)
builds the tensor using packed3×3 matrices, derives the permitted bases by
exhaustive eight-bit subspace tests, solves the coefficient equations by row
elimination instead of tracked column elimination, and independently
enumerates all free-variable assignments. It checks the same solution
counts and minimum term counts and verifies all reconstructed trace/raw
coefficients. It also checks every reported large-space skip.

    PYTHONDONTWRITEBYTECODE=1 python3 code/sl3_F_2/verify_matrix_cell_reconstruction.py results/sl3_F_2/matrix_cell_reconstruction_20261013/summary.json

Its exact report is [verification.json](verification.json). These experiments
concern specified first-factor families and parameter spaces. They do not
give an unrestricted lower bound or improve the numerical upper bound.
