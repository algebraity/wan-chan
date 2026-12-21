# A short binary classification of all rank-four three-spaces by Segre rulings

Every three-dimensional binary subspace whose seven nonzero actual sl3
contractions have rank four is one of the seven fixed-u or seven fixed-v
Segre spaces. This gives completeness of the fourteen-space classification
from the 49-point parametrization and rank-four sum criterion, without using
the earlier 18,298-independent-triple completeness leaf. It does not give an
ordinary tensor-rank bound. Formalization is pending.

The point table and sum criterion come from
[rank4_segre_geometry_F2](../rank4_segre_geometry_F2/README.md) and
[rank4_segre_planes_F2](../rank4_segre_planes_F2/README.md).
Although the geometry artifact also records a comparison with the old fourteen-
space table, this proof uses only its complete 49-point rank-four parametrization,
the explicitly constructed ruling families, and the independent sum criterion.
It does not assume completeness of those fourteen spaces.

## An all-SEM Cartan plane cannot extend

The sum criterion says every all-rank-four plane is either a ruling plane or
an all-SEM Cartan plane. For a Cartan plane, the three complementary rank-one
projectors sum to I3. Their three image columns form a basis, with their row
covectors its dual basis. Conjugate that basis to the coordinate basis. The
three Cartan points are then X(e1,e1),X(e2,e2),X(e3,e3).

Suppose a further rank-four X(u,v) could extend the plane to an all-rank-four
three-space. For every i its sum with X(e_i,e_i) must have rank four. If X is
FLAG, the sum criterion has no biorthogonal-SEM option. Thus every i must be
covered by u=e_i or v=e_i. Two vectors can cover at most two indices, not all
three.

If X is SEM, an index i not covered by either equality must instead satisfy
u_i=v_i=0 by biorthogonality. If neither u nor v is a coordinate vector, this
forces both vectors to be zero. If both are coordinate vectors, v dot u=1
forces them to coincide, giving an existing Cartan point. If exactly one is
a coordinate vector e_i, all other indices are uncovered and force the other
vector to have no coordinates outside i. It too is e_i, contrary to exactly
one being a coordinate vector. Therefore no new point extends the plane.

This proof uses only the binary parameter alternatives and the fact that u,v
are nonzero. As a fully explicit finite alternative, data.json supplies all
28 times 46=1288(Cartan plane,rank-four point outside it) witnesses: one of the
plane points sums with the added point to a non-rank-four input. Under the
actual nonzero rank classification that input has rank six. Every witness is
directly checked, with no normalization-table completeness assumption.

## A ruling plane determines the whole three-space

Let U be an all-rank-four three-space and choose a plane P inside it. P cannot
be Cartan because it would have a rank-four extension point in U. Thus P is
a ruling plane. Suppose it has fixed u, with three distinct covectors v1,v2,
v1+v2. Take any X(w,z) in U outside P. All three lines joining it to the three
points of P are all-rank-four planes inside U. They cannot be Cartan either.
They must be ruling lines. If w differs from u, the sum criterion forces z to
equal each of the three distinct covectors, which is impossible. Hence w=u.
All points of U lie in the fixed-u ruling; both spaces have dimension three,
so they are equal. The fixed-v proof is identical.

This establishes completeness of the fourteen constructed families. Their
distinctness and intersections follow directly from the matrix rank argument
in the Segre geometry proof. No count of all GL8 identifications is needed.

## Replay and field scope

[verify.py](verify.py) checks all 1288 Cartan-extension counterwitnesses. It
also checks the ruling-plane implication for all 4508(plane,rank-four point
outside it) configurations, with 392 actual ruling extensions. Those checks
support the short argument above; the earlier three-space capacity conclusion
is not read as an assumption. Frozen dependencies remain unchanged and no
solver is used.

The exhaustive point/plane alternatives and numerical counts are binary.
Generic conjugation and matrix identities do not assert a classification of
all rank-four subspaces over an algebraic closure. There is no global rank
claim or change to the certified ordinary interval 18–19.
