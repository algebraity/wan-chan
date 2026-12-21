# Fourteen live factors on the112 all-rank-six plane65 extensions

For every ordinary decomposition of the actual trace tensor of sl3(F2)
with at most eighteen terms, each factor family has at least fourteen
live factors on each of112 specified three-dimensional input spaces.
A factor is live on a space if its restriction to that space is nonzero.
These are the14 all-rank-six extensions of each of the eight plane65
radical planes. This is a new necessary count in a full decomposition;
it is not asserted to be an intrinsic rank14 lower bound for the
standalone restricted tensor.

The result follows from the checked plane65 live13/weight8 theorem and
complete finite matrix obstructions. Formal composition is pending;
no solver clause is admitted by this analytic package. The certified
global rank interval remains18 through19.

## Reduction of a hypothetical thirteen-live extension

Fix the canonical plane R=span(27,230) and U=span(R,5). Its four points
outside R are5,30,227,248, each of contraction rank six. Suppose a
first-family count on U is at most thirteen. The already checked
plane65 theorem gives at least thirteen first-family factors live on R.
Since R is contained in U, both counts equal thirteen and exactly the
same thirteen indices are live on both spaces. Every other first
factor vanishes on the entire U.

Pad with zero summands if needed to obtain eighteen slots. The three
point weights on R are each at least eight and sum to twice the
R-live count, namely26. Hence they have profile8,8,10 or8,9,9. The
three restricted nonzero covector multiplicities are therefore a
permutation of3,5,5 or4,4,5. The first-factor extension bit at5 is
binary. On the four affine points outside R each retained factor is
active exactly twice, so their four weights sum to26. Every weight
is at least six. Parity of the three R weights forces the outside
profile to be6,6,6,8 in the first case and6,6,7,7 in the second.

The complete enumeration of these extension bits gives eighteen split
histograms, as proved and independently replayed in
[the fixed histogram cover](../regular_extension14_fixed_query/README.md).
Actual tensor automorphisms reduce them to six representatives, with
complete witnesses in
[the six-orbit cover](../regular_extension14_fixed_symmetry/README.md).
The joint sorting of whole terms within identical first restrictions
only labels these histogram slots; no opposite-factor symmetry is used.

At every six-active affine direction, actual rank six implies both
opposite active column families are independent and lie in the
annihilator of that direction's radical. The
[three-tight matrix obstruction](../orbit14_three_tight_rank_obstruction/README.md)
excludes representatives0 through3 using complete32/32/48 shared
matrix lists and4096+3072 exact small rank checks. The
[two-tight matrix obstruction](../orbit14_two_tight_rank_obstruction/README.md)
excludes representatives4 and5 using complete32 shared matrices and
560 rank-two residual splittings per side. Neither obstruction uses
opposite-family point/live floors, near-tight selectors, orientation
guards, original nonzero factors, or distinctness.

Thus thirteen-live U is impossible. The first family must be at least
fourteen-live. Tensor symmetry proves the same assertion for the two
opposite families. Padding preserves all live counts, so this holds
for every length at most eighteen.

## Actual geometry transport and exact scope

The existing
[extension coverage table](../regular_plane_extension13_query/input.json)
contains all63 extensions of the canonical R, split into orbits of
sizes21,14,21,7 under its42-element actual tensor stabilizer. Orbit14
has representative5. It also contains explicit actual automorphisms
carrying R to all eight special radical planes. Composing those maps
with the14 extension witnesses gives112 distinct physical spaces.
Each has seven nonzero points, all of contraction rank six, and a
unique contained plane65 plane. Every listed map preserves the actual
512 tensor coefficients. Therefore the canonical contradiction
transports to every recorded physical space.

`data.json` records these112 bases, seven-point spaces, actual
transport and inverse indices, and source hashes. `verify.py` checks
all transport identities against the actual matrix tensor and verifies
that the112 spaces are distinct. The two finite obstruction packages
provide their independently replayable matrix leaves. The new live
floor does not require an optimizer or a solver history.

The other extension orbits have actual local SAT relaxations and are
outside this theorem's scope. This result alone neither establishes
plane65 live14 nor excludes a full eighteen-term decomposition.
