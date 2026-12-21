# Two code20 six-exception cases exceed the actual rank-four three-space capacity

The canonical code20 exceptional sets

    {1,4,6,24,26,44}, {1,4,44,50,206,208}

are impossible when all six displayed inputs have contraction rank FOUR and
every other selected weight-six input has contraction rank SIX. The conclusion permits any FLAG/SEM types at these six inputs and imposes
no minimum-six premise on the opposite families. It does not exclude the other
six-exception cases, prove a seventh low-input count, or establish rank nineteen.

This is a finite invariant argument using a broad linear slot-matrix relaxation.
For either set it forces twenty actual rank-four directions containing sixteen
distinct three-dimensional spaces. The actual sl3(F2) tensor has only fourteen
three-dimensional spaces all of whose nonzero contractions have rank four.
An invertible selected-code coordinate change cannot carry sixteen distinct
such spaces into fourteen.

## Retained tightness and a necessary linear space

Use the explicit selected code20 columns q_t from the frozen canonical-code
package. For either listed exceptional set E, all weight-six inputs outside E
are retained rank-six contractions. Define

    H_t=span{y outside E:weight_q(y)=6 and q_t(y)=1}, D_t=Ann(H_t).

The tight-slice lemma forces both opposite factors into D_t. Permit the larger
homogeneous tensor space sum_t q_t tensor(D_t tensor D_t), expanding each slot
using every ordered pair of a recorded basis of D_t. Every actual ordinary
factor contribution lies in this space. This relaxation permits zero pairs and
arbitrary slot matrices; it does not infer independence or force rank-one
products at slots that lose tight activation.

Symmetry under the two generating input swaps and repeated-input-zero entries
give1088 homogeneous scalar equations in these matrix parameters. The two
spaces use230 and222 elementary generators respectively.

## Twenty necessary rank-four inputs in each case

The data gives, in each case, a twenty-point set F containing E. For each
additional input x in F minus E it supplies three independent vectors w_j
and24 exact XOR combinations of the1088 scalar equations proving

    S(x,e_i,w_j)=0, i=0,...,7, j=0,1,2.

The contraction at x therefore has rank at most five. Every nonzero actual
sl3(F2) contraction has rank four or six, and simultaneous invertible pullback
preserves those ranks. Hence these contractions have rank four. The six inputs
in E already have rank four by the exceptional-case hypothesis. No trusted
completeness claim about Gaussian elimination is used: each of the672 scalar
consequences is replayed from its explicit XOR source rows.

The twenty-point sets are

    F1={1,2,3,4,6,24,26,28,29,30,31,44,
        224,225,226,227,252,253,254,255},
    F2={1,2,3,4,28,29,30,31,44,50,206,208,
        224,225,226,227,252,253,254,255}.

Each contains at least sixteen distinct three-dimensional binary subspaces
whose seven nonzero elements are all in F. The explicit sixteen lists in data
are checked to have size seven, be closed after adjoining zero, and have rank
three. Only these sixteen witnessed spaces are needed, not a claim that the
source lists contain every such subspace.

## Complete actual capacity fourteen

Direct packed3x3 trace-bracket computation gives exactly49 rank-four actual
inputs and206 rank-six inputs. To enumerate the all-rank-four three-spaces,
examine every independent triple of the49 rank-four inputs. Its span has seven
nonzero points. Retain it precisely when every one of these points is among
the49 actual rank-four inputs. Deduplicating yields EXACTLY fourteen spaces.

Every actual all-rank-four three-space has a basis among those49 points, so
this procedure is complete. The static data contains the fourteen spaces and
all392 unordered independent basis triples yielding them. Each of the other
17,906 independent triples has an explicitly recorded rank-six point in its
span, witnessing why it cannot yield another all-rank-four three-space.
These finite records are independently replayable; no literature catalogue
or asserted symmetry completeness is used.

Any selected-code coordinate isomorphism maps a three-dimensional space to
a three-dimensional space and maps distinct spaces to distinct spaces. Since
all twenty points in F have actual rank-four contractions, it maps the sixteen
witnessed source spaces into actual all-rank-four three-spaces. Fourteen such
actual spaces cannot contain sixteen distinct images. This is the contradiction.

## Verification and remaining scope

verify.py reconstructs every domain and elementary tensor generator, the1088
necessary equations, all672 contraction-zero XOR certificates, both twenty-
point sets and the sixteen source spaces per case. It independently rebuilds
the actual tensor and complete14-space capacity table from packed3x3 matrix
arithmetic. It calls no solver and leaves every earlier frozen proof unchanged.

The complete six-exception orbit diagnostic is separate scratch research. This
package proves the two displayed conditional cases directly; it does not treat
all other representatives as settled. Formal composition and production
admission remain owned by Agents3 and1. The certified ordinary interval stays
18–19. The finite physical capacity enumeration is specific to the binary
input space and is not asserted as a classification over an algebraic closure.
