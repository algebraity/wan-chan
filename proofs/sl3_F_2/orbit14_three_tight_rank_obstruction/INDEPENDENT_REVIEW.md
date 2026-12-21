# Independent review of the three-tight matrix contradiction

All four representative cases passed complete independent replay. The proof
correctly excludes their fixed first-U histograms using only the actual
contractions and tight-rank image/independence conditions. It uses no
opposite floor, near selector, term sorting or original-factor nonzero
premise. The inherited first-family histogram cover and its actual
automorphism transport remain the conditional scope; Lean composition is
pending, and no global rank bound follows by this packet alone.

At any tight vertex the six B and C columns are independent. Every subset
of k actual terms consequently has matrix rank k, with complementary rank
6-k. Shared factors annihilate both actual radicals. Choosing preimages of
the shared B columns in either tight matrix then forces the same complete
C/B duality conditions as in the independently reviewed two-tight argument.
The rank-one edge requires both pairings to equal one. The rank-two edges
require the two identity pairing matrices. Enumerating all ordered vectors
in the exact common annihilator therefore covers every genuine edge matrix.
Individual edge matrices need not be symmetric.

The three tight vertices have shared-edge counts 2,2,1. Their central vertex
has four columns in the two count-two edges, so their sum must have rank four
and complement rank two. At the first endpoint the count-two plus count-one
sum must have rank three and complement rank three. These are necessary
because the original columns are independent; they are not additional
relaxation floors or guessed rank constraints.

[independent_audit.py](independent_audit.py) rebuilt the actual contractions
with direct binary 3 by 3 trace arithmetic, without importing the encoder or
the author's verifier. It reconstructed the edge counts and tight vertices
from the frozen first-family patterns. It independently rebuilt each common
annihilator and complete ordered dual-frame list. For every case the two
rank-two lists have 192 frames and 32 matrices apiece; the rank-one list has
48 frames and 48 matrices. The candidate matrices, frames, actual radicals
and contractions agree exactly with the frozen data SHA256
`3df8033809692b0a02abded5abb4271a85c2bb95c81a9395333640abb117e436`.

All 1,024 central candidate pairs per case were tested; exactly 16 pass.
All 16*48 endpoint candidates were then tested. None pass even the first
endpoint's pair of rank conditions, hence none pass both endpoints. The
independent replay totals 4,096 central tests and 3,072 endpoint tests,
and records all four-rank tuple histograms in
[independent_audit.json](independent_audit.json). No solver or timeout enters
this finite leaf.

Together with the separate independently replayed two-tight obstruction,
this supplies finite matrix contradictions for all six orbit14
representatives. The complete eighteen-histogram transport has already
received an independent actual-automorphism audit; its formal coverage and
the finite rank checker still require Lean verification.
