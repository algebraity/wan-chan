# A binary Segre criterion for rank-four sums and all 126 rank-four planes

Write the complete binary rank-four directions as

    X(u,v)=uv-transpose+(v dot u)I3.

For distinct points X(u,v),X(w,z), their sum has rank-four contraction exactly
when one of the following holds:

1. u=w or v=z: both points lie in a common Segre ruling three-space.
2. v dot u=z dot w=1 and v dot w=z dot u=0: both are SEM points with
   biorthogonal rank-one representatives.

All 1176 unordered pairs are replayed from the pinned complete Segre table.
There are 294 pairs of the first kind and 84 of the second. Their sum-triples
give all 126 two-dimensional spaces whose three nonzero contractions have
rank four: 98 ruling planes and 28 exceptional all-SEM planes. The ruling
planes divide into 14 all-FLAG planes and 84 with one FLAG and two SEM points.
This is a geometric constraint proposed for formalization, not an ordinary
tensor-rank bound or closure of any remaining decomposition case.

## Algebraic proof of the criterion

The shared-u and shared-v cases follow from linearity of X in either parameter.
Suppose both u,w and v,z are distinct. They are independent pairs over F2, so

    A=uv-transpose+wz-transpose

has rank two and image span(u,w). If X(u,v)+X(w,z) is rank four, its complete
Segre parametrization gives a nonzero rank-one N' with the same projected
trace-zero matrix. Thus A+N' is a scalar identity. The scalar cannot be zero,
because A has rank two and N' rank one. It must be one over F2, so

    rank A=2, rank(I3+A)=1.

The images of A and I3+A sum to the whole three-space and have complementary
dimensions, hence meet only at zero. The product A(I3+A) has image in their
intersection because the two matrices commute. It is zero, giving A squared=A.
Therefore A acts as the identity on its image span(u,w). In that basis its
matrix is

    [[v dot u,v dot w],[z dot u,z dot w]],

which must be the identity. This is exactly the stated biorthogonality.

Conversely those four scalar conditions make A a rank-two projector. Then
I3+A is rank one, has trace one, and its trace-zero projection is A. Also
trace A=1+1=0, so X(u,v)+X(w,z)=A, a rank-two idempotent SEM direction. This
proves the second case in both directions, without a tensor-rank premise.

## Plane completeness and types

Every all-rank-four binary plane has three points a,b,a+b and appears from
each of its three unordered pairs. The pair list therefore covers every such
plane. Each ruling three-space has seven binary planes. No ruling plane can
belong to two distinct ruling spaces because their intersections have dimension
at most one, giving 14 times 7=98 distinct ruling planes.

On a fixed-u space the FLAG condition is the kernel of the nonzero functional
v to v dot u, and similarly in the other ruling. Its unique two-dimensional
kernel gives one all-FLAG plane; its other six planes have one FLAG and two SEM
points. The remaining 28 planes are precisely the biorthogonal SEM triples.
Their rank-one representatives sum to I3. They are the three complementary
rank-one projectors of an unordered basis/dual-basis decomposition.

## Replay and exact scope

[verify.py](verify.py) checks all pairs and deduplicates their complete126
sum-triples. Each plane's type and whether it lies in a ruling are verified
against the exact fourteen-space table. The dependency is
[rank4_segre_geometry_F2](../rank4_segre_geometry_F2/README.md), data hash
`06e115048651a9b04c188fa794b702d9b8a1d7d7432caf20064f2b9e6885f53b`.
No earlier source or data is changed and no solver is used.

The precise pair criterion and numerical plane counts are binary. They are
not asserted complete over an algebraic closure. Their use in a tensor argument
requires an independently proved identification of the selected physical
points. Lean semantics and production admission remain pending; the global
ordinary interval remains 18–19.
