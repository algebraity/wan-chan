# Six middle-active H slots at the common radical point in the source-four case

This complete proof-only specification precedes clean calibration. It is a
necessary form for the precise binary mu-one H10/G3/J3 source-weight-four
case. It excludes middle point weight five at one distinguished point;
it does not exclude that H10 branch or change the global rank interval.
Actual finite, separate, root, Lean and production gates remain pending.

Keep the same original source, selected and other factor families A,B,C
at semisimple x. The five source-active slots are I; their full B columns
span N_x=Ann(W_x), with one-dimensional kernel P, and C_i(x)=P_i.
The selected-live complement is H10 union G3, with C_h(x)=1 on H and
C_g(x)=0 on G. Every A_H and A_G kills x. The full A_H span has rank six,
its annihilator is E=span{x,y}, the actual y contraction has rank four,
z=x+y has rank six, and tau(y,W_x,-) has rank three. The point y can be
SEM or FLAG. Assume A(y)=4. All terms and all point evaluations below
refer to these same original columns.

The [original tight-frame necessary form](../semisimple_near5_thirteen_mu1_H10_J3_source4_tight_form18/README.md)
is useful context. The facts needed from it are derived here before the
new common-radical argument. No exploratory negative is a premise.

## The same original outside columns vanish at the common radical point

Only G supplies tau(y,W_x,-), whose rank is three. Thus all three G source
values at y and z are one and the full C_G form a basis of its image Q.
The original I splits as one slot Iy={i0} and four slots Iz. The source
supports at x,y,z are respectively I, Iy union G, and Iz union G.
J3 implies y,z are outside W_x: otherwise x and y would give independent
kernel directions in the rank-three map from W_x.

The four-term rank-four slice at y is tight, so its full B and full C
columns are bases of N_y. In particular all B_G,C_G,C_i0 belong to N_y.
If P_i0 were zero, every tight C column would annihilate x, contradicting
x outside W_y. Hence P_i0=1. The four original B_Iz are independent and
span N_x. Evaluating the original C=x matrix at first input y gives
B_i0=n=tau(x,y,-), a nonzero member of N_x intersect N_y.

The common centralizer W_x intersect W_y has dimension one: it is the
kernel of the J3 map on W_x. Therefore N_x intersect N_y is the line
span(n). The tight B_G space complements that line inside N_y and meets
N_x trivially. Thus the seven source-z middle columns B_Iz and B_G have
full rank seven. Their product has rank six; Sylvester forces their full
C span to have rank exactly six, equal to N_z. In particular every same
original C_Iz belongs to N_z.

Let k be the unique nonzero point of W_x intersect W_y. Because z=x+y,
this is also W_x intersect W_z and W_y intersect W_z. The original I and
G columns satisfy the TWO point vanishings

`B_i(k)=C_i(k)=0 for every i in I union G`.

For B_I use B_I in N_x; for B_G use B_G in N_y. For C_i0 and C_G use
membership in N_y; for C_Iz use the newly derived membership in N_z.
These are full original memberships, not merely zero values at x,y,z.
Consequently both B(k) and C(k) activity are confined to the old H10.

## The common point has rank four and at least five middle-active terms

The points x,y,k are linearly independent. Indeed a nonzero combination
alpha x+beta y commuting with both x and y would force alpha=beta=0,
since [x,y] is nonzero. They all centralize k. Thus the radical of k has
dimension at least three, excluding actual rank six. The actual nonzero
contractions of sl3(F2) have rank four or six, so k has rank four. Every
actual rank-four point is either SEM or FLAG; a clean calibration must
reconstruct that classification, not guess the type of k from y.

Write m=B(k), which is supported entirely on old H. The original C=x
zero slice on middle W_x gives

`sum_H A_h tensor (B_h|W_x)=0`.

At k it says that the m active full A_h sum to zero. These columns have
span at most m-1 when m is positive. The actual B=k matrix is supplied
only by those m old H terms, and has rank four. Its first image therefore
has dimension at most m-1, proving m>=5. Zero m was already impossible
by the same nonzero matrix.

## Weight five is impossible in both actual point types

Suppose m=5. If k is FLAG, the completed [FLAG near-five exclusion](../flag_near5_exclusion18/README.md)
excludes weight five in every original factor family. Apply it to the
same original B family at k.

Suppose instead k is SEM. Let F be the same five old H slots with B_h(k)=1.
Every C_h in F has C_h(x)=1, and x belongs to W_k. Thus their full C span
cannot be N_k. In the five-term actual rank-four B=k product, both full
opposite spans contain N_k and have dimension at least four. If the C
span had dimension four, it would equal N_k, a contradiction. Its rank
is therefore five, and Sylvester forces full A_F rank four, exactly N_k.
The only available zero-radical orientation selects ORIGINAL A; its
source is ORIGINAL B and its other family ORIGINAL C.

The completed [semisimple point-five extraction](../semisimple_point5_opposite_point_lower9_18/README.md)
with its completion-live premise makes selected old A thirteen-live on
W_k, with outside exactly F. Its unique outside selected-A kernel word
P' gives the same original other-C point word on F as mu' P'.
Let R=old H minus F, which has five slots. All old I/G other-C values
at k have already been shown zero.

If mu'=0, the other C values on F also vanish. Thus total C(k)<=5,
contradicting the completed precise zero-mu other-point floor at least
nine in the cited extraction theorem. This is the fixed OTHER family,
not an independent lower bound on the selected own point.

If mu'=1, the new inside other-active set is contained in R, so it has
size at most five. The completed [whole-H9 mu-one frontier](../semisimple_near5_thirteen_mu1_H9_complete_obstruction18/README.md)
applied with source old B, selected old A and other old C forces that
same inside set to have size at least ten, a contradiction.

Both mu cases concern the point evaluation at k. A nonzero even outside
restriction with mu'=0 is retained and is excluded by the first argument;
nonzero full restriction alone is never used to infer mu'=1.

Therefore m cannot equal five. Together with m>=5 this proves

`B(k)>=6`.

## Exact scope and further gates

This proof keeps all full original columns and relies on the source-four
tight frame to kill BOTH B and C on old I/G at k. It does not assert
C(k)>=6, use the source-five common-rowspace map, or exclude H10.
The selected and other roles in the SEM reorientation are fixed as old
A and old C, so the zero-mu and whole-H9 conclusions apply to the exact
families stated. A clean calibration must check all27 mixed J3 domains,
the actual common point and rank/type, all required original memberships,
the five-active support and rank interfaces, and every full normalization.
Completed predecessor pins/restored root receipts, positive literal
matrices, ordinary and separate finite replay and final root are required
before acceptance. Actual Lean and production admission remain pending.
The argument is binary and gives no extension-field tensor-rank bound.
The certified ordinary binary global interval remains18--19.
