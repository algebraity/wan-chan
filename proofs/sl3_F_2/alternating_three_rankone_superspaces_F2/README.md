# Complete small rank-one-spanned superspaces of the binary alternating space

The three-dimensional space `Alt3` of alternating 3-by-3 binary matrices
has exactly **seven** rank-one-spanned superspaces of dimension five
and **218** of dimension six. This is a complete finite matrix-space
classification, not an existence or nonexistence theorem for a tensor
decomposition. It is intended for the projected nine-slot FLAG branch.
Independent review and Lean composition are pending.

## Complete enumeration

Pack matrix entries at `3i+j`. The alternating basis is `[10,68,160]`.
The linear map `sigma` sends a matrix to the six coefficients of the
formal quadratic polynomial `z^T M z`: its three diagonal entries and
three opposite-entry sums. Its kernel is exactly `Alt3`, checked on all
512 binary matrices. The displayed upper-triangular lift is a right
inverse, checked on all 64 quadratic coefficient vectors.

Thus every superspace of dimension five or six is the full inverse image
of a two- or three-dimensional subspace of the six-dimensional quotient.
The verifier enumerates every unordered independent two- or three-vector
set from its 63 nonzero points and deduplicates its exact span. Every
such subspace has a basis in that list, so no subspace is omitted. This
gives 651 and 1,395 quotient spaces. No orbit or symmetry classification
is used.

All 49 nonzero rank-one matrices are reconstructed as `a b^T`, for the
seven nonzero choices of each factor; completeness is checked against
all 511 nonzero matrices. For each quotient space, the verifier lists
every rank-one matrix in its inverse image and compares their complete
span to that image. Every positive space has an explicit independent
rank-one basis. Negative spaces record their strictly smaller generated
dimension. All 2,046 records are saved in `data.json`.

| Space dimension | Rank-one points | Rank-one-spanned spaces |
|---|---:|---:|
| 5 | 6 | 7 |
| 6 | 6 | 56 |
| 6 | 7 | 8 |
| 6 | 8 | 84 |
| 6 | 9 | 42 |
| 6 | 12 | 28 |

## Small exact structures

Each dimension-five space has six rank-one points. Their left factors
are the six nonzero vectors other than one vector `m`; their right
factors are `a+m`. Both sets omit the same `m`. All six matrix columns
sum to zero and have rank five, so this is their sole nonzero relation.
Their factor directions are distinct in either mode. The verifier
checks this structure for all seven positive spaces.

The eight dimension-six spaces with seven rank-one points consist of
one symmetric matrix space and seven extensions of the above spaces.
The symmetric space's seven rank-one matrices are `a a^T`. Each of the
other seven has the six points `a(a+m)^T`, `a!=0,m`, and the extra point
`m m^T`. These literal structures are checked, without assuming them
for coverage.

## Necessary nine-column consequence

Suppose a proposed nine-slot projected pair map has rank six and its
kernel contains a full-support three-dimensional code from the third
projected factor family. Every pair column must lie in the span of the
other eight: otherwise its coordinate is identically zero on the
kernel, contradicting full support. In particular, a dimension-six
space with just six rank-one points cannot occur. Those six points are
independent; all six must appear to span the space, and every one must
be repeated to avoid a coloop. That requires at least twelve slots.
This rejects the 56 such spaces for that stated nine-column setup.

The remaining 162 dimension-six spaces and seven dimension-five spaces
are not excluded here. Their existence does not supply the three-mode
projected tensor identity, full factor lifts, or a bracket algorithm.
All enumeration and completeness assertions are over `F2`; no scalar
extension classification is asserted. The global interval remains
18–19, and no production constraint is admitted.

## Replay

Run `PYTHONDONTWRITEBYTECODE=1 python
proofs/sl3_F_2/alternating_three_rankone_superspaces_F2/verify.py`.
It reconstructs the full quotient and rank-one classifications, makes
no solver call, and compares mathematical data against the frozen file.
Successful replay: 0.715064 seconds.

Data SHA-256:
`06f195ce5d1647b766435cc6f1f870c67d5cfb2e3e4cddd7875c9dd9409e2dbc`.
Verifier SHA-256:
`003f473200cb8491d31675932bc64a93f75da31770924200557b1b04cab4a260`.
