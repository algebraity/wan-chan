# A structural necessary query for a thirteen-live regular plane

This query strengthens the six-case pencil relaxation in
`../plane65_live13_query/README.md` by using all three modes' regular
weight-eight and weight-nine radical orientations. It remains a
necessary local query, and no negative or new global rank bound is
claimed. Coverage depends on formalization of the plane13 and
regular-two-slack results. Zero and repeated factors are permitted.

Use a physical basis starting with the plane basis x,y followed by six
canonical independent coordinate vectors. Opposite factor coordinates
are their evaluations on this basis. The actual two contraction
matrices have zero first two rows and columns. This avoids dense parity
circuits for every radical evaluation.

An A-live13 profile is a permutation of (3,5,5) or (4,4,5). The
following color normalizations preserve every solution of this local
query. They are symmetries of the necessary restricted query, not
automorphisms of the whole bracket tensor.

## Independent opposite-color permutations

One may apply an arbitrary invertible binary two-by-two transformation
to the first two B coordinates, leaving its six quotient coordinates
unchanged, and do the same independently for C. Since the target
contractions have zero rows and columns on R, every coefficient
equation is preserved. The three B point weights are merely permuted,
and the B live count is unchanged; the same holds for C. Restricted
rank-one conditions are invariant. Considering all three points in
every mode therefore preserves every weight-eight and weight-nine
orientation implication as well. No point floors outside R are included
in this normalized query.

## The profile (3,5,5)

Let H be the three-slot restriction block and E,F the five-slot blocks.
The two weight-eight active sets are H union E and H union F. In either
opposite family its nonzero restrictions on these two sets each lie on
a line, by the regular-two-slack theorem. The lines must differ: if
they coincided, that family would have a single nonzero color throughout
A-live, so its kernel-point weight would be at most five, instead of
at least eight. Thus H has zero restrictions in both opposite modes.
The independent opposite-color permutations send the E lines to color1
and the F lines to color2, in both modes. Each E or F restriction can
still be zero. The five A-zero slots remain unrestricted.

## The profile (4,4,5)

Let E,F be the two four-slot blocks and H the five-slot block. The
weight-eight set E union F puts all nonzero B restrictions there on a
line u, and all nonzero C restrictions there on a line v. Each of the
two weight-nine sets E union H and F union H selects at least one
opposite rank-one restriction.

If E union H selects B, then E must have zero B restrictions. Otherwise
its B line would be u and H would have that same line, putting all
nonnull B restrictions on A-live on one line and violating the
kernel-point weight-eight floor. The H line is therefore different
from u. The same assertion holds for the other set and for C. The two
nine-slot sets cannot both select B, because then B would vanish on
all eight slots of E union F and be live at most ten. They cannot both
select C for the same reason. Thus their selections are opposite.

Swap the entire B and C modes if necessary so that E union H selects
B and F union H selects C. The target contractions are symmetric, so
this swap preserves the restricted query. Independent opposite-color
permutations now give the normalized pattern:

* E: B restriction zero; C restriction color1 or zero.
* F: B restriction color1 or zero; C restriction zero.
* H: B and C restrictions each color2 or zero.

The five A-zero slots again remain unrestricted. Ordered multiplicity
permutations specify which physical A colors are E,F,H; the encoder
covers all six ordered cases without assuming a whole-tensor symmetry.

## Remaining clauses and coverage

The encoder imposes all128 actual R x V x V coefficients, opposite
live13 floors and all three point-weight-eight floors. For each B or C
point use positive weight-nine and weight-ten cardinality guards. At
weight eight choose a kernel point for each other restricted family;
at weight nine choose one opposite mode and its kernel point. The
guarded clauses and intended auxiliary extensions are exactly those
proved in `../regular_two_slack18/README.md`. A restrictions are fixed
constants, so their evaluations simplify many of these clauses. Sort
complete B,C coordinate pairs within every fixed A-color block.

Every actual eighteen-term decomposition with this thirteen-live case
first gives a solution of the unnormalized necessary query. The proved
independent color transformations and optional B/C swap put it in one
of the normalized forms while preserving every encoded condition.
Sorting then extends it to the lexical clauses. Hence independently
verified UNSAT excludes the corresponding case only after this coverage
has been formalized. A SAT model remains a local relaxation; it is not
a full tensor decomposition.

The circuit builder also has an unnormalized actual19 control mode,
using the D19 algorithm in the same physical basis and checking all128
coefficients, bounds and orientations. An additional fixed synthetic
zero-target control tests the normalized (4,4,5) pattern and all its
guard clauses. The synthetic target is explicitly not the bracket.
The global certified interval remains18–19.

## Exact local relaxations show the limits of this query

`verify_relaxations.py` constructs exact local solutions for **all six**
ordered cases on the first plane. `relaxation_certificate.json` stores
the256/254 raw assignments and opposite factors, all128 checked actual
coefficients, and every local orientation check. The (3,5,5) models
have opposite live counts14,14; the (4,4,5) models have13,13. These
are local relaxations and fail other actual contraction floors, so they
are not full decompositions. The strengthened query therefore cannot
exclude any of these six cases on its present premises.

The construction is explicit matrix algebra. In the listed six quotient
coordinates, there are three rank-three matrices N1,N2,N3 such that
the actual x contraction is N1+N3 and the y contraction is N2+N3.
Their rows and all group factors are checked exactly. A rank-three
matrix has a three-term rank factorization. Its four-term extension
can have one restricted opposite family zero and the other a fixed
nonzero color in all four columns: add a term with a zero factor on
one side, then apply an invertible change of the four internal columns.
Its five-term extension can have chosen rank-one restriction rows on
both sides: add two equal canceling outer products and change the five
internal columns by B->BG and C->CG^(-T). The listed invertible G
matrices preserve every sum matrix and give the specified restricted
support rows. Assemble the three A-color blocks and the five A-zero
slots, then sort within blocks.

This construction uses the actual pencil matrices and checks all local
equations and bounds directly. It does not satisfy the full tensor or
the other physical-direction constraints. Those global constraints
are required for any further exclusion route.
