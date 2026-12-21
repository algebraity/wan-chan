# Independent review of common-centralizer tight cuts

The written argument is sound for arbitrary ordinary decompositions of
length at most nineteen, including zero and repeated factors. It uses the
already certified pencil lower bounds and tight-slice radical lemma. It
does not use the new global lower18 or a nonzero-factor hypothesis.

For different modes at directions with common radical R, the two tight
six-slot groups are disjoint: opposite factors vanish on R, which contains
both directions. Their union forces the third family to vanish on R at
twelve distinct slots. Its restricted decomposition consequently has at
most seven live terms, contradicting the pencil lower bound eight.

For two tight directions of a single mode, their union is precisely that
family's live-on-plane support. The rank-ten argument in the README is a
correct generic observation, but **none of the actual 141 common-radical
clusters has rank ten**. Their existing ranks are eight or nine. Thus the
extra same-mode pairs in the finite packet come exclusively from the eight
rank-nine plane65 centralizers.

On plane65, two tight directions in A force at least nine A-live slots, on
which B vanishes. Hence B-live is at most ten. The different-mode argument
has already excluded weight six in B at all three plane directions, so
the three weights are at least seven. Their sum equals twice B-live and
is at least twenty-one, giving B-live at least eleven. This contradiction
proves tight uniqueness across the nine positions. No rank-ten premise
has entered this proof.

For each mode, pencil rank nine and the three rank-six floors first give
live at least nine. Live nine would force three weights six and violate
uniqueness; hence live at least ten. Live ten forces a weight-six point,
since three weights at least seven have sum greater than twenty. At most
one mode can therefore have live ten; every mode pair sums to at least
twenty-one. The proposed positive clauses accurately encode these counts.

The independent script reconstructs actual packed 3x3 matrices, takes
exhaustive row spans and kernels, and rebuilds pencil orbit membership
using all 168 GL3 matrices and their transposed conjugations. It imports
neither the primary verifier, its geometry library, nor symmetry.py.
Pencil ranks themselves remain premises from the existing Lean theorem
`Sl3Rank/PencilWeights.lean` (`orbit_bound`, `plane_bound` and
`pencil_weights17_sound`); this audit does not claim a new standalone
numerical verification of those tensor-rank lower bounds.

The exact cluster counts are 84 of orbit16 (one regular point, rank8),
21 of orbit2 and 28 of orbit58 (two regular points, rank8), and eight of
orbit65 (three regular points, rank9). These give 1128 forbidden pairs:
252 + 588 + 288. Removing the 618 old pointwise pairs leaves 510 new
cross-direction pairs. The eight plane65 clusters also give 24 new pair
clauses and the 24 per-mode live-ten conclusions. All six genuine
19-term decompositions pass the full actual 512 trace coefficients and
all proposed constraints in all three modes.

Run `PYTHONDONTWRITEBYTECODE=1 python3
proofs/sl3_F_2/centralizer_tight_clusters18/independent_audit.py` from the
repository root. The finite data and this reasoning still need the
matching Lean formalization before packet admission. They do not alone
establish rank19, and their finite-field pencil premises should not be
transferred to algebraic closure without another argument.
