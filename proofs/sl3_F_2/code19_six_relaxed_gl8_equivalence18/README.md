# Six Code19 matrix-relaxation tensors are explicitly equivalent to the actual tensor

Each of the six displayed symmetric alternating tensors S is GL8-equivalent
to the actual sl3(F2) trace-bracket tensor tau. For the displayed invertible
linear map g, every coefficient satisfies

    S(x,y,z)=tau(g(x),g(y),g(z)).

This is proved by all 512 coefficient identities, not by matching contraction
rank counts or finite-geometry profiles. These tensors are genuine actual-
tensor controls for the broader matrix relaxation. No ordinary rank-one
algorithm is asserted, and no global tensor bound follows.

## Explicit maps

Coordinates use E12,E13,E21,E23,E31,E32,diag(1,1,0),diag(0,1,1), as in the
repository's actual tensor. Every source tensor is the explicit 512-bit integer
in input.json, with coefficient index64i+8j+k. The map is specified by the
eight physical images of the source coordinate basis:

| Parameter mask | Source-to-actual basis images | FLAG count among six low inputs |
|---|---|---:|
|3585327|75,178,51,185,109,237,155,59|2|
|3650877|73,152,27,65,95,197,31,57|2|
|3650863|75,70,199,93,137,25,155,43|2|
|3460074|73,167,36,172,178,250,205,57|2|
|2455265|9,115,3,254,75,15,125,105|4|
|2584935|249,242,114,75,179,126,136,169|4|

Every map has rank eight and has its explicit inverse in input/data. The
verifier checks their compositions at all 256 inputs and recomputes all
3,072 tensor coefficients by direct 3-by-3 matrix multiplication and trace.
It imports no analytic generator, classifier or proof checker.

## How the maps were recovered

The independently reconstructed rank-four set of each source tensor has 49
points and fourteen all-rank-four three-spaces. The nonzero-intersection graph
is K7,7. Its two seven-node parts give the two ruling families, and the unique
intersection points form a 7-by-7 grid.

In the actual Segre geometry, FLAG and SEM rank-four points have respectively
six and nine all-rank-four planes through them. These line-incidence counts
are intrinsic to the rank-four set and are preserved by any input isomorphism.
A linear coordinate choice on one source three-space labels the seven nodes
of the opposite ruling by the seven nonzero three-bit vectors. The degree-six
points identify each dual covector as the unique annihilator of its three
FLAG labels. This recovers the candidate 49-point Segre map. Its linear
extension is determined on eight independent rank-four points.

The first candidate in each case was invertible, matched the grid, and passed
every tensor coefficient. The positive certificate does not require a claim
that this discovery procedure exhausts all GL8 maps. Discovery code and its
output remain in scratch at
`.work/literature_recovery/recover_six_relaxed_gl8.py` and
`.work/literature_recovery/six_relaxed_gl8_recovery.json`.

## Selected factors and the precise use of these controls

The source selected factors are the frozen canonical Code19 columns. The
source rank-four weight-six set is exactly

    E={6,11,35,36,98,113}.

All other thirteen source weight-six inputs have rank-six contractions. Under
the explicit g, physical covectors are q composed with g-inverse. The data
records every transported selected first factor and every actual exceptional
point. All 27,648 source/physical first-factor word identities are checked.
The exceptional FLAG counts are two in the first four tensors and four in
the last two. Those physical labels are independently checked by squaring
their actual 3-by-3 matrices. In particular none of these six controls itself
has an all-SEM exceptional set.

These facts do not prove completeness of the six-element tensor list or rule
out any other tensor in the source relaxation. Their generation and ordinary
rank-one slot lifting are separate Agent2 proof tasks. Arbitrary slot matrices
can represent the displayed tensors even when ordinary rank-one products
cannot. The input file retains only the explicit tensors and positive maps,
with scratch provenance hashes; it does not assume preimage-kernel coverage.

## Replay, provenance and scope

[verify.py](verify.py) uses only the frozen [input.json](input.json), whose
SHA256 is
`b2657b034dbeaba92ad46db1fbda841fc219b1231751fd1e8253c89438120458`.
The six explicit tensors were read from Agent2's scratch
`six_actual_census_witness_geometry.json`, hash
`23185e2d5fdef65a694365ca995c951c247ecf0d3840ce727c9a12a89e4ebdb8`.
Any later frozen origin package can be matched to these exact tensor integers.
No earlier frozen source or data is changed, and no solver is called.

The explicit binary maps and coefficient identities also give a limited
characteristic-two extension-field equivalence for these same fixed tensors:
their invertible binary matrices remain invertible, and the multilinear
coefficient identities remain valid. This does not extend a binary list's
completeness, code classification, ordinary decomposition, or rank bound to
an algebraic closure. Formal semantics remain pending; the certified ordinary
interval is unchanged at 18–19.
