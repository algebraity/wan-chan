# Exact dual kernels and full factor preimages at FLAG profile (5,10,5)

Every full ordinary binary decomposition of length at most eighteen
with FLAG profile `(5,10,5)` has the active-factor normal form below.
For any fixed first opposite active matrix A, it parametrizes **every**
second opposite matrix C satisfying the actual full rank-four slice,
including all factor lifts outside the radical. It is a necessary
parametrization and supplies no contradiction. The middle weights ten,
eleven and twelve remain open; the certified ordinary interval stays
18–19. [Independent analytic review](ANALYTIC_INDEPENDENT_REVIEW.md)
passed with a separate replay; Lean composition is pending.

No independent change of coordinates in the two opposite factor modes
is imposed. The only term-order choice reindexes the whole ten-slot
active block in all three factor families simultaneously. Any future
specialized query must preserve that freedom and cannot combine this
basis order with an unrelated fixed raw whole-term sort without a new
coverage argument.

## Necessary seven-dimensional active spans

Use the complete [near-five profile](../flag_near5_live_profile18/README.md)
and reviewed [high-rank necessity](../flag_near5_nine_obstruction18/README.md).
Normalize the actual FLAG input to `x=E12=1`; let A,C be its two
weight-five modes and B its unique thirteen-live mode, of point weight
ten. On B's active set K of ten slots, both opposite full matrices
have span exactly `Ann(x)`, dimension seven. Their restrictions to
`W=ker M_x` have rank three. Every A,C column on K annihilates x.

Choose the fixed covector basis

`beta=[4,8,16,128,2,32,64]`

of `Ann(x)`. Its first four vectors span `Ann(W)`; the final three
are dual to `U=span[2,32,64]` in `W=<x> directsum U`. Thus each active
matrix is a seven-by-ten matrix and its final three rows are precisely
its restrictions to U. The actual slice in this basis is

`M = [[J,0],[0,0]]`,

where J is the invertible alternating four-by-four matrix with nonzero
entries at `(0,3),(3,0),(1,2),(2,1)`. In packed row notation

`M=[8,4,2,1,0,0,0]`.

The contraction equation is `A C^T=M`. Both A and C have rank seven,
so each has a three-dimensional kernel in the ten-dimensional slot
space. Restricting the A rows to U gives

`A_U C^T=0`.

Therefore the three independent rows of A_U lie in `ker C`; dimensions
give equality. Similarly the three rows of C_U span `ker A`:

`ker C = rowspace(A_U)`, `ker A = rowspace(C_U)`.

In particular the two three-dimensional restricted row spaces are
orthogonal under the slot dot product. No termwise relation or
identification between their physical U coordinate bases is inferred.
The equalities concern the complete seven-coordinate active factors,
not their three-coordinate projections alone.

## Full affine C-preimage with A left completely free

Choose seven independent A columns and reorder K's whole terms to
place them first. This is possible because A has rank seven. Write

`A=[L D]`, `L in GL7(F2)`, `D in Mat_(7 by3)(F2)`.

L stays an arbitrary invertible matrix in the fixed actual coordinates;
it is not set to the identity by a mode transformation. The selected
B factors and the paired C factors undergo the same term permutation.

Write `C=[F E]`, where E consists of C's final three columns. Then the
entire actual slice equation is equivalent to

`L F^T + D E^T = M`,

and hence

`F^T = L^{-1}(M - D E^T)`.

Over F2 the minus sign is plus. For **every** seven-by-three E this
formula gives exactly one C solution. Conversely, every C solution
has a final block E and its first block must equal this formula.
This is the full affine preimage, of dimension twenty-one, for each
fixed A. No coordinate of C outside W is held fixed or discarded.

The explicit canonical kernel basis of A is the ten-by-three matrix

`N = [-L^{-1}D ; I3]`.

Its last three coordinates form the identity, and `A N=0`. Solving
the first seven slot coordinates using L proves that every kernel
vector is exactly one N-column combination, without relying on an
implicit Gaussian-completeness assertion.

The final three columns of M are zero, so the same affine formula
gives the full restriction identity

`C_U^T = N E_U^T`, equivalently `C_U=E_U N^T`.

Since N is injective, C_U has rank three exactly when its final
three-by-three block E_U is invertible. Thus the full actual branch
is parametrized by

`E_AnnW in Mat_(4 by3)(F2)`, `E_U in GL3(F2)`.

There are twelve free outside-W coordinates in E_AnnW and all 168
binary GL3 choices in E_U. No particular third-coordinate orientation
is normalized away.

For completeness, this condition is equivalent to full rank seven
for C under the displayed slice equation. Since M is symmetric,
its rank-four image lies in C's column span, so that span contains `Ann(W)`.
Rank three on U adds three independent quotient directions. Conversely
a seven-dimensional C span in `Ann(x)` is the whole `Ann(x)` and has
rank three on U. This proves the rank equivalence used in restricting
the otherwise completely free twenty-one-dimensional affine preimage.

The formula may include parameter choices with additional vanishing
columns or other defects in the full tensor. It is a necessary
slice parametrization; no such choice is presented as an ordinary
eighteen-term algorithm. Additional tensor equations, point/live
floors and the unrepresented I,R blocks still need to be imposed.

## Exact partial controls and scope

`data.json` contains thirty-two deterministic examples with arbitrary
invertible L, varying D, arbitrary twelve-coordinate E_AnnW and varying
invertible E_U. These controls satisfy only the indicated full active
slice. All their ten A and C factors are nonzero and their restricted
active live counts are at least six, so they illustrate the substantial
slice freedom. The later reviewed
[strict commuting/own-live-sixteen theorem](../flag_near5_commuting_strict_live16_18/README.md)
requires at least eight live U restrictions on K in any full weight-ten
completion, since only three R slots remain. That further constraint is
separate from these frozen slice controls. They are not complete decompositions, do not
verify the other 448 tensor coefficients, and do not establish a
positive full completion.

The verifier checks both inverse identities for L, the complete
ten-coordinate kernels by all 1,024 slot masks, the exact C_U/kernel
relation, full active ranks seven, all forty-nine full slice entries
and all sixty-four original-coordinate contraction entries. It also
checks that the E_U list contains all 168 binary GL3 matrices. The
mathematical affine formula above supplies the universal preimage
coverage; the finite controls are coordinate checks, not a classification
of all L,D,E choices.

Run `PYTHONDONTWRITEBYTECODE=1 python
proofs/sl3_F_2/flag_near5_ten_dual_kernel18/verify.py`.
The script invokes no solver and writes only its verification report.
It preserves all dependencies and prepares no production constraint.

Data SHA-256:
`bbf3e7c41f8759e5c3f21b91edf3f48ecfa9d5052364c072366f828c262a79ab`.
Verifier SHA-256:
`0b8175810161772d32ba024189bc6e65db7b3ab7347e2fe443339e61186e5cd1`.
Successful replay: 0.043172 seconds.

The matrix algebra has the analogous formula over a characteristic-two
field, with that field's full invertible-matrix choices. The reduction
to this fixed near-five branch and the count of 168 choices here remain
binary; no extension-field rank statement is inferred. A future query
or theorem must compose the full remaining tensor conditions before
any exclusion is claimed. The genuine rank-thirteen restricted witness
and global ordinary interval 18–19 remain unchanged.
