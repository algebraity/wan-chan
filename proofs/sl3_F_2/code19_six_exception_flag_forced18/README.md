# One code19 six-exception case must include a flag input

Suppose a selected canonical code19 family has exact rank-four low set

    E={1,6,11,12,18,21},

so all six displayed contractions have rank FOUR and every other selected
weight-six contraction has rank SIX. Then at least one of those six inputs
is a physical FLAG. Thus this case is impossible under the additional no-
flag-weight-six premise. It is not excluded universally: explicit necessary
local geometrical placements with one or two flags remain. No minimum-six
premise is imposed on the opposite factors and no global rank-nineteen bound
is claimed.

## A forced rank-four three-space

Retained tight slices put each opposite factor in the annihilator D_t of its
retained active-input span. Allow the full homogeneous relaxation
sum_t q_t tensor(D_t tensor D_t). This has262 ordered domain-matrix generators.
The1088 symmetry/alternation equations imply, through144 explicit XOR entry
certificates, that the six additional nonzero inputs

    30,31,226,227,252,253

have contractions annihilating three independent vectors. Their rank is at
most five, hence four because actual nonzero ranks are four or six. Together
with the exceptional input1, these form the three-space

    K=span(1,30,226), K nonzero={1,30,31,226,227,252,253}.

This is a domain-matrix consequence and does not use a rank-one product
normalization or a physical embedding assumption.

## Complete normalization of K and its semisimple point

Assume for contradiction that all six exceptional points are SEM, that is,
their actual3x3 trace-zero matrices X satisfy X squared=X. In particular the
image of source input a=1 is a semisimple point of the actual all-rank-four
three-space image of K.

The complete fourteen actual three-spaces were proved in the pinned capacity
package. Each contains four SEM points. Actual conjugation and transposed-
conjugation maps explicitly carry every one of the56(space,SEM-point) pairs to

    K0=span(1,2,128), a0=128.

The table supplies a tensor-preserving eight-input map for every pair, checks
all used tensor coefficients, and checks the resulting space and point images.
There is no assertion that these are all GL8 input changes. Applying the chosen
actual automorphism after the unknown selected-code coordinate map preserves
all rank and SEM properties and justifies this normalization.

## A small complete canonical point check

Let k be the image of source input30. It lies in K0 and is nonzero and distinct
from a0. There are exactly six possibilities. The images b,c of source6,11
are SEM points outside K0. There are twenty-four choices for each. They must
be independent modulo K0 because the source vectors1,30,226,6,11 are independent.
Thus c is outside span(K0,b).

The six exceptional images are forced by source linear relations to be

    a0, b, c, a0+b+c, a0+k+b+c, k+c.

The finite table examines every allowed(k,b,c) triple and in every case records
one of the last three points whose actual matrix is NOT idempotent. An explicit
nonzero entry of X squared+X is the witness. Therefore the six images cannot
all be SEM. This check does not choose or constrain the image of source226;
that input merely completes the already normalized three-space K. Nor does
it require a complete GL8 selected-code identification or full tensor factors.

This contradicts the no-flag hypothesis. Because all six E inputs have actual
rank four, their possible physical types are FLAG or SEM, so a non-SEM input
among them must be FLAG.

## A necessary placement survives with flags

The explicit partial input map

    [1,30,226,6,11] -> [1,128,2,33,64]

maps the twelve necessary rank-four points to actual rank-four points and has
rank five. It has TWO flags among the six exceptional images. This is a
positive geometrical control, not an eighteen-term tensor decomposition.
It shows why the present proof cannot exclude the case without its no-flag
premise. The preserved scratch tensor-restriction diagnostic also has768
compatible local placements, with one or two flags.

## Verification and scope

verify.py reconstructs all eighteen opposite domains, the262 homogeneous
generators, and the144 entry certificates. It replays the complete56 actual
normalization maps and the small canonical(k,b,c) table, with explicit failed
idempotence entries. It directly checks the positive partial map and leaves
every older frozen file unchanged. No solver is called.

The exact-six actual-rank-four premise is explicit. A broader outside-tight
application would need the separate reviewed count floor six to establish
that premise. The finite physical geometry is specific to F2 and is not a
classification of rank-four subspaces over an algebraic closure. Independent
review and Lean composition are requested separately; Agent1 owns production
admission. The certified global ordinary interval remains18–19.

A separate [short Segre case proof](SEGRE_PROOF.md) derives the same point
contradiction directly from the rank-four sum criterion, replacing the3096-
case canonical point leaf. The leaf remains as independent finite corroboration.
