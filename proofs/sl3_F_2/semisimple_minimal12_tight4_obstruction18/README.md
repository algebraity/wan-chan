# A minimal SEM12 family cannot be tight at its own rank-four point

For every ordinary decomposition of the actual `sl3(F2)` trace tensor
with at most eighteen summands, every semisimple rank-four input `x`
satisfies

`own family live on W_x >=13 OR own point weight at x >=5`.

Equivalently, **a selected family cannot have both exactly twelve slots
live on `W_x=ker M_x` and point weight four at `x`**. The inherited
one-mode SEM lower bound is twelve and the actual point lower bound is
four, so these formulations agree. The other two families already have
a strict thirteen-live bound when the selected point is tight, by the
previous generic strict-tight theorem. Thus a weight-four SEM point now
forces all three families to have at least thirteen radical-live terms.

This is an actual global completion obstruction in this specific branch.
It does not exclude SEM12 point weights five, six, seven or eight, or
SEM13, and it does not change the current global interval eighteen to
nineteen. It uses no minimum-six code premise, no no-FLAG-five theorem,
no global nonzero-factor assumption, and no solver outcome. Genuine
local ordinary rank-twelve restrictions remain valid; it is their full
eighteen-term completion in this branch that is excluded.

## Reduction to six genuine local cores

Apply the full [tight-point six-core cover](../semisimple_minimal12_tight4_restriction_cover18/README.md).
Its ordinary-decomposition proof, complete actual automorphism/frame
coverage, stacked rank-minor witnesses, full P5 projected pattern cover
and exact factor lifts leave six explicitly stored local restrictions.
The normalized input is `x=64`, with

`W=[1,4,64,128]`, `Ann(W)=[2,8,16,32]`.

Write `J` for the twelve selected radical-live slots and `I` for the at
most six complementary slots. In a fixed normalized core all twelve
full opposite covector pairs `(A_j,C_j)` are known, whereas every
selected `B_j` keeps all four unrestricted full extension coordinates.
The optional exchange of the opposite modes in the core cover is harmless:
the following argument enumerates every ordered pair of opposite spaces.

The six-core reduction is a separate finite prerequisite, not an
assumption of a preferred local algorithm. Its six controls each satisfy
all 256 actual coefficients of `tau(W,V,V)`.

## Both outside full spans contain Ann(W)

The twelve live terms express a rank-at-least-twelve one-mode restriction
with exactly twelve terms. Its pair-product independence forces

`A_j(x)=C_j(x)=0 for every j in J`.

Contract the full decomposition in the `C` mode at `x`. Only slots in `I`
remain, and the column image of the actual rank-four matrix `M_x` is
`Ann(W)`. It follows that

`Ann(W) subset span{A_i : i in I}`.

The contraction in the `A` mode gives the same inclusion for the full
`C_i` span. These are full covector spans, not restrictions. There are at
most six outside slots, so each span has dimension at most six. Therefore
its image in `V*/Ann(W)`, naturally the four-dimensional `W*`, has
dimension at most two.

Neither image annihilates `x`: the corresponding actual point slice has
rank four and hence at least four active slots, all of them outside.
Enlarge an image of dimension one to a two-plane if necessary. Thus every
outside `A_i` belongs to

`D_A=Ann(W) + lift(P_A)`,

for a two-dimensional binary subspace `P_A` of `W*` not contained in
`ann(x)`. The analogous statement holds for every `C_i`, with some `P_C`.
There are exactly `35-7=28` choices for each plane. The enumeration retains
all of them. Factors may be zero, columns may repeat, the actual outside
span may have dimension five, and fewer than six slots may be present.
Enlarging to dimension six preserves all those possibilities.

## A full affine relaxation and explicit separating rows

For one of the six cores define the twelve-dimensional matrix space

`E=span{A_j tensor C_j : j in J}`.

For **every** actual selected-mode input `z`, a purported full completion
would imply

`M_z=sum_J B_j(z) A_j tensor C_j + sum_I B_i(z) A_i tensor C_i`

and consequently

`M_z in E + (D_A tensor D_C)`.

This inclusion allows completely arbitrary coefficients for the twelve
inside pair products, retaining all selected-factor lifts. It also
relaxes the outside summands to arbitrary matrices in the full
36-dimensional product space `D_A tensor D_C`; it does not fix an
outside basis, frame, point support, kernel, nonzero factor or product
parametrization. It therefore contains every six-term outside completion.

For each of the six cores and each of the `28^2` ordered plane pairs,
`data.json` gives a 64-bit matrix functional `h` and one of the four
actual inputs `z in [2,8,16,32]` such that

- `h(A_j tensor C_j)=0` for all twelve inside terms;
- `h(a tensor c)=0` for all 36 products of the specified bases of
  `D_A,D_C`;
- `h(M_z)=1` for the actual tensor.

This directly contradicts the required inclusion. The full complete
cover has **4704 static separating rows**. No rank-negative decision,
Gaussian-elimination implementation or coefficient solver is trusted in
the final negative check: the verifier simply evaluates each supplied
functional on all 48 generators and on its target. It also checks that
all actual `W` slices lie in the core space and therefore are annihilated
by the same rows; the local positive controls are preserved.

## Complete actual scope and verification

Every semisimple rank-four input is covered by the actual 28-point
normalization in the pinned six-core prerequisite. Simultaneous tensor
automorphisms transport both full covectors and all target coefficients;
whole-term permutations do not alter the matrix-space inclusion. Thus
the canonical finite obstruction proves the stated theorem at all 28
actual inputs and in all three selected modes, by symmetry.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_minimal12_tight4_obstruction18/verify.py`.

The verifier reconstructs all 35 two-planes of `F2^4`, the exact 28-plane
subset, every six-core record, all 4704 ordered cases, all genuine local
coefficients and every literal separator evaluation. It hashes the full
six-core prerequisite. Independent review passes; see [INDEPENDENT_REVIEW.md](INDEPENDENT_REVIEW.md).
Formalization and parent replay remain pending; no production constraint is admitted by this package.
