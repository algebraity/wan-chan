# FLAG point-weight profile (5,4,5) is impossible in a full eighteen-term decomposition

An ordinary binary decomposition of the actual trace tensor with at most
eighteen terms cannot have factor-family point weights `(5,4,5)` at a
FLAG input, in any mode order. This is a conditional local obstruction,
not a universal exclusion of FLAG near five, a centralizer rank-fourteen
claim, or a global tensor-rank lower bound nineteen. The existing genuine
rank-thirteen restricted algorithm remains valid. Independent analytic
review and root replay passed; formal composition is pending. The certified interval remains
18–19.

The proof reduces any such completion to nine projected product slots.
Every projected pair space contains `Alt3`. Complete necessary coverage
then has 6,202 possible nine-element AC lists. Point-weight certificates
exclude 6,146 lists. The remaining 56 have three-dimensional pair-map
kernels and all 168 third-factor orientations are checked. All 9,408
orientations have an explicit linear separator excluding a required
alternating slice. No solver, partial search, or large tensor-rank
enumeration is used.

## 1. Complete three-block necessities

Normalize the FLAG input to `x=E12=1`, and label the weight-five families
A,C and weight-four family B. Actual conjugation is transitive on the
nonzero rank-one square-zero matrices, so this normalization preserves
the tensor, all weights and live counts. In the canonical coordinates

`W=ker M_x=span[1,2,32,64]`, `U=span[2,32,64]`, `W=<x> directsum U`.

The reviewed [near-five profile](../flag_near5_live_profile18/README.md)
forces length eighteen, B's W-live count thirteen, and both other live
counts at least fourteen. Let `I` be B's five zero-on-W slots, `J` its
thirteen live slots, and `K` its four x-active slots. Since x belongs
to W, K lies in J. A and C have the same x-active support I. The B
columns on I form the rank-four all-ones-kernel frame in `Ann(W)`.

B's weight-four contraction is tight. Both opposite factor families
annihilate W on K. Each has at most four zero-on-W factors because
its W-live count is at least fourteen, so its zero-on-W set is exactly
K and its live count exactly fourteen. The four full A columns on K
form a basis of `Ann(W)`, as do the four C columns, by rank-four
matrix tightness. Let `R=J minus K`, of size nine. The blocks are:

| Slots | A restriction to W | B restriction to W | C restriction to W | x-active modes |
|---|---|---|---|---|
| I, size 5 | one common nonzero covector | zero | one common nonzero covector | A,C |
| K, size 4 | zero | nonzero | zero | B |
| R, size 9 | nonzero | nonzero | nonzero | none |

The two common restrictions on I evaluate to one at x. Their existence
follows by contracting at x and using the B-frame's unique all-ones
relation. Every factor on R annihilates x, so its W restriction is a
nonzero covector on the common three-dimensional quotient U.

All three restrictions of the full tensor in any two modes to W are
represented solely by R. K contributes zero since its A and C
restrictions vanish. I contributes zero when B is restricted to W;
when A and C are restricted, their common covectors factor out and
the sum of the B-frame columns is zero. This proves the necessary
projection for **every full factor lift**, without fixing extensions
outside W, added frames, or particular thirteen-term algorithms.

## 2. The actual two-W tensor and projected pair ranks

The actual tensor on W cubed is zero. In U's basis `[2,32,64]`, its
pairwise bracket covectors are

`lambda12=4`, `lambda13=16`, `lambda23=8`.

They are independent and annihilate W. Thus the tensor on any two W
modes and the remaining full V mode has the three-dimensional
alternating matrix slice space

`S=Alt3=span[10,68,160]`

in the two U input coordinates. `verify.py` rebuilds every one of the
128 two-W tensor coefficients and the zero W-cube from 3-by-3 products.

Write the R projections as nine triples `(a_i,b_i,c_i)` in the
three-dimensional binary covector space. Each is nonzero. Each family
spans that full space, since it supports an input mode of an actual
two-W restriction whose corresponding flattening rank is three.
Every pair-product space therefore contains S and is spanned by rank-one
matrices. Also

`sum_i a_i tensor b_i tensor c_i=0`.

For any pair-column map, the three independent opposite coordinate rows
belong to its kernel, so its rank is at most `9-3=6`. Its rank is at
least five by the [exact binary rank-five proof for Alt3](../alternating_three_rank5_F2/README.md).
The dimension-five/six [superspace classification](../alternating_three_rankone_superspaces_F2/README.md)
is independently rebuilt by this verifier; every rank-one-spanned
dimension-five space has exactly six nonzero rank-one points.

## 3. Every projected pair map has rank six and nine distinct columns

Here are the elementary projection ranks of the ordinary Alt3 tensor:
projecting one of its matrix factors to dimension three, two or one
gives ranks five, four or two, respectively. Dimension three is the
reviewed rank-five result. Dimension one is a rank-two alternating
matrix. For dimension two, identify Alt3 with the determinant tensor
by an invertible change of slice coordinates. Every two-input plane
has three rank-two matrix slices. If a decomposition had at most three
terms, each nonzero binary first factor would contribute to exactly
two slices; the rank bounds force all three active counts exactly two.
Every term's two factors then belong to the intersection of the images
of two tight slices. All three pairwise image intersections are the
same line, so all term products lie in its one-dimensional square,
contrary to rank two. Four off-diagonal units give the matching upper
bound. The verifier checks all seven planes, a four-term upper control,
and determinant invariance under all 168 binary GL3 maps.

Now let a projected pair map have rank r and k distinct product columns.
Group the opposite covectors according to each identical product;
write their sums as s_j. The zero projected tensor implies the three
coordinate rows of these k group sums lie in the pair-map kernel.
Consequently `H=span{s_j}` has dimension `h<=k-r`.

After projecting the opposite factor modulo H, each group's covectors
sum to zero. Within a binary rank-one product group the two fixed
factors are individually equal, so the other projected pair products
from a group of size n_j span at most n_j-1 dimensions. Their whole
span therefore has dimension at most `9-k`. It is rank-one spanned
and contains Alt3 projected to opposite dimension `3-h`.

If r=5, the six-point classification gives k<=6. For k=5 the projected
rank-five tensor would lie in at most four rank-one dimensions. For
k=6, h<=1 gives projected rank at least four, exceeding 9-k=3. Both
are impossible. If r=6 and k=6,7,8, the corresponding projected rank
bounds are at least 5,4,2, exceeding 3,2,1. Thus r=6,k=9. This applies
cyclically to **all three pair maps**.

This step uses binary projections and binary factor uniqueness. It is
not asserted as a scalar-extension classifier.

## 4. Complete AC list and paired-floor coverage

Choose AC, the pair of weight-five modes. Its nine products are distinct
and span a six-dimensional rank-one-spanned space containing S. The
complete superspace list has 42 such spaces with nine rank-one points
and 28 with twelve; spaces with fewer than nine cannot contain this
list. Enumerating all nine-point subsets gives

`42+28*C(12,9)=6202`.

Reordering R's whole terms into the dependency's fixed rank-one-point
order is legitimate and preserves every pairing. No separate mode
sorting or full-algorithm lexicographic assumption is imposed.

For a nonzero quotient input v, write k for a projected A or C weight.
K contributes zero to that family's W evaluations, R contributes k,
and I contributes either zero or five. If the common covector on I
has U coordinates l, then the full weights at y and y+x are

`k+5(l dot v)`, `k+5(1+l dot v)`.

All eight possible l are covered. The literal rank pairs at v=1,...,7
are `(4,4),(4,4),(6,6),(4,6),(4,6),(4,6),(6,4)`.
For 6,146 AC lists, a selected mode has one explicit violating point
for every l. The 49,168 stored scalar certificates are checked directly.
No choices of the common covectors, their full lifts, or the first
extensions outside W can repair these weight defects.

## 5. Complete third-factor solution cover and static negatives

For each of the remaining 56 AC lists, its nine-column matrix map has
rank six. Six explicit source-row XOR certificates have identity
pivot columns. The three canonical kernel vectors have unit free
coordinates and satisfy all nine original entry rows. These checks
prove the complete homogeneous solution formula without trusting
Gaussian elimination or a nullspace-size assertion.

The projected B coordinate rows lie in this kernel and are independent
because B's projections span U. They consequently form an ordered
kernel basis. Every such basis is obtained from the canonical basis
by exactly one of the 168 invertible three-by-three binary maps. The
data covers every map, preserving B's actual physical U coordinates;
no B-coordinate normalization is imposed.

For each of the resulting 9,408 triples lists, the certificate provides
a nine-bit covector which annihilates every AB or BC pair matrix but
evaluates to one on a specified basis element of S. That pair space
cannot contain the required actual slice space. These are ten direct
scalar checks per leaf; neither row-rank completeness nor a negative
search conclusion is trusted. All projected W-cube entries are also
checked explicitly.

Thirty-two lists satisfy the complete AB slice-space requirement and
fail BC instead. They are retained as useful partial controls. They
are not full tensor lifts. No orientation survives all required pair
restrictions, completing the projected obstruction and hence the
original full-decomposition contradiction.

## Consequences and limits

The earlier profile permits exactly two weight-five modes, whose third
mode had weight four or six through thirteen. This result removes the
four alternative. Equivalently, in a full at-most-eighteen-term
completion, a 13-live family at a FLAG radical has point weight between
six and thirteen. A FLAG point weight four therefore forces all three
radical-live counts at least fourteen: the opposite counts follow from
strict tightness, and an own count thirteen would give the excluded
profile.

No condition is imposed on a bare rank-thirteen restriction algorithm.
This proof excludes only the middle weight four. Separate reviewed
[six-weight](../flag_near5_six_obstruction18/README.md) and
[line-block](../flag_near5_line_block18/README.md) obstructions exclude
middle weights six and seven. The later reviewed
[eight-weight](../flag_near5_eight_obstruction18/README.md) and
[nine-weight](../flag_near5_nine_obstruction18/README.md) obstructions
leave middle weights ten through thirteen. The reviewed
[four-pencil count](../flag_minimal_live13_high_count18/README.md)
also excludes thirteen, so the remaining middle weights are ten,
eleven and twelve. No global minimum-six factor code
or rank-nineteen claim is made. All finite covers here are over F2.
[Independent analytic review](ANALYTIC_INDEPENDENT_REVIEW.md)
passed with its separate replay; root also replayed the frozen primary
verifier. Lean formalization and production admission remain separate
pending steps.

## Frozen replay

Run `PYTHONDONTWRITEBYTECODE=1 python
proofs/sl3_F_2/flag_near5_tight_four_obstruction18/verify.py`.
The verifier rebuilds all 2,046 superspaces, all 6,202 subset sources,
all common-line failures, all 56 unit-free kernel covers, all 9,408
ordered third-factor bases and their static dual witnesses. It makes
no solver call and writes only its verification report.

Data SHA-256:
`d60e3ef00388f58cc18dcbc6cffe3858121e768928cc564107f2faf15f15f2ed`.
Verifier SHA-256:
`ca6b6abe7df373d876b86eb0a18b7f544d35810cc2651f26c3d9eb54f0079b8e`.
Successful replay: 1.707657 seconds. Frozen dependencies are pinned in
the data; no old CDCL query was rerun.
