# rank4 segre geometry F2

The certified ordinary rank remains **18–19**. The 49 actual rank-four
trace-bracket directions are exactly the matrices
x(u,v)=u v^T+(v^T u)I for the seven nonzero binary vectors u and v. The
49 choices are distinct: 21 have zero pairing and are flag directions;
28 have nonzero pairing and are semisimple directions.

Fixing u or v gives seven three-dimensional spaces in each family. They
match the complete fourteen-space table. Spaces in one family are disjoint;
spaces in opposite families meet in one nonzero point. Their intersection
graph is K7,7, and each rank-four point belongs to exactly two spaces.
These are structural facts, not a new tensor-rank bound. The generic
characteristic-two construction is recorded separately; exhaustive finite
counts are asserted over F2 only.

The [full proof](../../../proofs/sl3_F_2/rank4_segre_geometry_F2/README.md) and
[exact finite verifier](../../../proofs/sl3_F_2/rank4_segre_geometry_F2/verify.py)
pass. Root replay and UTC timing are in [parent_replay.json](parent_replay.json).
No SAT solver was called; CDCL counts and solver times are not applicable.
Lean composition is pending, and no production clause or global rank claim
is admitted from this result.
