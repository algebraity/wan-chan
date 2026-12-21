# Excluding selected point weights seven and eight in SEM12

This packet targets an ordinary at-most-eighteen-term decomposition of the
actual `sl3(F2)` tensor. At any SEM input `x`, suppose a selected family
has exactly twelve factors live on `W=ker M_x`. Under the analytically
proved universal no-FLAG-five/all-FLAG-live-fourteen conclusions, its point
weight at `x` cannot be seven or eight. Those FLAG conclusions still
require their final Lean composition; the dependency is explicit.

Together with the earlier upper-eight and the new own-tight-four
obstruction, this would leave only selected point weights five and six
in SEM12. The present packet does not exclude those cases, SEM13, or all
rank-eighteen decompositions. Sharp local SEM rank-twelve controls are
preserved. No global minimum-six, code catalogue, original full-factor
nonzero assumption or solver outcome is used.

## Complete first-family count cover

Normalize `x=64`, `W=[1,4,64,128]` by an actual tensor automorphism. The
selected restricted live factors are twelve nonzero four-bit covectors,
with multiplicities `n_q`, `q=1,...,15`. Set

`k=n4+n5+n6+n7+n12+n13+n14+n15`,
`m=n7+n15+n3+n9+n10`.

The same six certified rank-ten pencils used by the previous
[upper-eight proof](../semisimple_minimal12_point_upper8_18/README.md)
give `k+2m<=12`. For k seven or eight, m is at most two. The other six
odd counts `n4,n5,n6,n12,n13,n14` are each at most two, as is `n8` by the
seventh rank-ten pencil. Choose the five special counts with sum at most
two, the six bounded odd counts, and finally `n1,n2,n8,n11` with forced
remaining sum and `n8<=2`. This is a complete superset, with no
multiplicity or distinctness assumption.

There are 137,073 parameter tuples. Each has either a specific actual
point-floor failure, a specific pencil failure, a forbidden FLAG-five
weight, or is among 96 surviving count lists. The final verifier stores
one byte per canonical tuple, retaining every candidate. It reconstructs
every inequality from the actual tensor/pinned pencil certificates.

The twelve actual stabilizers of SEM64 carry these 96 lists into fourteen
orbits. Full eight-input automorphisms, their complete W-covector action,
and all source-to-representative whole-term permutations are checked.
This is actual simultaneous tensor symmetry; no arbitrary GL8 or mode
normalization is assumed.

## Full tight and near radical domains

The selected twelve-live restriction is minimal, so its opposite full
factors annihilate `x` and are nonzero. For every actual input in `W`, a
tight selected slice forces both active opposite families to annihilate
its full radical. A near-tight slice forces at least one to do so. The
packet enumerates every binary near choice and intersects the full
eight-bit allowed covector spaces. All remaining full coordinates, zero
restriction values and repeated restricted columns are retained.

A domain may be rejected only by a witnessed necessary condition: it has
no nonzero full factor; an identical-first group has allowed full span
smaller than its multiplicity (contradicting minimal-restriction
pair-product independence); or the largest possible opposite live count,
even after adding any six outside slots, violates a previously proved
pencil or radical lower bound. The
canonical bound source for every such cut is pinned and each rejection
names its exact cut. The universal FLAG radical bound used here is the
analytic fourteen-live theorem. The selected SEM radical bound for each
opposite family is thirteen by the generic radical-pair theorem; other
SEM radicals retain their inherited twelve-live bound.

If the actual target lies outside the tensor span of the allowed
arbitrary slot matrices, an explicit 196-bit dual functional rejects the
case. These checks relax rank-one membership rather than removing any
factor extension.

## Complete FLAG-six/seven line cover

For a commuting FLAG input of selected weight six, both active opposite
restrictions to its radical are positive one-dimensional lines. For
selected weight seven, at least one is such a line. Minimal SEM12 makes
all these full opposite factors annihilate `x`, so any chosen line also
annihilates `x`: there are seven nonzero possibilities. An unchosen mode
at weight seven is unrestricted. Every line/free choice is enumerated;
the two modes may not both be free at a seven trigger.

The corresponding chosen nonzero line has at least two active slots at
weight six or three at weight seven. The latter lower bounds also hold
for the unrestricted mode: the previously proved FLAG high-weight
radical floor gives at most four zero-on-radical terms among all eighteen.
Every full-domain line intersection is retained unless one of the
witnessed capacity conditions above or this activity bound excludes it.
The generic FLAG-six/seven theorem and the point/radical count premise
precede this packet, so this creates no dependency cycle.

## Full affine preimages and rank-one certificates

For each remaining pair of mode domains, replace the twelve rank-one
matrices by arbitrary matrices in their exact domain tensor products.
The full 196 actual equations give an affine preimage. The stored RREF
includes sparse XOR row certificates and unit free-coordinate identities;
the verifier checks both directions, so it parametrizes every admissible
slot matrix, not a preferred solution.

Every true rank-one slot has all two-by-two minors zero. The packet
expands those minors after the complete affine substitution and supplies
explicit XORs that yield either new linear necessary equations or the
constant one. Linear consequences are substituted with the same exact
RREF/free-coordinate coverage until a constant-one identity is reached.
This is a binary proof: squared parameters are reduced using
`lambda^2=lambda`. No extension-field implication is asserted.

No SAT/CDCL run is involved. The finite count, actual orbit and complete
line/domain covers are separate from the static algebraic leaves. The
final source/data and independent review status will be recorded after
the complete replay; until then this directory is not an admitted result.

## Frozen replay

Own full replay passes in 7.402 seconds. The complete cover has 137,073
count tuples, 96 candidates, fourteen actual orbits and 276 near
orientations: 252 capacity failures, nine direct linear separators and
fifteen complete FLAG-line covers. Their 386 surviving domain pairs have
316 explicit linear separators and seventy full-affine Boolean minor
contradictions. The count witness histogram is reconstructed, not copied
from the exploratory 1,583-code list. All 28 physical SEM normalizations
and all twelve actual stabilizer tensor identities are checked.

The capacity leaves actually use only ordinary pencil floors eight or
ten, four inherited SEM12 radical floors, the opposite thirteen-live
floor on the selected SEM radical, and five analytic FLAG14 radicals.
Special-plane/T8/regular-three-space dependencies are absent. The
selected FLAG-five eliminations use the separately proved no-FLAG-five
master. Independent review and Lean composition are pending.

- Data SHA256: `148d846a802b7c785e683ab09d4653ff95b34b6b1bcf02d49ca4c015696f321c`.
- Verifier SHA256: `5ea39dd5d17f83ff117a2492a52cc166c58b9d16e1a3492631600125bf6aa46d`.
- The complete affine and minor helper is pinned in the data dependencies.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_minimal12_point_seven_eight_obstruction18/verify.py`.

The **opposite** thirteen-live bound on the selected SEM radical is the
[radical-live pair theorem](../radical_live_pairs19/README.md): a selected
family attaining the inherited lower bound twelve forces both other
families above twelve at ordinary length at most eighteen. It is not a
universal SEM13 lower bound. The independently reviewed pair-theorem
input is pinned separately by the independent audit, in addition to the
primary emitter's inherited restriction records.

Agent4 independent review and root full mathematical/read plus primary/peer replay pass (7.044s and 16.417440s respectively). The FLAG/no-five dependency remains analytic and pending its complete Lean composition. Frozen data/source and original receipts are unchanged.
