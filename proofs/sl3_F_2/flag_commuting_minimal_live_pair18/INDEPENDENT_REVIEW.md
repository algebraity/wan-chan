# Independent review of commuting minimal-live pairs

The full support proof is sound. If one family B is thirteen-live
on both FLAG radicals, the converse near-five theorem gives exactly
five opposite active slots at each point and length eighteen. On
the first five-slot set I_x, A's values at commuting y are uniform.
Value one forces equality of the two five-slot active supports, so
the complete binary vectors A(x) and A(y) agree and A(x+y)=0.
The actual nonzero sum contraction makes this impossible. Value
zero instead makes the two five-slot sets disjoint. B vanishes at
x on both sets, including the second because x belongs to W_y.
This leaves B(x) at most eight, contrary to the separately reviewed
high-profile lower bound ten.

Neither branch uses a radical-intersection dimension or restricts
factor lifts. It permits zero and repeated original factors. It
excludes two minima at adjacent FLAG radicals; it does not exclude
a single minimum or increase the bare restriction rank thirteen.
The guard follows because every FLAG radical-live count is already
at least thirteen: for every edge and mode, at least one endpoint
must instead have count at least fourteen.

`independent_audit.py` pins the two exact dependencies and primary
data/verifier without executing the primary verifier. It rebuilds
the complete twenty-one FLAG set and each actual contraction radical
from direct 3-by-3 arithmetic, then reconstructs all forty-two edges
as a set using both commutators and radical reciprocity. Every sum
is checked nonzero and FLAG. For diagnostic clarity it records
that all actual intersections have dimension two, while explicitly
confirming that this dimension is not a proof premise. The seven
fixed-left-vector FLAG triples are independently reconstructed as
disjoint cliques partitioning all twenty-one points, proving the
optional upper bound seven on a family's minimal-radical set.

The exact pins and successful replay are in `independent_audit.json`.
This is a conditional local PASS for the 126 prospective pair guards.
Lean composition and any root admission remain separate; global
ordinary tensor rank remains certified in 18–19.
