# Nine- and ten-column relation maps for the FLAG-four cross

This proof precedes a clean executable and frozen data. It proposes a pure binary coordinate obstruction with explicit finite positive geometry and coefficient-row obligations. Exploratory calculations are not an accepted finite gate. Application to the original sl3 tensor, actual Lean assembly and production admission are separate.

Write F=F2, V=F^4, and let L be the following five-dimensional subspace of V tensor F^4, with rows in the middle coordinate and columns in the third coordinate:

```
       [ b c 0 0 ]
M =    [ a 0 d e ]
       [ 0 d c 0 ]
       [ 0 0 c b ] .
```

Parameters a,b,c,d,e are independent. Binary middle vectors are represented by integers1 through15 in the row basis of this display. Put q=2, the second middle basis vector. For original middle columns B_i and arbitrary third columns C_i, including zero and repeated columns, set

```
B(d) = sum_i d_i B_i,
D = ker B,
Psi(d) = sum_i d_i (B_i tensor C_i).
```

The proposed statements are:

1. For nine nonzero B_i spanning V, Psi cannot be an isomorphism from D onto L. Repeated middle directions are allowed.
2. For ten nonzero B_i spanning V, Psi cannot map D onto L.

The second follows from the first by a general coefficient-kernel reduction. Neither statement assumes parity of the coefficient kernel, a source-point activity, a full-covector equality, or an ordinary tensor-rank value for L.

## Positive matrix geometry

The 32 displayed matrices have ranks zero:1, one:3, two:10, three:10, four:8. Their complete rank-one part, together with zero, is the two-space

```
S = { q tensor (a,0,0,e) : a,e in F } .
```

The seven column-image lines of rank-two matrices, written as their three nonzero binary vectors, are exactly

```
(1,8,9), (3,8,11), (1,12,13), (2,4,6),
(5,11,14), (1,10,11), (3,9,10).
```

Call this seven-element line set R. Let A consist of R together with all seven binary projective lines through q. Since exactly one line of R contains q, A has thirteen elements. It equals the thirteen-line set in the earlier SEM coordinate geometry, but the matrix spaces are different. Here the added lines through q account for possible rank-one images. The earlier rank-one-free matrix argument is not imported.

If three distinct middle directions lie on a binary line ell, selecting their three original slots gives a coefficient relation delta in D. Its image has rank at most two and column image contained in ell. If ell is not in A, it does not contain q, so a nonzero rank-one image is impossible. A nonzero rank-two image would have column image exactly ell, contradicting the catalogue R. Consequently Psi(delta)=0 whenever ell is outside A.

## Multiplicities under a nine-column isomorphism

Assume for contradiction that the nine-column map is an isomorphism onto L. Its coefficient domain has dimension five because B has rank four.

If a direction u occurs twice, the pair word lies in D and has image of rank at most one in the line u. For u different from q, the exact rank-one catalogue forces its image to zero, contrary to injectivity. Hence every direction except q occurs at most once.

If q occurs m times, the supported even words form an (m-1)-space of D. Its image lies in S. Injectivity therefore gives m at most three. This leaves all nine columns distinct, one double q, or one triple q.

For all-distinct columns, every contained line belongs to A by the preceding zero-image argument. There are seventeen possible nine-point supports.

For one double q there are eight distinct directions, including q. Again every contained line belongs to A. There are155 possible eight-point supports.

For one triple q, its supported even-word space E has dimension two. Injectivity and E's image in S imply Psi(E)=S and Psi inverse(S)=E. If a contained line ell lies outside R, its three-slot relation has image zero or rank one in S: rank two is excluded by the exact catalogue. If ell avoids q, even rank one is impossible. If ell contains q, its relation still has two slots outside the repeated-q group and therefore does not belong to E. In either case injectivity is contradicted. Thus every contained line belongs to R. There are64 possible seven-point supports containing q.

This multiplicity argument retains arbitrary repeated third columns. In particular it does not assume that three nonzero restricted columns spanning a two-space are distinct.

## Exact finite support cover

All binary lines are the unordered triples {u,v,u+v} with distinct nonzero u,v. The following cover is an explicit finite obligation over point sets, with a positive forbidden-line witness for each rejected set:

| Original middle multiplicity | Point sets tested | Admitted supports | Forbidden-line witnesses |
| --- | ---: | ---: | ---: |
| Nine distinct | choose(15,9)=5005 |17 |4988 |
| Double q and seven other directions | choose(14,7)=3432 |155 |3277 |
| Triple q and six other directions | choose(14,6)=3003 |64 |2939 |
| Total |11440 |236 |11204 |

The first two rows use A and the last uses R. In the last row the preceding isomorphism argument justifies rejecting a line outside R even when it contains q. A finite checker must retain that distinction; it may not treat every such triple as a zero image.

For an admitted support, expand q to its indicated multiplicity and sort all nine original B columns. Every resulting B has rank four. Choose any basis d_1,...,d_5 of D. The proof below is independent of this choice and of the original slot order.

## Positive coefficient-row certificates

Pack a matrix by rows into sixteen binary coordinates. A convenient cell functional on L reads its parameters from cells4,0,1,6,7, respectively, with zero-based row-major cell indices. Let f_1,...,f_11 be a basis of L's annihilator in matrix space. The exact membership condition Psi(D) subset L consists of55 homogeneous linear equations in the36 unrestricted scalar C entries:

```
E_(j,t)[i,k] = d_j[i] * <f_t, B_i tensor e_k>,
E * C = 0.
```

For each of the236 admitted original B multisets, there is a nonzero parameter functional lambda among

```
b, c, d, c+d
```

such that lambda(Psi(d_j)) is a linear combination of these55 equations, for each j=1,...,5. The finite certificate consists of the five explicit55-bit XOR masks giving these combinations, with every one of the36 scalar coefficients checked. Thus it is a positive row-inclusion certificate, not enumeration of the third columns or testing a collection of C assignments.

One deterministic certificate choice, preferring b,c,d,c+d in that order, has the following census:

| Multiplicity | lambda=b | lambda=c | lambda=d | lambda=c+d | Total |
| --- | ---: | ---: | ---: | ---: | ---: |
| Distinct |0 |15 |1 |1 |17 |
| Double q |17 |126 |6 |6 |155 |
| Triple q |64 |0 |0 |0 |64 |
| Total |81 |141 |7 |7 |236 |

The clean data must contain the complete236-case support list, all1180 positive masks, all55 input rows and all5 target rows per case. Checking each row over all36 coordinates gives42480 scalar equalities. The choice of annihilator and D bases is a coordinate choice only: an independent implementation should reconstruct them and explicitly check the changed-basis image or reconstruct its own positive masks.

For any allowed C assignment, the input equations vanish. The five target rows then vanish. By linearity the entire image Psi(D) is annihilated by the same nonzero lambda. The image therefore lies in a proper hyperplane of L, contradicting surjectivity. Together with the support and multiplicity arguments, this proves the nine-column assertion once the listed finite positive obligations have passed their gates.

## Arbitrary-kernel reduction from ten columns

This step is general linear algebra and uses no special pair or triple form. Suppose ten nonzero B_i span V and Psi maps their six-dimensional D onto five-dimensional L. The kernel is the line F delta for a nonzero original coefficient word delta. Choose any original slot k with delta_k=1 and retain the other nine original B_i and C_i.

Define

```
P(d) = delete_k(d + d_k delta).
```

Because B delta=0, B_k is a linear combination of retained middle columns. They still span V. The new coefficient relation space D' has dimension five. Correction by delta and coordinate deletion maps D onto D'; its kernel is exactly F delta. Surjectivity is also immediate by embedding any relation in D' with zero kth coordinate.

The exact identities, before imposing the kernel conditions, are

```
B'(P(d)) = B(d) + d_k B(delta),
Psi'(P(d)) = Psi(d) + d_k Psi(delta).
```

Here B' and Psi' use the same retained original columns. No third column is equated with another. On D the first right side is zero, and the second equals Psi(d). Hence the induced map D' onto L is an isomorphism, contrary to the nine-column assertion, which already permits repeated nonzero middle columns.

This operation deletes a coordinate in the restricted relation model. It neither cancels a summand in the original full tensor nor asserts equality of full covectors. A clean finite calibration can check the two displayed identities as formal coefficient identities, together with the universal map kernel and zero-coordinate embedding, without selecting or enumerating C assignments.

## Physical application remains separate

The intended application is the retained original I5/H10/G3 noncommuting SEM-seven/FLAG-four case with full A_H rank six and restricted B_H rank four. Tightness at the FLAG point should identify the same three full C_G columns with U_f=N_f intersect Ann(x). The H-only cross then has the displayed actual first image L5, with all ten original restricted B_H columns nonzero. The original third-x relation identifies row(A_H) with ker B_H; restriction to a complement of x in Ann(U_f) loses no D-image because its x-output is B_H d=0.

Those statements must be proved and calibrated from the actual tensor, with all physical charts, first kernels, original full source readouts, input/inverse/full-dual transports and retained full covector lifts. They are not supplied by this coordinate proof. A GL4 equivalence of a displayed matrix space is not automatically a symmetry of sl3. The actual SEM-four/five application and the other J2 cases remain separate.

No intrinsic tensor rank, whole noncommuting J2/H10, global rank or algebraic-closure result, actual Lean theorem or production admission is asserted here. The ordinary binary interval remains18–19 until a full global proof is established.
