# A minimal SEM12 family cannot have selected point weight five

For every ordinary decomposition of the actual `sl3(F2)` trace tensor
with at most eighteen terms, every semisimple rank-four input x satisfies

`own radical-live count on W_x >=13 OR own point weight at x !=5`.

In particular a selected family cannot have both exactly twelve factors
live on W_x and own point weight five. This excludes its full-rank-eight
inside case as well as rank seven. All full factor lifts, original zeros,
repeated factors and opposite point-support cases are covered.

The proof uses the inherited sharp SEM one-mode lower bound twelve and
actual rank-at-least-eight pencil bounds. It does not use the FLAG-five
exclusion, global lower bound eighteen, nonzero-factor assumptions, code
classification, first-family enumeration, or any solver. It does not
exclude all SEM12 or change its sharp local ordinary rank twelve.

## The outside opposite columns have a large common kernel in W

Let B be the selected family, J its twelve radical-live slots and I the
remaining at most six slots. The rank-twelve restriction is displayed
with twelve nonzero ordinary terms and is therefore minimal. Its pair
products are independent. The zero contractions involving x give

`A_j(x)=C_j(x)=0 for every j in J`.

Contract the full tensor in the C mode at x. Only terms in I remain,
so the image Ann(W) of the actual rank-four matrix M_x is contained in
the full covector span `S_A=span{A_i:i in I}`. Since |I|<=6,

`4<=dim S_A<=6`.

Let H be the common input kernel of these full A columns. Then
`H=Ann(S_A)` is contained in W and has dimension at least two. It does
not contain x: all A_J(x) vanish, while the actual A=x contraction has
nonzero rank four, so some outside A_i(x) must be nonzero.

These inclusions concern full columns. No restriction or extension
coordinate is replaced by a preferred lift.

## The near-tight selected slice removes the other five slots

Let K be the five selected-B point-active slots at x. They lie in J,
since every B_i vanishing on W also vanishes on x in W. A rank-four
matrix expressed with five products has active opposite radical ranks
p,q satisfying p+q<=1, by the standard image-span/Sylvester argument.
Thus one active opposite family annihilates W. Choose that family as A,
exchanging A,C if needed, and use its own outside span S_A and common
kernel H from the preceding argument. That argument applies equally to
either family. Then `A_k|W=0` for every k in K.

Choose any two-dimensional binary subspace U of H. It is contained in W
and does not contain x. All A_i for i in I vanish on U by definition of
H; all A_k for k in K vanish on U because they annihilate W. Consequently
only the seven terms in J\K can contribute to the first-mode restriction
of the actual tensor to U. Its ordinary rank is at most seven.

But every such U has certified actual pencil rank at least eight. This
contradiction proves the theorem. The opposite orientation is identical.

## Complete finite pencil bridge

For each of all 28 physical SEM inputs x, the verifier directly rebuilds
the actual contraction radical W. Its 35 two-dimensional binary subspaces
split into seven containing x and **28 avoiding x**. Every avoiding plane
is explicitly stored with its actual three nonzero input vectors and its
existing pencil certificate. There are 784 records in all: each SEM
radical has 21 floor-eight planes and seven floor-ten planes.

The checker reconstructs the complete plane SET for each x and compares
it with the records, validates the existing rank/witness identifiers,
and checks the actual matrix ranks and radical memberships. No arbitrary
GL8 normalization or selection of an easy plane is assumed. Thus every
possible two-plane in the unknown full-column kernel H is covered.

## Scope and consequences

This is an unconditional analytic theorem at ordinary length at most
eighteen, subject to the inherited SEM12/pencil bounds. It preserves all
known genuine twelve-term local restriction algorithms: it rules out
completing them in this particular global branch, rather than raising
the local centralizer rank.

Together with the independently reviewed own-tight-four obstruction, it
forces selected point weight at least six whenever the selected SEM
radical-live count is twelve. If one additionally composes the analytic
no-FLAG-five dependent upper-eight and seven/eight exclusions, the
remaining SEM12 selected point is exactly six. That latter composition
retains the explicit pending formal FLAG-chain dependency.

Lean formalization and independent review are pending. The certified
global rank interval remains eighteen to nineteen.

Independent review passes (0.718s), and root mathematical/read plus primary/peer replay passes (0.927533s). Lean composition remains pending. Frozen primary data/source and original receipts are unchanged.
