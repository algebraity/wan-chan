# Segre coordinates for the binary rank-four directions and fourteen three-spaces

Every nonzero rank-four contraction direction of the actual sl3(F2) trace tensor
is uniquely

    x(u,v)=u v-transpose+(v dot u)I3,  u,v in F2^3 minus {0}.

There are 7 times 7, hence 49, such directions. Fixing u or fixing v gives the
complete fourteen three-dimensional subspaces whose seven nonzero contractions
all have rank four. Two distinct spaces in the same family meet only at zero;
one space from each family meets in the single nonzero point x(u,v). Their
nonzero-intersection graph is K7,7, and each rank-four point lies in exactly
two spaces. This is a geometric theorem with no ordinary tensor-rank bound.
Lean formalization is pending.

## Exact binary replay and coordinate conventions

The first six physical input bits are the coefficients of
E12,E13,E21,E23,E31,E32; the final two are those of
diag(1,1,0) and diag(0,1,1). The three-bit u is a column and v represents a
covector, so the matrix entries are u_i v_j. The dot product uses those same
three coordinates. The verifier constructs each 3-by-3 matrix directly,
converts it into the explicit eight physical bits, and recomputes its full
trace-bracket contraction rank.

All 49 matrices are distinct and match the complete actual rank-four set.
They divide into 21 with v dot u=0 and 28 with v dot u=1. In the first case
x is a nonzero rank-one nilpotent FLAG direction; in the second x is a rank-two
idempotent SEM direction. Each fixed-parameter three-space has three FLAG and
four SEM nonzero points.

The fourteen spaces are matched individually to the independently reviewed
complete actual capacity data, pinned at
`7c59f3f2b23e3b8d16a381da81b2f743a04427c63469e58658ca8d5e97592204`
in [the capacity package](../code20_six_exception_three_spaces18/README.md).
Its complete basis-triple cover proves that no additional binary all-rank-four
three-space is missing. The new data supplies the full 49-point parameter table,
all fourteen bases/point sets, all 91 pair intersections and each point's two
memberships. The intersection counts are 49 single-point pairs and 42 disjoint
nonzero-point pairs.

## Characteristic-two algebra behind the parametrization

The following algebraic facts hold over any characteristic-two field K. They
do not transfer a binary counting theorem or tensor-rank lower bound to K.
Take nonzero u and v, let N=u v-transpose and alpha=v dot u, and set
X=N+alpha I3. Its trace is alpha+3alpha=0, and

    N^2=alpha N,  X^2=alpha X.

It is nonzero: a rank-one N cannot equal a nonzero scalar identity. Commutation
with X is the same as commutation with N. If alpha is nonzero, the basis
consisting of u and a basis of ker(v) makes N diagonal(alpha,0,0), whose matrix
centralizer has dimension five. If alpha=0, choose a vector mapped to u by N
and a further vector in ker(v); this makes N=E12. Its commuting matrices obey
Z21=Z31=Z23=0 and Z11=Z22, again giving dimension five.

The scalar identity belongs to either centralizer and has trace 3=1, so its
trace-zero centralizer has dimension four. The adjoint map on sl3 therefore
has rank 8-4=4. The trace pairing on sl3 is nondegenerate: its orthogonal
complement in all 3-by-3 matrices is the scalar identity line, which meets
sl3 only at zero because trace I3=1. Hence the trace-bracket contraction at X
also has rank four. This construction uses no eigenvalue extension or division
by two.

## Injectivity and intersections without enumerating pairs

Suppose X(u,v)=X(u',v'). Then

    u v-transpose+u' v'-transpose=(alpha+alpha')I3.

The left matrix has rank at most two. A nonzero scalar identity has rank three,
so alpha=alpha' and the two rank-one matrices are equal. Over F2 their nonzero
column and row vectors are unique, giving u=u' and v=v'. Over a general field
this gives uniqueness of the two projective parameters for a projective point;
rescaling the representatives only rescales X.

For fixed nonzero u the map v to X(u,v) is linear and injective, so its image
has dimension three. The same is true with v fixed. For nonproportional u,u',
the preceding rank argument shows that the two fixed-u spaces intersect only
at zero; the fixed-v argument is identical. If a nonzero X lies in the fixed-u
and fixed-v spaces, that argument instead gives u a-transpose=b v-transpose.
Thus b=lambda u and a=lambda v, and X=lambda x(u,v). Their intersection is
exactly the line through x(u,v).

These intersection assertions hold for the two displayed families over any
characteristic-two field. Exhaustiveness of the fourteen three-spaces is
proved here only for F2 by the frozen actual capacity enumeration. No assertion
is made that these are all analogous spaces over an algebraic closure.

## Replay and formal scope

[verify.py](verify.py) rebuilds all 512 trace-tensor entries and all 255 nonzero
contraction ranks, checks the 49 parameter points, matches all fourteen actual
spaces, and checks every pair and point membership. It calls no solver and
changes no earlier frozen data. Replay passed in 0.064548 seconds.
Data hash is
`06e115048651a9b04c188fa794b702d9b8a1d7d7432caf20064f2b9e6885f53b`;
verifier hash is
`452a627e44b705946038d8876c4fad843a0cc03eff8893b9068c86600de18053`.
The report is [verification.json](verification.json).

This supplies a short geometric explanation for the binary capacity and
intersection obstructions. It does not exclude a global decomposition or lift
the certified ordinary interval beyond 18–19. Formal semantics and any
production use remain pending Agents3 and1.
