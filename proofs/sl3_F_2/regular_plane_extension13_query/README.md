# Four regular-plane extension cases for a thirteen-live family

Frozen input: [input.json](input.json). Analytic replay:
[verify.py](verify.py). The encoder is
`.work/analytic/regular_plane_extension13_query.py` with SHA256
`55ca10e3b195e0735e07784ef83b4cf1cfd5f1bf4e3207742de40f5596b50d9e`;
its canonical destination is `code/sl3_F_2/regular_plane_extension13_query.py`.
The input pins the imported generators, actual tensor, floor data and
Lean automorphism ordering, together with all24 exact DIMACS hashes.

This is a conditional finite-query route to a stronger regular-plane
capacity. No UNSAT result or new bound is claimed. Assume the proposed
universal plane65 live13 and point8 bounds and the regular-two-slack
orientation theorem. If all queries below are formally covered and
independently refuted, every ordinary decomposition with at most
eighteen terms would have live at least fourteen on every plane65 plane.

## A common-kernel reduction

Suppose an eighteen-slot decomposition has exactly thirteen A factors
live on a fixed regular plane R. Its remaining five A factors vanish
on R. Their common kernel K has dimension at least8-5=3 and contains
R. This holds for zero and repeated covectors as well. Choose a vector
v in K outside R and put U=span(R,v). All five A-zero-on-R factors
also vanish on U. Restricting the actual tensor to U x V x V therefore
uses only the other thirteen terms. Every retained A factor is nonzero
on R, and its R restriction multiplicities are one of the six ordered
permutations of(3,5,5) or(4,4,5). Its evaluation at v is free.

There are63 three-dimensional extensions U of R. For the canonical
plane R={27,230,253}, its42-element actual automorphism stabilizer
has four orbits of sizes21,14,21,7, represented by v=1,5,6,38.
Finite input data records every extension, a representative index,
and an actual336-automorphism witness. Applying the inverse transport
to a decomposition preserves the actual tensor and R-live count;
it may permute the three R colors, already covered by all six ordered
profiles. It preserves all three modes' R floors and rank-one
orientation conditions. Thus four extension representatives times
six ordered profiles cover all possibilities for the canonical plane.
The existing eight-plane orbit transport gives the other regular
planes after matching formal coverage; alternatively the generator
can be evaluated directly on each physical plane.

## Query and its new coupling

Use the unnormalized R-adapted encoder from
`../plane65_colored_live13_query/README.md`. Independent opposite-color
normalizations are deliberately absent: the new v contraction need
not annihilate R, so such transformations would not preserve it.
Retain the128 actual x,y contraction equations, opposite live13 and
point8 floors, all three modes' weight8/weight9 rank-one orientations,
and sorting within fixed A-color blocks. The imported encoder imposes
the B/C orientation guards; the extension encoder also imposes the
A-family guards at its fixed weight8 and weight9 slices. A weight8
slice requires a kernel choice in each opposite family; a weight9
slice requires one kernel choice among the six family/point choices.
These choices add only necessary conditions from the same radical
defect theorem. Add thirteen independent
bits alpha_t=A_t(v). Impose the64 actual v contraction coefficients

`M_v[j,k] = sum_(retained13 t) alpha_t b_t[j] c_t[k]`.

The five A-zero-on-R slots have evaluation zero at v by construction.
Their opposite factors remain free auxiliary family slots for the
global R-live and point-weight bounds. These192 equations exactly
encode the restriction U x V x V. A SAT model certifies only this
necessary restriction, not a full bracket decomposition.

Every actual decomposition in the selected case gives the raw bits
and extends all equivalence gates and positive cardinality guards
to their intended values. Conversely the direct witness checker
checks all192 actual contraction coefficients and every existing
R-floor/orientation condition. Any negative case result therefore
requires this coverage and the universal floor premises in Lean,
as well as independently verified CNF refutation, before a new bound.

## Controls and scope

The actual D19 control chooses v in the common kernel of its five
R-zero factors, uses all fourteen R-live factors and nineteen slots,
and fixes the complete raw factor bits plus all first-family v bits.
It checks the same192 actual coefficients and orientation conditions.
This is an actual-tensor positive control for the circuit generator.
The frozen control has8319 variables and24860 clauses, including318
raw-bit units. Its actual192 coefficients pass the direct checker.
The twenty-four eighteen-slot queries have between7629 and7783
variables and between22368 and23020 clauses. First-family kernel
choices contribute12 variables for a(3,5,5) profile and18 for a(4,4,5)
profile. No rank4-direction weight6 premise is used.

The exact finite replay verifies all63 extension witnesses, all8
physical-plane transports, the actual tensor invariance of every
used automorphism and inverse, the six profile cases, and all24 CNF
digests. These are finite-input checks. The common-kernel dimension
argument, universal floor premises and semantic CNF coverage still
require Lean before refutations imply a stronger universal bound.

The common-kernel dimension argument works over any field, but the
63-extension partition, six profiles and weight-support bounds are
binary and do not give an algebraic-closure result. The global certified
interval remains18–19.
