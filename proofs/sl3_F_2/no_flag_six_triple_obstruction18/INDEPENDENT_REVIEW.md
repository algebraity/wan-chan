# Independent review of the even no-flag six-triple obstruction

The proof passes independent mathematical review and exact replay. Under
minimum six for a selected family in an actual eighteen-term decomposition,
the absence of flag weight-six inputs excludes every six-triple. This closes
the even87-column profile branch. It leaves the four odd semisimple anchors
and the global rank-eighteen question open.

The inherited residual-triangle theorem was independently reviewed by both
Agent4 and Agent2. It supplies all28 semisimple weights six, all21 flag weights
eight, parity zero, the three covector-count profiles, and the connected
28-plane semisimple core. Its full-support premise uses the certified ordinary
rank lower bound eighteen, so no original factor can be zero. Conciseness
gives an injective8-dimensional evaluation code. These premises are needed
for the moments below and are present in the full proof chain.

The coordinate puncturing inequality is correct. A common-one coordinate
does not change pair distances after puncturing. Exactly e pairs have
distance six and every other pair has distance at least eight, by minimum
six and even weights. The sum of punctured pair distances is5m^2 minus the
sum of squared column counts, giving the stated bound. Integer balancing
minimizes that square sum. The scalar estimate is valid in every nonnegative
range, including the five explicit middle cases. Its consequence is
e>=4m-37. Every distance-six pair belongs to the semisimple core, and its
three-regular incidence makes e=3h/2 for a coordinate of semisimple incidence
h. Hence the class caps12,13,14 and A6<=37 follow exactly.

The cubic character identity and nonnegative dual counts yield B2=B3=0,
A16=A18=0 and A14=t in{0,1}. Total words, the first moment and K2 determine
the two displayed even enumerators; their fourth moment gives B4=t.
Nonzero distinct columns and B3=0 make every distinct triple independent.
A dependent four-set must be the unique four-relation when t=1. Because
that relation has even size, its all-one evaluation is consistent and occurs
32 times, rather than the16 times for four independent columns. Thus the
conditional moments128,1216,5440,15232+16r are correct. Applying the cubic
polynomial gives m=12-2r+d with the stated meanings of r and d.

For t=1, m<=13 excludes every class14 column. A class12 column cannot lie
in the four-relation because its semisimple contribution alone is12 while
the formula would give at most11. The relation therefore lies in four of
twelve class8 positions. At the other eight such positions the puncturing
cap forces the unique weight-fourteen word to be zero, contradicting its
having only four zero positions. No code catalogue enters this exclusion.

For t=0, m=12 excludes class14 and makes all six class12 covectors annihilate
the eight additional regular low inputs I. Their span must have dimension
at least four: a smaller span gives a common kernel of dimension at least
five, on which deletion of the six zero coordinates gives a length12,
dimension-at-least5 code of minimum at least six. The binary Griesmer bound
13 rules this out. The proof's residual induction establishes that bound
with zero and repeated coordinates permitted. A sum-free set I of size eight
in a kernel of dimension at most four then forces dimension exactly four
and makes I an affine three-dimensional cube.

All regular low inputs are isolated in the six-triple hypergraph. The126
regular points with two semisimple neighbors cannot be low; the remaining56
are exactly the trace-zero3x3 matrices with X^3=I. The cube exclusion is
complete: an affine three-cube contains four affinely independent points,
so testing all10626 four-subsets of the24 order-three points in ker(6)
covers every cube. The10550 independent subsets yield no contained cube.
Every class12 covector has an explicit invertible linear transport g preserving
the56-point set and satisfying q(x)=6(gx). These properties, independently
checked on every point, suffice to transport the cube obstruction; no
additional tensor-automorphism assumption is required for this final step.

[independent_audit.py](independent_audit.py) imports no analytic verifier. It
rebuilds the56 order-three matrices,126 excluded points,84 core pairs,
all scalar caps, both complete Krawtchouk enumerators, conditional evaluation
counts, every canonical four-subset and all42 covector transports. It passes
in0.047 seconds and writes [independent_audit.json](independent_audit.json).
The frozen data SHA256 is
`999b56b41e1da6b018c3050feb334706705f03dfcae90c71410734da3b003cab`.
Formal composition and production admission remain pending. This is a
conditional branch exclusion; the ordinary tensor interval remains18–19.
