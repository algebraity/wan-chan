# Exact reconstruction with near-compatible matrix cells

The [new reconstruction tool](../../../code/sl3_F_2/reconstruct_near_pair_cells.py)
uses the necessary [near-pair condition](../../../proofs/sl3_F_2/near_pair_cover/README.md)
before solving the full 512-coordinate tensor equations. For each fixed
first factor it enumerates all permitted nonzero opposite pairs. A zero
matrix is also allowed when the slot is inactive in every tight slice.
The affine hull of these finite local matrix sets supplies the coefficient
system. Every enumerated solution must lie in the actual local sets, after
which all 512 trace and all 512 raw bracket coefficients are checked.

All 18 known 19-term family/mode systems were completely enumerated. Their
free affine dimensions are between 1 and 18, compared with 12–118 in the
unrestricted local-cell construction. In total, 262,334 parameter assignments
produced 36 fully checked solutions: exactly two for each fixed system,
each having 19 nonzero terms. No 18-term witness was found.

The nine fixed 18-term families 702, 709, 711–717 also fail this construction:
two have an empty tight-active local pair domain, and seven have inconsistent
global affine hulls. These outcomes concern the specified first families;
they provide no unrestricted lower bound. The current independently
certified interval is 18–19, established separately by the
[parent lower18 audit](../multiset_floor_chain/rank18_parent_audit.json).

[summary.json](summary.json) and the individual case files record every
source hash, fixed first-factor array, UTC start and stop time, local domain
size and dimension, global rank and free dimension, enumeration count and
example. Inconsistent affine systems include directly checked separating
functionals. No CDCL solver is used: variable and clause counts are zero,
and no proof trace is generated or stored.

The [independent verifier](../../../code/sl3_F_2/verify_near_pair_cell_reconstruction.py)
imports no primary near-pair or reconstruction code. It reconstructs the
tensor from packed actual 3×3 matrices, obtains kernels by exhausting all
8-bit vectors, derives allowed pairs directly, uses minimum local origins
and low-pivot reduced bases, and solves the full coefficient system by row
elimination. It independently enumerates every free assignment, checks all
solution counts and raw/trace coefficients, and verifies all nine negative
outcomes, including their exact source-to-family correspondence. Its report
is [verification.json](verification.json).

Reproduce from the repository root:

```
PYTHONDONTWRITEBYTECODE=1 python3 code/sl3_F_2/reconstruct_near_pair_cells.py --known19 results/sl3_F_2/upper_trace_family_20261013/family_inputs702_717.json --out-dir results/sl3_F_2/near_pair_cell_reconstruction_20261013
PYTHONDONTWRITEBYTECODE=1 python3 code/sl3_F_2/verify_near_pair_cell_reconstruction.py results/sl3_F_2/near_pair_cell_reconstruction_20261013/summary.json
```

The reduction is an exact fixed-family finite search when fully enumerated.
Any true opposite-factor assignment must lie in the necessary local pair
sets, hence in their affine hulls; the global affine equations enumerate
every possible completion. Conversely, an enumerated assignment retained
by every finite local set is an actual rank-one factor assignment, checked
coefficientwise. Large affine systems are explicitly skipped when they
exceed the selected free-parameter limit; no negative conclusion is drawn
from a skip. The optional finite formalization of the local filter remains
pending, and no new solver constraint is admitted by these experiments.
