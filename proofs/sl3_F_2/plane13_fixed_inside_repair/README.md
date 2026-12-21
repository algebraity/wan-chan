# The constructed local pencil factors cannot be repaired by five outside factors

The twelve opposite-factor families stored in
`../plane65_colored_live13_query/relaxation_certificate.json` each have
thirteen fixed inside factors and five outside factors. For **each**
fixed inside family, there is no replacement of its five outside
factors preserving their R-color quotas which satisfies all actual
point and pencil floors together with the proposed regular point8 and
plane13 floors. This excludes only these twelve explicitly listed
inside families. It is not a universal rank18 exclusion or a new
global rank bound.

`certificate.json` contains twelve exact rational obstruction
certificates. Six are single-plane deficits: the thirteen fixed factors
are live only four or five or seven times on a plane whose required
live count is ten or eleven or thirteen. The remaining five factors
cannot supply the missing six live slots, even without color quotas.
The other six use only two to seven point/plane constraints each.

## Generic weighted-cover proof

Let I be the thirteen fixed raw covectors. For each constraint subspace
S_j with floor L_j, write

`d_j = L_j - #{f in I : f|S_j != 0}`.

Any repair with five additional covectors must have at least d_j of
those factors live on S_j. The allowed covectors are the128 nonzero
eight-bit covectors whose restriction to R has one of the two colors
specified by the record. The color quotas are four factors of one
color and one of the other; duplicates are permitted.

The certificate gives nonnegative rational weights lambda_j and
color bounds mu_u. It checks, for every allowed covector p,

`sum_j lambda_j * 1[p|S_j != 0] <= mu_(color(p))`.

Summing over a putative repair and using its exact color quotas q_u
gives an upper bound sum_u q_u mu_u for the weighted covered count.
The floor deficits instead give the lower bound sum_j lambda_j d_j.
Every certificate has the exact strictly positive margin

`sum_j lambda_j d_j - sum_u q_u mu_u > 0`.

This is impossible. The argument does not rely on integer-program
status or floating arithmetic. The certificate verifier uses exact
rational numbers and exhaustively checks all128 allowed covectors.

## Premises and replay

Actual contraction ranks provide the baseline point floors4 and6.
The existing numeric pencil witnesses provide their baseline live
floors. The proposed plane65 theorem provides point8 on its24
directions and live13 on its8 planes. The binary plane identity also
provides ceil((point floors sum)/2), including11 on the relevant
orbits21 and57. Every certificate bound is independently reconstructed
from these premises, and its inside deficit is recomputed from the
thirteen exact factors. The canonical pencil data and source local
models are byte-hash pinned.

`verify.py` checks all twelve rational certificates without a solver.
The seven-constraint maximum is small enough for a future kernel audit
if these particular inside families become useful case representatives.
There is currently no claim that they cover all inside decompositions.
Changing the inside factorization or the rank-three pencil algorithm
may avoid these certificates; repairing only the five outside factors
does not. All proposed plane13 premises still require their matching
formal composition, and the certified global interval remains18–19.
