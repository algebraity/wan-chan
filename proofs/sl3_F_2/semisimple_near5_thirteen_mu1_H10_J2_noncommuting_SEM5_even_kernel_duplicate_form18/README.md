# An even cross-kernel forces exactly one repeated middle direction

This full proposed mathematical argument precedes code. It is a conditional necessary-form result for the noncommuting SEM-five cross. It excludes the all-distinct ten-column subcase under an even-kernel hypothesis; it does not exclude the remaining noncommuting branch. The preceding [mu-form argument](../semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM5_mu_form18/README.md) explains why that hypothesis applies when q=n and Py has weight one, conditional on its stated positive physical calibration. No missing calibration or completed predecessor gate is supplied by this document.

## The exact coordinate interface

Let b_1,...,b_10 be nonzero vectors in binary four-space, with span of dimension four, and retain arbitrary original third columns c_1,...,c_10 in binary four-space. Put D=ker(b_1,...,b_10), so dim D=6, and define the same-column map

`Psi(d)=sum_i d_i b_i tensor c_i`.

Assume its image is the five-dimensional matrix space L given by

```
[ b  c+e  0  0 ]
[ a   0   d  e ]
[ 0   d   c  0 ]
[ 0   a   c  b ]
```

with arbitrary binary parameters a,b,c,d,e. Assume the unique nonzero word in ker(Psi) is even. The labels in this displayed matrix are scalar parameters, separate from the original columns b_i,c_i. Columns of the displayed matrix use the middle-coordinate order (1,2,4,8). These are coordinates on the same restricted original relation map. No assertion is made that changing an individual original column preserves the global tensor.

The required positive matrix calibration is that the column spaces of its rank-two matrices are precisely the thirteen binary projective lines in the following set A:

* all seven lines through the point 2;
* all seven lines contained in H=span(1,2,8), three of which already contain 2;
* the two additional lines {1,12,13} and {5,11,14}.

Thus |A|=7+7-3+2=13. This small positive classification must be checked from the displayed matrices before a clean result is accepted. It is not a classification of arbitrary ten-column tensor decompositions.

The displayed L has no nonzero rank-one matrix, directly as follows. If parameter b is one, columns one and four are independent because their first entries differ and column four is nonzero. With b zero, if a is one, columns one and two are independent. With a=b zero, if d is one, columns two and three are independent. With a=b=d zero, the remaining nonzero columns are (c+e)e_1, c(e_3+e_4), and e e_2. Every nonzero choice of c,e has at least two independent columns. Thus every nonzero matrix in L has rank at least two.

## A ten-point binary geometry lemma

Every set S of ten distinct nonzero vectors in binary four-space contains a projective line outside A.

Write O=S outside H and h=|S intersect H|, o=|O|=10-h. Since H has seven nonzero points and its other coset has eight points, 2<=h<=7. Any pair of distinct points u,v in that other coset has sum in H. A projective line involving outside points is exactly {u,v,u+v}. Such a line is allowed precisely when its inside color u+v is 2, or its outside pair is {12,13} or {5,14}. Lines wholly inside H are allowed.

For a fixed nonzero color t in H, the eight outside points split into four disjoint pairs of sum t. A subset of o outside points therefore contains at least o-4 of those complete pairs, when o>=4: if r complete pairs are present, its size is at most 2r+(4-r)=4+r.

First let 2<=h<=5, so o>=5. At least h-1 selected inside colors differ from 2. Each supplies at least o-4 complete outside pairs and different colors give different pairs. At most two of those pairs are the two exceptional allowed pairs. Hence the number of forbidden lines contained in S is at least

`(h-1)(o-4)-2=(h-1)(6-h)-2`.

For h=2,3,4,5 this is respectively 2,4,4,2, always positive.

If h=7, then o=3 and all three outside pairs have selected inside colors. At most one pair has color 2, because pairs of that color form a matching. At most one pair is exceptional, because the two exceptional pairs are disjoint and would require four outside points. Thus at least one of the three lines is forbidden.

Finally let h=6 and o=4. If the missing nonzero H point is 2, at most two outside pairs have that missing color, and at most two pairs are exceptional. Among the six outside pairs, at least 6-2-2=two therefore have a selected color other than 2 and are not exceptional, giving forbidden lines. Otherwise 2 is selected. Among the six outside pairs, at most two have the one missing inside color, at most two have color 2, and at most two are exceptional. For all six to avoid a forbidden line, every upper bound must be attained, in particular both exceptional pairs must occur. This forces O={12,13,5,14}. That set has only one pair of color 2, namely {12,14}; the required two such pairs do not exist. Hence this last case also has a forbidden line. This proves the lemma without enumerating ten-point subsets.

## The original relation map forces a duplicate

Suppose first that all ten b_i are distinct. The geometry lemma gives three indices i,j,k whose middle directions form a forbidden line. Their original coefficient word d=e_i+e_j+e_k belongs to D and is odd. It cannot be the nonzero kernel word, which is even, so Psi(d) is nonzero. Its column space is contained in the two-space span(b_i,b_j), and its rank is therefore at most two. Rank-one-freeness of L makes its rank exactly two, with column space precisely that forbidden line. This contradicts the positive rank-two classification. Thus at least one middle direction repeats.

If a nonzero middle direction b occurs m times, its even supported words form an (m-1)-dimensional subspace of D. Every such word maps to b tensor a third vector, of rank at most one, so the entire subspace is in ker(Psi). The subspaces from different repeated directions have disjoint supports and form a direct sum. Since dim ker(Psi)=one, at most one direction repeats and its multiplicity is at most two. Combining this with existence proves exactly one duplicate pair and eight further distinct directions: nine distinct nonzero directions among the ten original columns. The unique kernel word is precisely the pair's two-slot word.

This proof retains all original slot labels and arbitrary zero or repeated third columns. It does not merge the duplicate pair into a smaller global decomposition. Lifts outside the displayed restriction, the source-five mu forms, full physical input/inverse/covector transports, clean finite gates, actual Lean assembly and production admission remain separate. No whole noncommuting J2, H10, global rank or algebraic-closure conclusion follows. The certified ordinary binary interval remains18–19.
