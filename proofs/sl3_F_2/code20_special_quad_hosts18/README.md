# Complete physical hosts and semisimple sets for the distinguished code20 quad

The remaining distinguished-four code20 branch has a complete necessary
physical cover of21 six-space hosts and42 unordered semisimple exceptional
sets, exactly two per host. Every host's distinguished sum point is a flag.
This covers only(U,E as an unordered set), not all GL8 tensor identifications,
factor choices or orientations. The cases are compatible necessary geometry;
no decomposition or global rank exclusion is asserted.

The inherited premises are an actual ordinary eighteen-term selected code20
family, the distinguished exceptional set E={1,3,29,225} as its only rank-four
low inputs, and no flag input of selected weight six. The frozen
[six-space theorem](../code20_special_quad_sixspace18/README.md) gives U dimension
six, the nonzero hook restriction, z=sum(E) of full contraction rank four,
W_z contained in U, and U maximal isotropic for M_z. All four physical E
points are semisimple and lie in one nonzero U coset with sum z.

## The complete735 initial hosts

The verifier constructs the actual3x3 trace-zero matrices and all512 tensor
coefficients directly. It checks all255 contraction ranks and obtains49
rank-four inputs, with four-dimensional radicals. For each z, the symplectic
quotient V/W_z has dimension four. Every U containing W_z corresponds to a
two-plane there. The explicit finite list of35 binary two-planes contains
exactly15 isotropic ones. Their inverse images give all735 possible six-space
hosts; every pair(z,U) is distinct and retained in the data.

The required hook has nonzero-input restricted rank census32 rank-four,
30 rank-two and1 rank-zero. Direct restricted matrices exclude98 hosts whose
census instead has56 rank-two and7 rank-zero. The remaining637 have the
required census. This filter is necessary only; the proof does not assert
that census equality alone establishes tensor equivalence to the hook.

## A retained-low transversal excludes616 hosts

In the canonical hook basis[4,2,40,30,100,254], the restricted-rank-four half
contains32 points. They form16 pairs {y,y+z}, and the sixteen retained low
inputs choose exactly one point from every pair. The verifier checks all
sixteen choices directly against the frozen code. Thus an actual physical
host must supply an actual full-rank-six point in every such pair.

For each of the637 candidates, the complete16-pair list is computed. A pair
whose two full actual contraction ranks are four cannot supply a retained
rank-six input. Explicit such pairs exclude616 hosts:420 have one bad pair,
168 have two and28 have three. Exactly21 hosts remain. Their z points are
the21 flag directions, with one host at each flag. Every restricted-rank-four
half in these hosts consists entirely of32 actual rank-six points; the
transversal condition gives no further exclusion there.

## Exactly two semisimple exceptional sets at each surviving host

Each U has three nonzero affine cosets. The four distinct exceptional points
must lie in one of them, all belong to the actual28 semisimple directions,
and sum to z. The verifier enumerates every four-subset of the semisimple
points in each coset and retains exactly two at each of the21 hosts. It also
checks each retained set is independent. In fact independence follows already:
a three-term relation would lie in the nonzero coset, and a four-term relation
would contradict its nonzero sum z. The data preserves all42 unordered sets.

For example, the host at z=1 is

    U=span(1,2,32,64,24,128).

Its two exceptional sets are {72,74,200,203} and {80,112,144,177}. Their
compatibility with this host is a geometric fact, not an actual eighteen-term
tensor algorithm. No term or selected-point permutation is used to identify
these sets or their ordered labelings.

## Replay and scope

[verify.py](verify.py) reconstructs all735 hosts independently of root's
exploratory scan, computes every local tensor and pair rank, and enumerates
all semisimple coset subsets. [data.json](data.json) contains all rejected-host
certificates and surviving sets; [verification.json](verification.json)
records the complete counts. Optional root-table comparisons check equality
of the literal subspaces rather than their possibly different chosen bases.
The verifier calls no solver and leaves frozen dependencies unchanged.

The six-space theorem supplies the generic block-rank and symplectic arguments.
The host, transversal and semisimple-set enumeration here is a binary finite
result, not a result over F2-bar. Independent review and Lean composition
remain pending. The ordinary tensor interval stays18–19.
