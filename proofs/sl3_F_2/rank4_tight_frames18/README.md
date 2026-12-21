# Complete finite cover of tight rank-four opposite-factor frames

Suppose an ordinary decomposition of the actual sl3(F2) trace tensor
has a factor-family weight four at a rank-four direction x. Its four
opposite-factor pairs form a rank-four matrix decomposition of the
actual contraction M_x. This package gives a complete finite cover
of such frames under actual tensor automorphisms, term permutation,
and interchange of the two opposite modes. It makes no global tensor
rank claim and performs no solver sampling.

## Generic coverage argument

Write the four active opposite columns as B,C and M_x=BC^T. Matrix
rank four forces B,C to have column rank four. Both column spaces
equal im(M_x), because M_x is symmetric. For this actual symmetric
slice, im(M_x) is the annihilator of its radical W. Thus B is an
ordered basis of the fixed four-dimensional space ann(W). Choosing
that basis uniquely determines C from BC^T=M_x: each column of M_x
has unique coordinates in the B basis.

There are15 nonzero vectors in ann(W), and exactly
15×14×12×8=20,160 ordered bases. Sorting the four distinct B columns
and relabeling their paired C columns gives840 unordered bases. The
finite certificate includes every one of these bases explicitly,
with its uniquely determined C columns and an equivalence witness
to a retained representative. Distinctness of the B columns follows
from rank four, not from a general distinct-factor assumption.

Actual GL3 conjugations and transposed conjugations have two orbits
on rank-four directions: the21 nilpotent flag points (representative
x=1=E12) and28 idempotent semisimple points (representative
x=64=H1). Explicit actual-matrix automorphism images transport each
point to its representative convention. The stabilizers have sizes
16 and12 respectively. Their covector action is b↦b∘phi.
Interchanging B,C also preserves the actual fully symmetric trace
tensor and fixes the first mode. The retained representatives and
all840 witnesses per type are in `frames.json`.

Completeness does not rely on the canonical-minimum algorithm being
correct: each literal unordered basis must be present, and its
stabilizer/mode-swap/slot-permutation witness must map both B and C
to the indicated retained frame. Extra or equivalent representatives
would only increase work. The separate independent checker imports
neither the generator nor the project's symmetry/geometry library.

## Use in a conditional global query

For a hypothetical eighteen-term decomposition with a tight rank-four
slice in any mode, first transport that mode and point to one of the
two listed cases. Relabel its four active slots into a separate block,
and fix their B/C trace covectors to a listed frame. The four A factors
have value one at x; the other fourteen have value zero at x. Their
remaining coefficients remain free. All199 initial stabilizer-only
cases were covered; permitting the opposite-mode swap reduces the
retained list further as recorded in the final verification report.

**Sorting must match this block relabeling.** An existing encoding
which globally lexicographically sorts complete24-bit term rows cannot
keep that sorting while arbitrarily choosing the four active slots.
Use separate sorting within the fourteen inactive and four active
blocks, or prove another compatible slot placement. At x=E12 the
coordinate-zero leading bit makes the inactive-first/active-last
placement compatible with its specific row order; H1 is coordinate
six and does not give the same automatic contiguity. Retain only
sorting whose completeness has been justified.

The stored third factors are trace covectors. A raw bracket encoding
must convert them through the inverse trace Gram matrix before fixing
the output-factor coordinates. Terms in fewer than eighteen slots
can be padded with zero terms in the inactive block.

## Formalization and scope

The generic Lean path is tight-slice matrix rank equality, independence
and image equality of the four columns, uniqueness of C in a B basis,
mode/automorphism/slot transport, and the finite cover checker. Existing
slice and automorphism lemmas provide much of this infrastructure, but
this complete frame reduction is **not yet formally admitted**.
Conditional UNSAT for only selected representatives would not settle
the full weight-four case. Every retained frame in both point types
must be handled, and all coverage transports composed in Lean.

Weight five is a separate near-tight case and is not covered here.
For flag points, a near-five choice forces an opposite family's flag
centralizer live count to equal13, connecting that branch to the
existing generic C13-plus-five completion query. Its current timeout
is not an exclusion. The certified global interval remains18–19.
