# Nine distinct columns cannot give the required injective relation map

This full proposed proof precedes clean verification code. It is a binary linear-algebra obstruction at a precisely stated restricted relation-map interface. It is not an intrinsic tensor-rank bound for the displayed matrix space and does not assert a global decomposition reduction. The seventeen small coefficient-row identities below require clean positive reconstruction and independent review before acceptance. Exploratory scratch output is not an accepted premise.

Let L be exactly the five-parameter four-by-four space displayed in the [even-kernel duplicate argument](../semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_even_kernel_duplicate_form18/README.md), README SHA256 `5868d1a7e0a21a98258bbc64114d7360eaf2257707b5a7696df2a471d1c86f11`. The rank-one-free and thirteen rank-two column-line descriptions there are the same positive matrix-calibration obligations here. All coordinates and tensor-factor roles are unchanged.

We claim that nine distinct nonzero middle columns b_1,...,b_9 spanning binary four-space, with arbitrary third columns c_1,...,c_9, cannot satisfy both

`Psi(ker B)=L` and `Psi:ker B -> L is injective`,

where `Psi(d)=sum_i d_i b_i tensor c_i`. The domain has dimension five. The proof consists of a geometric classification and seventeen homogeneous coefficient identities; it does not enumerate the 2^36 possible third-column words.

## Exactly seventeen geometric supports

Let H=span(1,2,8), with seven nonzero points, and let A be all lines through2, all lines inside H, and the two extra lines {1,12,13},{5,11,14}. Every line in the nine-point set S must be in A. Indeed its three-slot relation has a nonzero image by injectivity; that image has rank at most two, hence exactly two by rank-one-freeness, and its middle image is that same line.

Write h=|S intersect H| and o=9-h. Necessarily 1<=h<=7. A fixed inside color partitions the eight outside points into four pairs of that sum, and any o-point subset with o>=4 has at least o-4 full pairs of that color.

For h=2,3,4, at least h-1 selected inside colors differ from2, so at least `(h-1)(5-h)-2` forbidden lines occur after subtracting the two exceptional pairs. These lower counts are1,2,1, respectively. Thus these h values are impossible.

For h=one, all eight outside points are present. Its one selected inside color must be2: another color has four outside pairs and at most one of them is exceptional. Hence S consists of2 and all eight outside points, one possibility.

For h=seven, its two outside points must form an allowed outside pair. There are four pairs of color2 and the two exceptional pairs, giving six possibilities.

For h=six, three outside points have three different pair colors. Only one inside color is missing. At most one outside pair has color2 and at most one is exceptional. Therefore all three categories must occur: a color2 pair, an exceptional pair and a pair of the missing color. The color2 and exceptional edges share a vertex. Their four possible outside triples, with the missing H point, are

`{12,13,14}/3`, `{12,13,15}/3`, `{5,7,14}/9`, `{5,12,14}/9`.

These give exactly four possibilities.

For h=five, four outside points have six pairs and two H colors are missing. If their XOR is nonzero, all six pair colors are distinct: equality between two pair colors would require disjoint pairs and zero XOR. At most the two missing colors, color2 and two exceptional edges can cover those six pairs, giving at most five; this is impossible. Thus the four outside points are an affine plane, whose three pair colors each occur twice. It cannot contain both exceptional edges, since their four endpoints have XOR10. A pair color that is selected and differs from2 would need both its edges exceptional, which is impossible. The three pair colors must therefore be2 and the two missing colors p,q, with p+q=2. The missing pair is exactly {1,3},{8,10} or {9,11}; each associated two-plane has two outside affine cosets. These give exactly six possibilities.

Thus the classification has1+6+4+6=seventeen supports, listed below. Slot labels may be simultaneously permuted to the increasing order of S because the same permutation acts on every original column and coefficient word.

## Explicit homogeneous coefficient identities

For a sorted S define B from its nine entries, and choose any basis d_1,...,d_5 of D=ker B. Choose any basis f_1,...,f_11 of the matrix annihilator L-perp under entrywise binary dot product. Regard the36 scalar entries of C=(c_1,...,c_9) as variables in slot-major order, four third coordinates per slot.

Define a55-by36 coefficient matrix E(S) by rows

`E_(u,v),(i,j) = d_u,i * <f_v, b_i tensor e_j>`.

Then `E(S) C=0` expresses exactly that every Psi(d_u) belongs to L. For a coefficient word delta in D define the16-by36 matrix Z(S,delta) by

`Z_(r,j),(i,k) = delta_i * (b_i)_r * [j=k]`.

Thus `Z(S,delta) C` is exactly the flattened original relation image Psi(delta). The table gives a nonzero nine-bit delta, with slot zero the least significant bit, and the following exact coefficient-row identities:

`B delta=0`, `rank E(S)=rank [E(S);Z(S,delta)]`.

The displayed ranks, together with the complete explicit definitions, specify small finite positive linear identities. A clean calibration must supply, for every one of the16 Z rows in every case, an explicit binary combination of the55 E rows, and check those equalities coefficient by coefficient. Such witnesses certify the identities for arbitrary C, rather than searching possible C assignments. Basis choice in D or L-perp changes only the row generators, not the assertion.

| Sorted nine-point support S | delta | Both ranks |
| --- | ---: | ---: |
| 1,2,3,4,6,8,9,10,11 | 487 | 30 |
| 1,2,3,4,6,8,10,13,15 | 7 | 32 |
| 1,2,3,4,6,9,11,12,14 | 7 | 32 |
| 1,2,3,5,7,8,9,10,11 | 487 | 30 |
| 1,2,3,5,7,8,10,11,14 | 7 | 32 |
| 1,2,3,5,7,8,10,12,14 | 7 | 32 |
| 1,2,3,5,7,9,11,13,15 | 7 | 32 |
| 1,2,3,5,8,9,10,11,14 | 247 | 30 |
| 1,2,3,5,8,10,11,12,14 | 255 | 31 |
| 1,2,3,8,9,10,11,12,13 | 127 | 30 |
| 1,2,3,8,9,10,11,12,14 | 127 | 29 |
| 1,2,3,8,9,10,11,13,15 | 127 | 30 |
| 1,2,8,9,10,11,12,13,14 | 447 | 31 |
| 1,2,8,9,10,11,12,13,15 | 13 | 32 |
| 2,4,5,6,7,8,9,10,11 | 11 | 32 |
| 2,4,5,6,7,12,13,14,15 | 510 | 31 |
| 2,8,9,10,11,12,13,14,15 | 11 | 32 |

Under the required containment Psi(D) subset L, these identities force Psi(delta)=0, with delta nonzero in D. This contradicts injectivity in each of the seventeen exhaustive cases and proves the claimed relation-map obstruction.

## Consequence for the even-kernel ten-column interface

At the same exact L5 interface with ten original nonzero middle columns and an even one-dimensional coefficient kernel, the preceding full paper argument forces exactly one repeated direction, occurring twice. Its two-slot kernel word has image b tensor(c_i+c_j)=zero. Because b is nonzero, the two restricted third columns are equal.

Only on this restricted relation map, delete one repeated middle/third pair. Add the two corresponding coefficient bits when mapping the old D6 to the new D5. This map is onto and has kernel exactly the original two-slot word. The old Psi factors through it because both middle and third columns of the pair are equal. Since that word was precisely ker(Psi), the resulting nine-distinct-column relation map is injective onto L. The obstruction just proved contradicts this.

Consequently the stated even-kernel L5 interface is impossible after its own positive matrix and coefficient-identity gates complete. The argument does not merge terms in the full original tensor or constrain third lifts invisible to this restriction. Applying it to q=n and unit Py still requires the preceding original-factor necessary forms, exact physical L5/F3/rank-one calibration, even-kernel derivation and every actual input/inverse/full-covector transport. Those are explicit separate obligations. No whole noncommuting SEM-five orientation, J2, H10, global ordinary tensor rank, extension-field rank, actual Lean assembly or production conclusion is asserted. The binary interval stays18–19.
