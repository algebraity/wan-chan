# The twelve inside selected factors span at least seven full dimensions

Let an ordinary decomposition of actual `sl3(F2)` have at most eighteen
terms. Fix a rank-four semisimple input `x`, set `W=ker(M_x)`, and suppose
exactly twelve selected factors `B` are live on `W`. Let `J` be these
twelve slots and `I` the complementary slots, padded to six if necessary.
Then the **full eight-coordinate selected columns** `B_J` have rank at
least seven. If their rank is seven, let `v!=0` generate their common
input kernel. Then:

* `v` is an actual rank-four input outside `W`;
* `wt_B(v)=4`;
* `dim(W intersect ker(M_v))=2`;
* both full opposite six-column spans are exactly
  `Ann(W)+Ann(ker(M_v))`, of dimension six.

For the canonical semisimple input `x=64` and basis `W=[1,4,64,128]`,
the possible generator inputs are precisely contained in this twelve-input
list:

* FLAG: `[2,8,10,16,32,48]`;
* SEM: `[66,72,74,80,96,112]`.

The list is a necessary candidate cover, not a claim that every candidate
has a full eighteen-term realization. Rank eight is also allowed. All
twenty-eight semisimple directions are handled literally in the data;
there is no unproved simultaneous coordinate normalization.

The theorem requires no near-five trigger, no-FLAG-five result, global
minimum-six code assumption, factor distinctness, or nonzero factor
ansatz. In particular it does not depend on the new SEM selected-weight
upper-eight proof. It is a constraint on a full completion, not on every
local rank-twelve restriction algorithm with arbitrary first-factor
extensions.

## Minimality and the two input kernels

The existing ordinary rank lower bound for the SEM one-mode restriction
is twelve. Its twelve live displayed terms are minimal, so every relevant
pair-product family is linearly independent. Contracting either opposite
mode at `x` therefore gives

`A_j(x)=C_j(x)=0` for all `j in J`.

Define the common input kernel of the full selected inside columns by

`K={v : B_j(v)=0 for every j in J}`.

This is distinct from a column-relation kernel. We have `K intersect W=0`:
if a nonzero `w in W` were in `K`, every selected factor would vanish at
`w` (inside factors by `K`, outside factors by definition of `I`), making
the actual slice `M_w` zero. All nonzero actual slices instead have rank
four or six.

## A two-dimensional kernel would give an impossible Cartan support

Suppose `K` contained a two-dimensional subspace `U`. On each of its
three nonzero inputs, only the six outside selected factors can be active.
Every point weight is at least its matrix-slice rank, hence at least four.
Their three weights consequently sum to at least twelve. A nonzero binary
linear functional on `U` is one on exactly two of the three nonzero
inputs; each of the six outside selected factors contributes at most two
to this sum. Thus the sum is at most twelve.

Equality forces all three point weights to be exactly four and every one
of the six outside selected restrictions to `U` nonzero. All three actual
slices have rank four, their active supports are tight, and the selected
pencil has only six live terms.

The complete actual rank-four pencil table has 126 planes. Ninety-eight
have existing certified rank at least eight, so cannot be this plane.
The other twenty-eight have certified rank six and are commuting SEM
Cartan planes. Their commutation is directly checked by matrix
multiplication. Thus `U` is abelian, and for each nonzero `u in U`,

`U subset ker(M_u)`.

Tightness of its four-term selected slice forces the corresponding full
opposite factors to annihilate `ker(M_u)`, hence `U`. Every outside slot
is active on some nonzero `u in U`, so **all** outside opposite factors
annihilate `U`.

Now contract the first mode at `x`. All inside terms vanish because
`A_J(x)=0`; every remaining third factor annihilates `U`. Therefore
`tau(x,V,U)=0`, so `U subset W`. This contradicts `U subset K` and
`K intersect W=0`. We conclude `dim K<=1`, equivalently
`rank(full B_J)>=7`.

Only the binary two-dimensional count and the literal actual pencil
classification are used in this step. No Hamming or code-catalogue
theorem is assumed.

## The possible one-dimensional kernel

Suppose `K=span(v)` with `v!=0`. Necessarily `v notin W` and
`wt_B(v)<=6`. If `M_v` had rank six, its selected slice would use all six
outside slots tightly. Each outside third factor would annihilate `v`,
since `v` lies in its own contraction radical. The previous contraction
at `x` would then give `M_x(V,v)=0`, contradicting `v notin W`. Hence
`rank(M_v)=4` and `wt_B(v)` is four, five or six.

For every actual rank-four input outside a SEM radical `W`, the two
four-dimensional radicals intersect in dimension one or two. There are
thirty-nine such rank-four inputs for each SEM direction: twenty-seven
with intersection dimension one and twelve with dimension two. The data
checks all 1,092 pairs directly.

If `wt_B(v)=5`, the near-tight rank-four slice theorem says one opposite
family annihilates `ker(M_v)` on the five active slots. All those slots
are in `I`; only the sixth outside slot can contribute to `M_x` after
restriction in that opposite mode to `ker(M_v)`. Thus this restricted
matrix would have rank at most one. Its actual rank is

`4-dim(W intersect ker(M_v)) >=2`,

a contradiction. Either opposite near orientation is covered, using
symmetry for the corresponding matrix side.

If `wt_B(v)=6`, all six outside slots occur in the rank-four matrix
factorization `M_v=A_I C_I^T`. Both full outside opposite column spans
contain the four-dimensional `Ann(W)`, since the slices at `x` are
supported there. Each also has a column evaluating nontrivially at `x`,
because the corresponding point weight is at least four and the inside
point evaluations are zero. Thus both full outside ranks are at least
five. Sylvester's inequality forces their sum at most `6+4=10`, so both
equal five. They also contain `Ann(ker(M_v))`. That would place

`Ann(W)+Ann(ker(M_v))`

in a five-dimensional span, but its dimension is
`8-dim(W intersect ker(M_v)) >=6`, a contradiction.

Therefore `wt_B(v)=4`. Its four active outside columns span
`Ann(ker(M_v))` tightly in both opposite modes. Adding the other two
outside columns gives at most six dimensions. Since the outside spans
also contain `Ann(W)`,

`8-dim(W intersect ker(M_v)) <=6`.

The actual intersection table then forces dimension exactly two. The sum
of the two annihilator spaces has dimension six, so both outside spans
equal that sum. This gives the twelve-input necessary cover stated above.

## Verification and scope

[data.json](data.json) preserves all 126 actual rank-four pencil records
with their inherited bound and witness identifiers. It also lists every
SEM radical, all thirty-nine outside rank-four inputs and intersection
dimensions, and the twelve surviving generator candidates. The verifier
uses direct three-by-three multiplication to reconstruct all 255 actual
slices, checks all pencils and Cartan commutators, and checks every
listed intersection and restricted matrix rank.

```sh
PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_minimal12_inside_full_rank18/verify.py
```

The finite ordinary pencil rank bounds and the minimal-restriction and
near-tight theorems are inherited dependencies. Own replay passed in
1.555 seconds; independent replay passed in 1.512 seconds, as recorded in
[INDEPENDENT_REVIEW.md](INDEPENDENT_REVIEW.md). Lean composition is pending.
No full SEM12 exclusion, no eighteen-term algorithm, and no global
rank-nineteen claim is made.
