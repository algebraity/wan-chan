The binary plane geometry and one conditional actual image lemma are compiled
and frozen in [geometry_verification.json](geometry_verification.json). The
full `(5,8,5)` obstruction remains pending; there is no production cut here.

`Sl3Rank.AltThree.PlaneGeometry.rankone_sup_impossible` has only the three
standard axioms. For arbitrary finite binary rank-one generators, including
zeros and repeats, their span cannot both have dimension at most six and
contain Alt3 together with the complete tensor product P tensor Q of two
coordinate planes. Every binary two-plane is represented as the orthogonal
plane of a nonzero encoded three-vector; `PlaneCover` in the inherited
line-block folder provides its independent basis.

`PlaneTables` checks the exact spans by kernel reduction. P tensor Q has
dimension four. Alt3+(P tensor Q) has dimension seven for distinct planes and
six for equal planes. P tensor V3 has dimension six, while
Alt3+(P tensor V3) has dimension eight. For a single plane P, every nonzero
rank-one matrix in Alt3+(P tensor P) has both ordered factors in P; zero
products are retained as separate alternatives. `PlaneSpaces` proves the
finite rank-equality test equivalent to actual subspace membership, then
lifts the checked facts to arbitrary supplied vectors. `PlaneProducts` proves
product containment by bilinear span extension.

For the generic obstruction, a dimension-at-most-six span containing Alt3 and
P tensor Q first forces P=Q. It must then equal Alt3+(P tensor P). The
rank-one preimage theorem puts each supplied generator in P tensor P, whose
dimension is four, contradicting the known six-dimensional span. This is a
necessary span theorem, not an asserted dimension bound on any actual
near-five completion.

`AnnPlanes` proves the image of Alt3 under evaluation at a nonzero row is
exactly that row's orthogonal plane, and that different nonzero binary rows
have different planes. `AnnForces` proves a generic subspace consequence: if
every annihilator of a proper subspace H specifies one fixed plane P, then
H=P. Its dimension cannot be at most one, since two independent annihilators
would give two different planes.

`Sl3Rank.Sl3.FlagEight.proper_remaining_plane` instantiates this last fact in
the canonical actual tau18 near-five normal form. Its explicit premises are
A/C point weights five, a plane P containing all first-opposite active
restrictions, and remaining middle-factor span dimension at most two. The
actual full BA pair space contains Alt3. Evaluating at an annihilator of the
remaining middle factors kills the common five-block and all remaining
contributions, leaving only the active restrictions in P. Thus every such
annihilator has orthogonal plane P, and the remaining span equals P. All
factor restrictions use the same original D; no independent normalization or
original factor nonzero/distinctness premise is added. This conditional
actual lemma has exactly the three standard axioms and the inherited FLAG13
premise. It does not yet exclude the alternative remaining span dimension
three.

[The reproducer](../../../code/sl3_F_2/verify_flag_plane_geometry18_lean.py)
checks the seven frozen source hashes, recompiles all seven files in an
isolated package overlay, and checks explicit actual and generic aliases.
No solver history, production metadata or retained RAM holder is modified.
The next actual bridge must derive the required remaining-span bound and
bind the paired physical point floors before claiming `(5,8,5)` impossible.
The global rank interval remains 18–19.
