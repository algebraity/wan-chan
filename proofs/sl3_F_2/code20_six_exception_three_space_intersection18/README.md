# Two more code20 six-exception cases force an impossible three-space intersection

The exact code20 rank-four low sets

    {1,3,4,6,24,26}, {1,3,44,50,206,208}

cannot occur in an actual ordinary eighteen-term sl3(F2) decomposition. Each
of the six displayed inputs is assumed to have contraction rank FOUR, and
every other selected weight-six input has contraction rank SIX. The conclusion
permits arbitrary FLAG/SEM types at those inputs and does not assume minimum
six in either opposite family. It does not settle other six-exception cases,
prove a seventh low-input count, or establish global rank nineteen.

In both cases a broad domain-matrix relaxation forces two three-dimensional
spaces whose seven nonzero contractions all have rank four. Their intersection
is two-dimensional. The complete actual fourteen rank-four three-spaces have
pairwise intersections of dimension at most one. This is invariant under an
invertible selected-code coordinate change and gives the contradiction.

## Retained tight slices and necessary additional rank-four inputs

Use the frozen canonical selected code20 factors q_t. For the chosen E define

    H_t=span{y outside E:weight_q(y)=6 and q_t(y)=1}, D_t=Ann(H_t).

At every retained six-term rank-six slice, both opposite active factors
annihilate the contracted input. Hence all b_t,c_t belong D_t. Allow the full
homogeneous space sum_t q_t tensor(D_t tensor D_t), expanded in every ordered
pair of each displayed domain basis. This larger matrix relaxation contains
every ordinary rank-one contribution, including zero or unrestricted pairs.
It uses252 and244 generators in the two cases respectively.

Symmetry and repeated-input-zero equations give1088 homogeneous scalar rows.
For seven additional points in each case, the data supplies three independent
radical vectors and24 explicit XOR consequences showing that the contraction
vanishes on them. Its rank is at most five. Actual nonzero slice ranks are
four or six, so it has rank four. These336 scalar certificates, combined with
the six rank-four hypotheses, certify every point in the two source spaces.

In the first case the spaces have nonzero point sets

    {2,4,6,24,26,28,30}, {2,28,30,224,226,252,254}.

Their intersection is {2,28,30}. In the second case the spaces have sets

    {2,28,30,224,226,252,254},
    {30,44,50,206,208,226,252}.

Their intersection is {30,226,252}. Each seven-point set spans exactly three
dimensions and becomes a subspace after adjoining zero; each intersection
spans exactly two dimensions. None of these assertions requires a physical
FLAG/SEM label or an exact product normalization.

## Complete actual pair-intersection obstruction

The separately reviewed
[actual three-space capacity package](../code20_six_exception_three_spaces18/README.md)
completely enumerates the fourteen actual three-dimensional spaces whose
seven nonzero contractions have rank four. It includes every independent
rank-four basis triple, with explicit rank-six missing-point witnesses for
all negative triples, so completeness is an inherited finite proof.

Checking the91 unordered pairs of those fourteen spaces gives

    49 pairs with one common nonzero point,
    42 pairs with no common nonzero point.

Thus any two distinct actual all-rank-four three-spaces intersect in dimension
at most one. The91 explicit pair/intersection records are supplied here and
replayed directly. An invertible input map preserves distinctness, dimensions
and intersections of subspaces. It cannot take either displayed source pair,
which has intersection dimension two, to actual spaces with intersection
dimension at most one. This excludes both exact exceptional sets.

## Scope, replay and formal status

verify.py reconstructs the36 opposite domains and all252/244 elementary
matrices, replays the336 contraction-zero XOR certificates, checks the two
source-space intersections, and checks every actual91 pair intersection from
the pinned complete fourteen-space data. No solver is called, and all earlier
frozen primary sources remain unchanged.

The exact-six rank-four hypothesis is explicit. Using only outside-tightness
would require the separately reviewed at-least-six count theorem to infer that
all six E points are rank four; it is not silently assumed in this package.
The physical capacity fact is a finite binary enumeration, not an assertion
about all subspaces over an algebraic closure. Formal composition and admission
are owned by Agents3 and1. The certified ordinary interval remains18–19.
