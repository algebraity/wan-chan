# Thirty-two quadratic graphs cover the distinguished code20 low-word set

In the distinguished code20 four-exception branch, the sixteen retained weight-
six inputs form one quadratic graph in the forced hook six-space. For ANY
physical hook host with a checked standard hook basis, their images must be
one of EXACTLY32 explicitly described graphs. Every point of the chosen graph
must have actual full contraction rank six. This is a complete necessary
orientation filter, not a rank-nineteen conclusion or a finite host exclusion.

## Canonical graph

The preceding six-space proof fixes U with standard hook basis

    [a,b,c,d,e,z]=[4,2,40,30,100,254],
    H=a* wedge b* wedge c* + a* wedge d* wedge e*.

Its sixteen retained low inputs are exactly

    Y={a+v0 b+v1 c+v2 d+v3 e+Q(v) z:v in F2^4},
    Q(v)=v0*v1+v2*v3.

The finite table checks all16 points against the selected canonical code:
each has weight six and is outside E={1,3,29,225}. There are exactly16 such
retained words, so this is equality, not only containment. Each belongs to the
hook rank-four half A(x)=1, where A=a* is the unique functional whose nonzero
contraction-rank-four set is that half. The other point in each pair {y,y+z}
has selected weight ten. Hence Y is a transversal of the16 z-pairs of the
32-point hook rank-four affine half.

Write K=ker(A) and R=span(z). On K/R the two-form

    omega(v,w)=v0*w1+v1*w0+v2*w3+v3*w2

is nondegenerate and is the polarization of Q:
Q(v+w)=Q(v)+Q(w)+omega(v,w).

## Full hook-isomorphism coverage

Let a physical host U' have a checked standard hook basis
[a',b',c',d',e',z'] with the same two nonzero triple entries. Any input
isomorphism F:U→U' preserving the hook tensor preserves its unique radical,
so F(z)=z' over F2. It also preserves its32-point rank-four half, so preserves
the distinguished functional A. Thus it takes K to K' and induces a
symplectic linear map S on the four-dimensional quotient K/R.

Relative to the chosen target basis, for some t0 in F2^4, c0 in F2 and linear
functional phi on F2^4, the map has the form

    F(a)=a'+t0+c0 z',
    F(v)=S(v)+phi(v) z'  for v in span(b,c,d,e).

Its image graph therefore has target quotient coordinate w=t0+S(v) and
z' coordinate

    f(w)=c0+phi(S^-1(w+t0))+Q(S^-1(w+t0)).

Translation changes a quadratic form by a linear term plus a constant.
A symplectic S preserves omega, so Q(S^-1(w)) has the same polarization as
Q(w). Their difference has zero polarization and zero constant; over F2 it
is linear. Consequently

    f(w)=Q(w)+ell(w)+c

for some four-bit linear functional ell and one-bit constant c.

Conversely EVERY one of these32 graphs is realized by a hook isomorphism:
send a to a'+c z', send the four symplectic basis vectors v_i to v_i'+ell_i z',
and send z to z'. Adding multiples of the radical leaves all hook entries
unchanged. Thus the32 graphs are exactly the hook-isomorphism orbit of Y,
independently of any unenumerated physical GL8 placements or code stabilizer.

This argument uses only intrinsic hook invariants and the checked basis values.
In particular it covers translations of the quotient origin and symplectic
basis changes; no arbitrary choice of first graph point is fixed accidentally.

## Necessary physical tests

For a checked actual host basis, enumerate

    G_(ell,c)={a'+v0 b'+v1 c'+v2 d'+v3 e'
                     +(Q(v)+ell(v)+c)z':v in F2^4}

for all16 ell and both c. All16 graph points must have ACTUAL full matrix
contraction rank six, since their canonical inputs are the retained rank-six
low words. A graph failing even one point cannot be the image of the selected
code's low set. A surviving graph is a necessary geometric placement only;
there is no full rank-eighteen decomposition claim.

Before this32-graph test, one may reject a host if a z-pair in its hook rank-four
half has both actual point ranks four: no retained rank-six transversal can
choose either endpoint. That earlier pair test is weaker than the full quadratic
coverage, since arbitrary transversals are not all quadratic graphs.

## Exact replay and scope

verify.py checks the frozen hook source SHA256, all16 canonical points and their
complementary weights, all256 polarization identities, all32 graph sets and
explicit hook-preserving maps on the20 standard triple entries, and the intrinsic
ternary graph identity on560 triples of distinct points. It calls no solver.

Actual host enumeration, basis verification and point-rank results are owned
by Agent1 and independent review by Agent4. This proof supplies the mathematical
coverage for those tests; it does not assume their outcomes. Its32-set finite
binary graph enumeration does not lift unchanged to an algebraic closure.
The certified ordinary interval remains18–19, with formal composition pending.
