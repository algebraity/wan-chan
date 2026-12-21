# Ten nonzero columns cannot give the required six-dimensional relation map onto L5

This full proposed proof precedes code. The directory was checked absent before creation. It is a pure binary relation-map statement for the exact displayed matrix space below. It has no physical acceptance or intrinsic/global rank conclusion. The purpose is to remove the even-kernel restriction from the earlier ten-column consequence once the exact nine-column obstruction has completed its own gates.

## Exact interface and proof inputs

Let L be the five-dimensional binary four-by-four matrix space

```
[ b  c+e  0  0 ]
[ a   0   d  e ]
[ 0   d   c  0 ]
[ 0   a   c  b ]
```

with arbitrary a,b,c,d,e. Matrix column vectors use the middle-coordinate order (1,2,4,8). Its complete positive description is: no nonzero rank-one matrix; rank-two middle column-image lines are exactly all seven lines through2, all seven lines in H=span(1,2,8), with three overlaps, and the two extras {1,12,13},{5,11,14}. Thus there are thirteen such lines.

The full corrected geometric proof is README `5868d1a7e0a21a98258bbc64114d7360eaf2257707b5a7696df2a471d1c86f11` in the even-kernel duplicate-form package. In particular its ten-point combinatorial lemma, which does NOT use any coefficient-kernel parity hypothesis, proves that every ten distinct nonzero middle directions contain a projective line outside those thirteen.

The exact pure nine-column obstruction is README `a84296a0ce8b3eb3bfaef2f86ceb43bf700e5ee950878febe4ae9854f033493f`: nine distinct nonzero b columns spanning four-space cannot give an injective relation map onto L. Its proof classifies all seventeen admissible geometric supports and supplies explicit homogeneous coefficient-row identities valid for arbitrary C. Its clean primary/separate/root gates must be authenticated before a later packet counts this implication as accepted. No exploratory result or C-assignment search is used here.

Keep ten original nonzero middle columns b_i spanning binary four-space, and arbitrary restricted third columns c_i in binary four-space. Define

`B:F2^10 -> F2^4`, `D=ker B`, `dim D=6`,

`Psi(d)=sum_i d_i b_i tensor c_i`.

Assume Psi(D)=L. Its coefficient kernel has dimension exactly one by rank-nullity. No parity of that kernel is assumed. We prove this interface impossible.

## Repeated middle directions reduce to nine distinct columns

For any repeated middle direction b with multiplicity m, its supported even relation space has dimension m-1 and lies in D. Every such word maps to b tensor a third vector, of rank at most one. Since its image is in rank-one-free L, it must be zero. These relation spaces from different repeated directions form a direct sum in ker(Psi).

As ker(Psi) has dimension one, either all ten b are distinct, or exactly one middle direction occurs twice and every other direction occurs once. Higher multiplicity or two duplicate groups would contradict the kernel dimension immediately.

In the duplicate case, let its two original slots be i,j. The pair word is the full kernel. Its zero matrix image is b_i tensor(c_i+c_j), so nonzero b_i forces c_i=c_j on this restriction.

Delete j only in the restricted relation model. The map from old D to the new nine-column relation space adds the old i,j coefficient bits. It is onto; its kernel is exactly the two-slot word. The remaining middle columns are distinct and still span four-space, because the removed column equals one retained column. Since the same restricted c columns are equal, Psi factors through this map with precisely that kernel. The resulting nine-column map is injective onto L, contradicting the exact nine-column obstruction.

No original full tensor summands or invisible lifts have been merged in this reasoning. It is an isomorphism only of a necessary restricted coefficient-map quotient.

## Ten distinct middle directions also reduce to nine

Now suppose all ten b_i are distinct. The positive ten-point geometric lemma supplies three slots i,j,k whose middle directions form a forbidden line. Thus

`b_k=b_i+b_j`, with b_i,b_j independent,

and their nonzero coefficient word delta belongs to D. Its image is

`Psi(delta)=b_i tensor(c_i+c_k)+b_j tensor(c_j+c_k)`.

It has rank at most two. If nonzero, rank-one-freeness makes it rank exactly two, and its column image is exactly span(b_i,b_j), the forbidden line. This contradicts the complete positive rank-two description of L. Therefore Psi(delta)=0. Since the full coefficient kernel is one-dimensional, delta is its unique nonzero word. This argument does not need delta to be even; it is in fact an odd three-slot word.

Independence of b_i,b_j in the displayed zero image forces

`c_i=c_j=c_k`

on the same restriction. Eliminate coefficient k using delta: for any d in old D replace it by d+d_k*delta, whose k entry is zero. This operation does not change its middle sum or its Psi image. Its resulting nine entries are exactly a relation among the nine retained original columns. Every such relation lifts by a zero k entry, and the kernel of this coefficient elimination is exactly the line delta.

The retained b columns are still distinct and span four-space: the removed b_k was already the sum of two retained columns. Thus their relation space has dimension five. The old Psi factors through it because delta has zero image, and it becomes injective since delta was the entire old kernel. Its image remains all of L. Again this contradicts the pure nine-column obstruction.

This is a restricted coefficient elimination, not a deletion of a global tensor factor. The full c_i,c_j,c_k may differ by any invisible full covectors outside the chosen restriction. Those lifts are not equated, discarded or transferred to other original slots.

Both exhaustive middle-multiplicity cases are impossible. Hence no such six-dimensional relation map onto L exists, regardless of the parity of its one-dimensional kernel.

## Conditional original noncommuting SEM-five application

In the precise original I5/H10/G3 form with full A_H rank six and B_H|W_x rank four, the original third-x zero relation gives

`row(A_H)=ker(B_H|W_x)`.

For the remaining noncommuting SEM-source-five orientation, the same full original C_G image is U=N_s intersect Ann(x). Only the same H10 terms supply V times W_x times Ann(U). All ten middle restrictions b_h are nonzero because selected old B has precisely I5 as its zero-on-W_x slots. The exact actual first image is the physical L5 above. The full coefficient map from row(A_H) therefore has image L5 and a one-dimensional kernel.

Each C_H(x)=1. Thus individual C_H columns are not asserted to descend modulo x. Restrict them to an actual four-dimensional complement T_R of x in Ann(U). The dropped x output column of Psi is zero on D because D=ker B. Consequently this restriction loses no coefficient-map image and gives exactly the pure interface proved impossible above. All original middle-N lifts and invisible full C_G-space lifts remain arbitrary.

Accordingly a future complete physical packet could exclude the remaining noncommuting SEM-source-five orientation without any hypothesis on q=n, Py weight, B(x), or coefficient-kernel parity. The original orientation extraction, actual L5/F3 geometry, full old I/source readouts and compiled FLAG-live-fourteen/analytic SEM completion interfaces still require their own explicit clean calibration, separate reconstruction and parent replay. This document does not supply those gates.

## Required clean proof boundaries

The pure calibration needs the exact positive scalar matrices/rank-two lines, the complete ten-point forbidden-line cover, both restricted pair/triple quotient maps, and the completed pure nine-column coefficient identities. The physical calibration must directly reconstruct both three-element noncommuting orbits at canonical x, all six L5 charts, actual first kernels, complete28 source normalizations and all168 physical pairs, full simultaneous inputs/inverses/original covectors, and the exact original H zero relation. It must not identify full B_H(s) with a W_x restriction, infer a generic intrinsic matrix-space rank, or use arbitrary GL4 changes as actual tensor symmetries.

The parent supplied the geometric line classification and nine-column coefficient identities; this agent supplied the general odd-triple coefficient elimination, extending the already reviewed deletion argument from its narrower B5 one-active-G setting. Contribution overlap is explicit. Pure9 clean gates and all physical gates are still separate, and no physical negative, whole noncommuting J2, H10, global rank, extension-field, actual Lean or production admission is claimed here. The certified ordinary binary interval remains18–19.
