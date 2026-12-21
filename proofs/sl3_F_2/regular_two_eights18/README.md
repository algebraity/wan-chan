# Two weight-eight points in a thirteen-live family force opposite profiles nine, nine, ten

For an actual ordinary decomposition of sl3(F2) with at most eighteen
terms, assume the proposed universal plane65 live13 and point8 bounds.
If a family A is live exactly thirteen times on a plane65 radical R
and has weight eight at two points, then **both opposite families are
live exactly fourteen times** and each has point profile **9,9,10** on
R. Zero and repeated factors are permitted. This is a conditional
structural theorem, not a global rank19 bound; it requires matching
Lean composition before admission.

## Restriction blocks and rank-one colors

The A profile is8,8,10, and its nonzero restriction multiplicities
are3,5,5. Let H be the three-slot block, E and F the five-slot blocks,
and O the remaining five A-zero slots. The eight-slot sets H union E
and H union F each put the opposite restricted families on a line by
the regular-two-slack theorem. For either opposite family these two
lines must be different: one line throughout A-live would give a
kernel-point weight at most five instead of at least eight. Thus H has
zero B and C restrictions. On E the nonzero B,C colors are u_E,v_E;
on F they are u_F,v_F, with u_E!=u_F and v_E!=v_F. These statements
only name colors and do not change the actual tensor.

Each opposite family is nonzero on at least three slots of E and at
least three of F. For example, at the point annihilated by u_F the B
active set lies in E union O; its weight8 floor and |O|=5 force at
least three B-nonzero restrictions in E. The other claims are identical.
In each five-slot block at least one slot has both B,C restrictions
nonzero, by3+3>5.

Let z_B be the point where u_E and u_F both evaluate to one. Its
B-active slots include nonzero A restrictions from both E and F,
so the active A restriction matrix has rank two. They also include
both v_E and v_F, so the active C restriction matrix has rank two.
The radical-defect inequality at this actual rank6 B slice gives

`weight_B(z_B) >= 6+2+2 = 10`.

The corresponding statement holds in C mode at z_C.

## An opposite live count of thirteen is impossible

Suppose B-live=13. Its other point weights are at least8 and their
sum with weight_B(z_B) is26. Hence B has profile8,8,10.
At the B point annihilating u_F, its eight-active restriction in C
has rank one. Since it includes v_E on E, every active O slot has C
restriction zero or v_E. At the other weight8 point, every active
O slot similarly has C restriction zero or v_F.

The third B color u_E+u_F evaluates to one at both of these points.
An O slot with that color must consequently have C restriction zero.
That B color occurs exactly13-10=3 times, all in O. Thus C has at
most two live restrictions in O, at most ten in E union F, and none
in H. Its live count is at most12, contradicting the universal13.
Therefore B-live>=14. The same argument gives C-live>=14.

## Exact fourteen-live counts

Both B and C have at least nine nonzero restrictions in E union F,
because O contains at most five slots. The sum matrix from E alone
annihilates R on both sides: it is the contraction with active set
H union E minus H's contribution, and H's B,C restrictions are zero.
Restricting this matrix to R x R says that the number of E slots with
both B,C restrictions nonzero is even. The same holds in F.

If B were nonzero on all ten slots of E union F, then C's at least
nine nonzero restrictions would include an entire five-slot block;
their joint nonzero count there would be five, contradicting this
parity. Hence B is nonzero exactly nine times in E union F. The same
holds for C. Their single zeros there must lie in opposite blocks:
if both zeros were in one block, the other would again have five joint
nonzero slots. Since both families are live at least fourteen, they
are nonzero on every O slot and have live count exactly fourteen.

## Exact point profiles

Each nonzero C color occurs at most six times globally: its kernel
point has weight at least eight and C-live=14. In E or F the relevant
C color already occurs four or five times, so that same color occurs
in O at most two or one times respectively.

Consider either B point which sees just one of u_E,u_F. If its weight
were eight, it would need at least three or four active O slots,
because the corresponding block contributes five or four B slots.
The weight-eight orientation theorem forces all these O restrictions
in C onto the block's C line. But that line has capacity at most two
or one in O, a contradiction. Thus these two B point weights are at
least nine. The third is at least ten as already proved. Their sum
is twice14=28, forcing the exact profile9,9,10. The same holds for C.

## Proposed positive guarded clauses

For each plane, mode A, unordered pair of its points x,y, and opposite
mode B, one may add

`live_A(R)>=14 OR weight_A(x)>=9 OR weight_A(y)>=9 OR live_B(R)>=14`.

There are144 such clauses. The stronger point consequence replaces
the last literal by `weight_B(z)>=9` for each of the three points z,
giving432 clauses. Intended positive cardinality guards preserve all
actual decompositions: otherwise A-live=13 and both A weights are
exactly8, so the proved implication applies. One-direction threshold
circuits suffice; no negative threshold use is needed.

The construction in `../plane65_colored_live13_query/relaxation_certificate.json`
shows these profiles are attainable as local actual-pencil relaxations,
so this theorem must be combined with other physical directions or full
tensor equations to exclude rank18. The global certified interval
remains18–19.
