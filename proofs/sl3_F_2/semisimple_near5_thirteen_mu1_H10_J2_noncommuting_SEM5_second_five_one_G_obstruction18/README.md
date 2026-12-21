# The same-x second-five cannot have one active original G slot

This full proposed proof precedes code. Its directory was checked absent before creation. It concerns only B(x)=5 with one original G slot active at x in the remaining noncommuting SEM-source-five form. No clean finite or accepted negative theorem is claimed. Together with the separately written two-active-G paper argument it would remove B(x)=5 at this exact interface; B(x)>=6 and the remaining noncommuting branch remain open.

The complete same-original necessary form is README `61b39134b435446a068532f4ac2ff3c8dd4267df6e085b5a1861985fa7862459` in the adjacent same-x-second-form package. The literal positive L5 chart and thirteen rank-two image lines are the interface of corrected README `5868d1a7e0a21a98258bbc64114d7360eaf2257707b5a7696df2a471d1c86f11`. Their complete clean physical calibration remains pending. We do not assume that the cross coefficient kernel is even.

## Original factors, coefficient spaces and the actual three-space

Keep original I5/H10/G3, source A / selected B / other C at SEM x, and the noncommuting SEM s with A(s)=5. Put f=x+s FLAG. The full original H first span is Ann(E) of rank six, E=<x,s>, selected B_H|W_x has rank four, and their ten-column zero relation gives

`D=row(A_H)=ker(B_H|W_x)`, `dim D=6`.

The full original C_G span is U=N_s intersect Ann(x), of dimension three, meeting N_x in the actual isotropic plane Q. Only the same H factors supply V times W_x times R, R=Ann(U). On an actual complement to x in R write b_h=B_h|W_x, c_h=C_h|T_R and

`Psi(d)=sum_h d_h b_h tensor c_h`.

The actual cross first image L has dimension five, actual first kernel F of dimension three containing E, and no nonzero rank-one matrix. Thus Psi is onto L and its kernel is one-dimensional. Every b_h is nonzero because the original selected B family is exactly thirteen-live with outside I5.

Assume B(x)=5 with g=weight B_G(x)=1 and h=weight B_H(x)=4. Let T be the four active H slots and Z the six inactive H slots. The exact essential source-x readout in the preceding necessary form gives

`span(A_T)=K=n-perp inside N_x`, `dim K=3`,

where n=M_x(s,-) is the full nonzero actual covector and the active full C_G column is n. The four same original A_T columns have their unique all-ones relation. No independently selected K is introduced.

Use the positive literal canonical chart x=64,f=2,s=66, with middle basis [1,4,64,128] and third basis [128,12,2,1]. Then

```
L(a,b,c,d,e)=
[ b  c+e  0  0 ]
[ a   0   d  e ]
[ 0   d   c  0 ]
[ 0   a   c  b ].
```

Here the middle x coordinate is the third bit and

`H=span(1,2,8)`

is its zero hyperplane. The positive actual values are

`Q=span[16,32]`, `n=16`, `F=span[64,2,8]`,

`K=N_x intersect Ann(s)=span[8,16,32]`.

Consequently

`Ann(K) intersect F=E=span[64,2]`.

This last physical intersection is essential and requires complete actual calibration for all six targets; it is not inferred merely from dimensions.

Set D0 to the original coefficient words in D zero on T. Since the A_T rank is three, D0 has dimension three. Its actual first inputs are Ann(K), of dimension five. The displayed intersection with F gives image dimension 5-2=3. Its b support is in H, so this image is exactly

`L0={L(a,b,0,0,e)}`.

Thus Psi is injective on D0, all six b_z span H, and D0 is exactly their three-dimensional relation space. In particular the unique nonzero global coefficient kernel cannot be supported on Z.

## Two algebraic facts retained from the literal chart

First, among six distinct nonzero points of H whose relation image is in L0, the same restricted columns satisfy

`c_z=lambda*J(b_z)+c0`,

where `J(b1,b2,0,b8)=(b8,b2,0,b1)` and c0 is common. The exact three-triangle proof, including the common unused third-coordinate value and the distinction between relation-map gauge and full-factor modification, is written in full in README `6dd4196fa462db5ccce05f28efd53fe2e20c4cb1d821b625ce2ca8a0be207d5d` of the adjacent two-active-G paper argument. In alternating coordinates normalize the missing H point to 7 and gauge c1=0. The triples 123,145,246 give

`c3=t*e2`, `c2=t*(e1+e2)`,

`c5=u*e3`, `c4=u*(e1+e3)`,

`c6=t*(e1+e2)+v*e3=u*(e1+e3)+v*e2`.

Thus t=u=v=lambda; the unused coordinate is common by those same relations. This is generic matrix-space congruence algebra, not an arbitrary tensor symmetry. If the image is all L0, lambda is one.

Second, no relation isomorphism onto L exists on nine distinct middle directions consisting of six H points and three outside points. Here is the full small-case argument. A three-slot relation must have a nonzero image of rank two, so each contained line is one of the thirteen positive middle lines: all seven through 2, all seven in H, and the two extras {1,12,13},{5,11,14}, with the three overlaps counted once.

If the missing H point is m, the three outside-pair colors are distinct. Each must be m, 2, or an exceptional pair. There is at most one pair of each kind; the two exceptional pairs are disjoint. If m=2 this is impossible already. Otherwise all three kinds occur once and give exactly the four cases

```
m=3, O={12,13,14} or {12,13,15};
m=9, O={5,7,14} or {5,12,14}.
```

The six H columns have lambda one and, after one common restricted gauge, c_z=Jb_z. Keep the outside columns as their original unknowns. Write A,B,C,D,E for the five scalar parameter matrices of the displayed L. The needed complete line images are

```
{1,12,13}: C;
{2,12,14}: C+E, A+D, or A+C+D+E;
{2,13,15}: A+D+E;
{5,11,14}: C+D;
{2,5,7}: D+E.
```

For m3, the first line forces c13=e2+e4 and c12=e2+e3+e4. If O contains14, the second line forces its image C+E, so the two outside relation classes have the same quotient C modulo L0. The total image has dimension at most four. If O instead contains15, its unique line image forces c15=e4, but its second row would then be e2+e4 rather than the required e1+e3+e4, a contradiction.

For m9, the fourth line and c11=e1+e2+e4 force c5=e1+e4 and c14=e1+e2+e3+e4. If O contains7, its star-line image forces c7=e1+e2+e4; its second row is e1+e4 rather than the required e3+e4. If O instead contains12, its star-line image is forced to A+C+D+E. Its quotient class equals C+D, the class of the fourth line, and again the total image dimension is at most four. These are all four cases. The detailed row equalities are also preserved in the cited full two-active-G proof; no unrelated nine-C family enumeration is used.

## A duplicate would reduce to the impossible nine-direction case

As L is rank-one-free, the supported even relations from repeated nonzero b directions fit in the one-dimensional kernel. Hence at most one duplicate pair is possible. If it existed in Z, its word would lie in D0, contradicting the injectivity just proved. A repeated direction cannot have one slot in T and one in Z because its x values would differ. Thus a duplicate can only be two slots in T.

The pair's kernel word forces their restricted c columns equal. Delete one of those two columns only in the restricted relation model: elimination of its coefficient via the kernel word identifies D modulo ker(Psi) with the five-dimensional relation space on the remaining nine distinct directions. The induced map is an isomorphism onto L. The six Z directions are still six distinct H points and the three remaining T directions are outside H. This contradicts the nine-direction fact above.

This deletion neither merges nor changes any full original tensor factors. It is an isomorphism of a quotient of the necessary restricted relation map only. All full lifts outside that map remain untouched.

## If all ten directions are distinct, only two supports could avoid two forbidden triples

Assume no duplicate. The six Z points are distinct in H and the four T points are distinct outside H. Let m be the missing nonzero H point and O the four outside points. A forbidden contained line gives a three-slot word in D. Its image has rank at most two. If nonzero it must have rank two and an allowed middle image, impossible. Thus every forbidden line's triple word must be the unique nonzero kernel word. There can be at most one forbidden line.

There are six outside pairs. A pair avoids a forbidden contained line only when its color is the missing m, its selected color is 2, or it is one of the two exceptional pairs. If m=2, at most two missing-color pairs and two exceptions can avoid bad lines, so at least two are forbidden. Thus m differs from 2.

If both exceptional pairs occur, O={12,13,5,14}. Its six pair colors are all distinct. At most one pair has color m, at most one color2, and two are exceptional, leaving at least two forbidden lines. Otherwise there is at most one exceptional pair. To avoid at least two bad pairs, all three upper bounds must be attained: two pairs of color m, two pairs of color2 and one exceptional pair, with no category overlap.

Two complete matchings of distinct colors m and2 make O a coset of the four-point plane span(m,2). Its remaining two opposite pairs both have color m+2, and precisely one must be exceptional. The exceptional colors are1 and11. Therefore m is respectively3 or9. Requiring the appropriate exceptional pair fixes exactly

```
S=H minus3 together with O={12,13,14,15},
  whose unique forbidden line is {1,14,15};
S=H minus9 together with O={5,7,12,14},
  whose unique forbidden line is {7,11,12}.
```

This is an exhaustive matching argument, not a ten-column C-model search.

## The forced three-slot kernel reduces to the same impossible nine-direction case

In either last support the forbidden triple is precisely the coefficient kernel. Write its distinct middle columns as u,v,u+v. Its zero matrix image reads

`u tensor(c_u+c_(u+v)) + v tensor(c_v+c_(u+v))=0`.

Since u,v are independent, all three restricted c columns are equal. Delete either one of its two outside-H slots, using the kernel triple to eliminate that coefficient. The other nine directions remain distinct and span four-space. As before, the quotient of D by its unique kernel becomes their five-dimensional relation space, and the induced same-column map is an isomorphism onto L.

The six Z points in H are unchanged and three outside points remain. For the first support their outside set is {12,13,14} or {12,13,15}; for the second it is {5,7,14} or {5,12,14}. Every option is exactly one of the four impossible nine-direction cases. This final contradiction also preserves all original full tensor factors and makes no global term deletion.

This exhausts the one-active-G B(x)=5 case, irrespective of the parity of the cross coefficient kernel.

## Required gates and retained frontier

The proof is conditional on the exact same-original B5 form and positive actual L5/L0/F/K geometry, including Ann(K) intersect F=E. It needs all six physical noncommuting contexts, the complete thirteen-line calibration, exact alternating and four-row identities, original circuit/readout interfaces, and full simultaneous input/inverse/original-covector transports. Those clean finite and independent/root gates do not exist for this package. No exploratory negative code or result is a premise.

The parent supplied the earlier projective line geometry and coefficient-kernel approach; this agent supplied the B5 essential-readout reduction, alternating H-subspace rigidity and matching/deletion reduction. Contribution overlap is explicit. The parent's broader seventeen-support row-certificate proposal is logically separate and is not used as a negative input.

Together with the two-active-G paper argument this would force B(x)>=6 under the original noncommuting SEM-source-five remaining orientation. It does not exclude B(x)>=6, all noncommuting J2, H10 or any global/extension-field rank. Actual Lean assembly and production admission remain unclaimed; global ordinary binary rank remains18–19.
