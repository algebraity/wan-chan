# Independent review of the nine-weight and high-rank reduction

The complete local proof is sound. At middle weight nine, the reviewed
line-block exclusion and the radical-defect inequality leave at least
one opposite active rank two. Calling that plane P, a proper B_R span
annihilator has alternating image v-perp of dimension two inside P.
Different annihilator inputs give different planes, so B_R has rank
at least two. Rank three is impossible: D's alternating intersection
is at most one-dimensional inside P tensor U; E contains S+D and
therefore has dimension at least d+2. Compressing K and using the
three independent B_R rows in the zero U-cube gives dimension at
most d+1. Thus B_R has rank two and its plane equals P.

The paired middle weights add to nine. Actual ranks and literal types
force a pair of FLAG inputs, with weights four and five. The opposite
pair has weights j,j+5, where j<=4; the matrix floor forces j=4.
At the input where that opposite mode is tight four, the middle mode
has weight at most five, contradicting the precise previously reviewed
FLAG implication that every other weight must be at least six.
This implication uses the strong two-tight rank-four theorem and the
near-five/four-weight obstruction; it is not an unproved higher rank
for a bare centralizer restriction.

For middle weight at least ten, any opposite active rank at most two
has a nonzero annihilator input. Its paired weights again have the form
j,j+5, but now j<=3. This directly violates a full actual matrix floor
four, regardless of the paired point types. Both active opposite ranks
are therefore three. Their full spans contain Ann(W) of dimension
four and have restriction rank three, while all their factors annihilate
x. Each full span is consequently the seven-dimensional Ann(x).
The remaining higher profiles are not excluded by this argument.

`independent_audit.py` pins the primary data and verifier without
executing them. It independently reconstructs all seven plane/alternating
intersections and all seven distinct evaluation images, uses direct
3-by-3 multiplication for the canonical actual two-W tensor and literal
paired matrix types, and rebuilds all twenty-one FLAG radicals. It checks
every scalar alternative and both dimension inequalities. Its exact
pins and result are in `independent_audit.json`.

This is a conditional local PASS with no global minimum-six premise,
full-factor distinctness or choice of a particular rank-thirteen
algorithm. Lean composition and production admission remain separate;
the certified ordinary interval stays 18–19.
