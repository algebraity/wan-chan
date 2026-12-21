# Complete semisimple weight-five frame partition

Every ordinary eighteen-term decomposition of the actual sl3(F2) trace
tensor having a weight-five family at a semisimple rank-four point has
one of the finite frame configurations recorded here. There are **525**
retained configurations for a selected thirteen-live centralizer family
and **798** retained frame/support configurations for a selected
twelve-live family. A second weight-five family in the thirteen-live
branch has either exactly the same support or disjoint support.

This is a structural cover and an exact linear parameterization. It is
not an exclusion or a solver result. Generic coverage, finite transport
and encoder composition require Lean verification before any subsequent
refutations can imply a universal bound. The ordinary tensor interval
remains 18–19. No assertion over an extension field is made.

## Premises and notation

The premises are the existing certified ordinary rank lower bound18,
the certified semisimple centralizer restricted rank12, actual trace
tensor symmetry/alternation, and the tight/near radical lemmas. The rank18
premise makes an eighteen-term decomposition minimal and forces every
factor of every term to be nonzero: a zero factor would remove one term
and contradict rank at least18. This nonzero-factor premise is used in
the finite frame enumeration. Zero first columns must be included if
this premise is omitted.

Let x be a semisimple rank-four point, W=ker M_x, and let A have weight
five at x, with active set G. Near-tightness selects one opposite family
B that vanishes on W throughout G. Symmetry allows the selected B family
to become the first tensor mode. The other thirteen slots are denoted L.
The selected B family has at least12 live factors on W by the certified
restricted rank and at most13 by the five vanishing slots. Thus there
are precisely two branches, B-live12 and B-live13. No thirteen-term
minimality is assumed.

Actual tensor automorphisms transport x to `H1`, coordinate value64. Here
the annihilator of W is the four-dimensional covector space

`ann(W) = span(2,8,16,32)`.

The tensor is reconstructed directly from packed3×3 commutators and
trace in the verifier. The twelve retained H1 stabilizers preserve all
512 tensor coefficients, fix H1, preserve the annihilator and form a
group. The twenty-eight semisimple point transports are also checked
against all512 coefficients and the actual idempotent-point list.

## Thirteen live: unique frame relation and pair-span dichotomy

In this branch B's zero-on-W set is exactly G. Write P_s=B_s for s in G.
All P_s are nonzero in ann(W). The contraction at A(x) has rank four,
so the five-column P matrix has rank four. It has a unique nonzero
kernel vector u. Its relation weight is one of2,3,4,5; weight1 would
give a zero P column and is excluded by the rank18 premise.

Choose a particular C0 with

`Σ_s P_s C0_s^T = M_x`,

and with all C0_s in ann(W). The finite packet solves this equation
using four independent P columns and records every C0. It follows that
every opposite C family on G giving the required contraction has exactly
the form

`C_s = C0_s + u_s gamma`,

for one arbitrary eight-coordinate covector gamma. There is no condition
that gamma annihilate x. Since C0_s(x)=0, write epsilon=gamma(x). The
C(x) support inside G is exactly the support of epsilon*u.

On the live thirteen slots A_t(x)=0 by the definition of G. Put
`z_t=C_t(x)`. The restricted tensor vanishes when the C argument is x,
so

`Σ_(t in L) z_t (B_t|W) ⊗ A_t = 0`.

The span of these thirteen pair columns has dimension at least12. Indeed,
if a pair-span has dimension d, selecting d independent original pair
columns and absorbing all dependent pair columns into their third
factors gives a decomposition with at most d simple tensors. Restricted
rank at least12 therefore gives d>=12. Here d<=13, so d is12 or13.

If d=13 then z=0. If d=12 there is one nonzero relation v, and z is either
zero or v. In the latter case z has weight at least2: every pair column
is nonzero because B is live on W and A_t is a nonzero global covector.
This conclusion handles exactly the possible redundant pair column
which prevents the flag minimal13 argument from applying.

## A support obstruction for a second small family

Still assume B-live13. A C-active tight-four slice would make both
opposite A and B families vanish on W on its four active slots. B's
zero-on-W set is G, so every such slot would lie in G. But A(x)=1 on G,
whereas A vanishing on W implies A(x)=0 because x lies in W. This is a
contradiction. Therefore C has weight at least five.

If C has weight five, near-tightness selects either A or B to vanish on
W throughout its active set H. In the A alternative, H is disjoint from
G, since A(x)=0 on every such slot. In the B alternative, H is contained
in G and therefore equals G. Consequently

`C weight5 => support_C(x)=G or support_C(x)∩G=empty`.

Combining this with the gamma/z parameterization gives the complete
small-support alternatives:

* `z=0` forces epsilon=1, u=ones and C's support exactly G. In particular,
  pair-span dimension13 forces this same-support five-frame case.
* C's support disjoint from G and its weight five means epsilon=0 and
  z has weight five. Its pair-span dimension is exactly12.
* If epsilon=1 and z is nonzero, C has weight at least six, so
  `weight(z) >= 6-weight(u)` as well as `weight(z)>=2`.
* If epsilon=0, z is nonzero and has weight at least five.

For relation weights2,3,4, all actual decompositions in this branch
necessarily have a dependent thirteen-column restricted pair family.
The relation-weight-five case also permits the same-support branch.
These implications are necessary structural constraints, not exclusions.

## Sharper geometry of the smallest dependent-pair cases

The disjoint C-weight-five alternative has additional exact structure.
Near-tightness for C must select A to vanish on W on its active set H:
selecting B is impossible since every H slot is in L and B is live there.
The generic matrix radical-defect inequality says

`rank(M_x) <= |H| - rank(A_H|W) - rank(B_H|W)`.

Here the left side is four, |H| is five and A_H|W is zero. B_H|W has
rank at most one and at least one, since its columns are live. Thus all
five B restrictions on H are the same nonzero covector beta on W.
The restricted C(x) zero contraction becomes `beta ⊗ Σ_H A_t=0`, so
`Σ_H A_t=0`. The restricted pair-span has only one relation, supported
on H. With beta common, its five H pair columns have exactly the same
dependencies as the five A_H columns. Consequently A_H has rank four.
The five A_H columns therefore form a projective all-ones-kernel frame
inside ann(W), rather than an arbitrary dependent family.

There is a similar reduction for C weight six whose support intersects
both G and L. Both opposite restricted active families have rank at
least one: A is x-one on the nonempty part inside G, and B is live on
the nonempty part inside L. The same inequality with six active slots
forces both restriction ranks to equal one. A's common restriction
line evaluates to one at x, so A is zero on W on every active L slot,
where A(x)=0. All active B restrictions on L are again a single nonzero
beta. If J is the active subset of L, then `Σ_J A_t=0`; its A columns
have rank exactly `|J|-1`, because the full thirteen-pair family has
only that one relation. Thus they lie in ann(W) and form:

* a rank-three four-column all-ones frame when weight(u)=2;
* a rank-two three-column all-ones frame when weight(u)=3;
* two equal nonzero columns when weight(u)=4.

The weight(u)=5 crossing case cannot have C weight six, since a
nonzero live relation has at least two active slots. Its C weight is
at least seven.

For completeness, the generic radical-defect inequality follows directly
from a factorization `M=D E^T` and evaluation restriction L to W.
`(LD)E^T=0` bounds rank(E) by `m-rank(LD)`. The equation
`D(LE)^T=0` puts an `rank(LE)`-dimensional subspace of `im(E^T)` in
`ker(D)`. Hence `rank(M)<=rank(E)-rank(LE)<=m-rank(LD)-rank(LE)`.
This proof is independent of the pending plane65 capacity bounds.

## The complete five-column finite cover

Enumerate unordered multisets of five nonzero elements of ann(W), retain
rank four, and quotient only by the twelve actual H1 tensor stabilizers
and term permutations. The kernel weights and counts are:

| Unique relation weight | Unordered multisets | Retained actual-stabilizer cases |
| --- | ---: | ---: |
| 2 | 3,360 | 280 |
| 3 | 1,680 | 154 |
| 4 | 840 | 70 |
| 5 | 168 | 21 |
| Total | 6,048 | 525 |

Repeated columns in the weight-two case are retained. Every coverage
record gives an actual stabilizer index and a five-slot permutation,
including multiplicities, taking the input multiset to its representative.
Thus the cover does not rely on a claimed canonical selection algorithm.
It does not quotient by arbitrary GL4 transformations of ann(W), which
need not preserve the actual tensor.

The weight-five/same-support subbranch has only21 frame cases. Both
opposite families are one at x on G and zero on L, and both matrix
contractions parameterize their five columns by two common shifts with
fixed x value one. It consequently has the same complete C13-plus-five
normalization as the flag fixed-P encoder, with the actual H1 restricted
tensor and H1 covector bases substituted. The restricted algorithm may
have rank13 without being minimal; this normalization does not require
minimal13 once both opposite x supports are known.

## Twelve live: complete six-column frame/support cover

Let S be B's zero-on-W set. Then S has six slots and contains G. The
twelve remaining terms form a minimal restricted decomposition, since
the certified restricted rank is12. Minimal pair-column independence
forces both opposite A and C factors on those twelve live slots to
annihilate x, by contracting the restricted tensor at x. Thus C's x
support is contained in S. It has weight at least four; weight four
would, by tightness, be disjoint from G and hence contained in the one
slot S\G, an impossibility. Its weight is five or six.

Write P_s=B_s for s in S. These six nonzero covectors lie in ann(W).
For both active contractions, the five or six selected P columns have
rank four. Contracting both opposite arguments at x gives

`Σ_(s in support_A(x) ∩ support_C(x)) P_s = 0`.

There are exactly three support types.

**C has the same five-slot support G.** The five P columns on G sum to
zero and have rank four. They form a projective five-frame; the sixth
P is any of the fifteen nonzero annihilator covectors.

**C has all six slots active.** The same projective five-frame relation
holds on G, with the sixth P again arbitrary and nonzero. Its support
profile is different and is retained as a separate query.

**C has a different five-slot support.** The four common slots H have
P sum zero and rank exactly three. Each exceptional P column lies
outside the span of P_H, because each active contraction has rank four.
The two exceptional columns may coincide. Swapping A and C interchanges
these exceptional roles and is an actual trace-tensor mode symmetry.

The finite counts are:

| Type | Input frame configurations | Retained frames | Retained frame/support cases |
| --- | ---: | ---: | ---: |
| Same five or C six: marked sixth P | 2,520 | 231 | 462 |
| Different five: four-frame plus outside pair | 3,780 | 336 | 336 |
| Total | 6,300 | 567 | 798 |

For the first type there are168 projective five-frames and fifteen sixth
columns. For the last type there are105 rank-three four-frames and eight
outside vectors; an unordered pair with repetition has36 choices. Every
coverage witness records actual stabilizer transport, permutation within
the common slot block, and any A/C swap used to order the exceptional
pair. An arbitrary initially ordered pair can first be ordered by this
same justified mode swap. Both support profiles of the first type remain
explicitly distinguished.

## Exact twenty-eight-bit opposite-factor parameterization

All798 twelve-live cases have an exact common linear form. Order the
six slots with A's active five first. Let g be A's x mask and h be C's
x mask. The recorded masks are

`g=31`, and `h=31`, `63`, or `47`

for same five, all six, or different five, respectively. The outside
pair of the different-five frame occupies slots4 and5.

The opposite C columns satisfy

`Σ_s g_s P_s C_s^T = M_x`, with `C_s(x)=h_s`.

The opposite A columns satisfy

`Σ_s h_s P_s A_s^T = M_x`, with `A_s(x)=g_s`.

Each weighted six-column P matrix has rank four and a two-dimensional
kernel. The specified x-coordinate mask is in that kernel, by the
double-contraction relation above. Choose a particular solution with
the required x coordinates. For every one of the seven coordinates
other than x, the homogeneous difference is any linear combination of
the two recorded kernel vectors. Hence each opposite family has exactly
`2*7=14` free bits, giving28 total. All particular solutions, both kernel
bases and both masks are stored in every twelve-live query record.

The verifier checks the full64 actual matrix coefficients of each
particular solution and each elementary homogeneous shift, with the
prescribed x values. Because these are linear matrix equations, these
basis checks prove every combination of the fourteen free bits works;
the kernel dimension proves every solution is represented.

A fully variable C12 restriction uses216 factor bits and48 complementary
first-factor extensions. Together with these28 opposite-factor bits, a
fixed frame would have292 semantic bits before auxiliary clauses. This
is a specification for a future exact full-tensor query; no such query
is run or certified by this packet.

For a general thirteen-live fixed frame, a complete representation can
retain the234 C13 restriction bits,52 first-factor extensions,35 bits
for the five x-one A columns,8 common-kernel gamma bits for C on G, and13
C(x) bits z on L. This totals342 bits. The28 zero-contraction equations
`Σ z_t (B_t|W)⊗A_t=0` must be enforced; z must not simply be discarded.
Every remaining actual tensor coefficient must also be encoded or
derived. This describes the unresolved dependent-pair branches and
does not assume they can use the flag's symmetric residual encoder.

## Verification and scope

Run

```sh
python proofs/sl3_F_2/semisimple_near5_frames18/verify.py
```

[`frames.json`](frames.json) records the finite cover, complete explicit
witnesses, actual geometry and linear parameterizations.
[`verification.json`](verification.json) records counts and its SHA-256.
The verifier starts no solver, makes no rank claim and stores no proof
stream. The source is the previously frozen tight-rank-four frame
packet, whose hash is retained in the new data.

The separate read-only replay
[`independent_audit.py`](independent_audit.py) checks all6,048 thirteen-live
coverage witnesses, all6,300 twelve-live witnesses and all798 complete
twenty-eight-bit parameterizations without importing the generator.
Its retained output is [`independent_audit.json`](independent_audit.json).

The stronger point-pair and plane65 live/point bounds remain compatible
with this partition. They have not supplied a contradiction to these
semisimple branches. In particular, a distance-six factor-code catalogue
still needs an exclusion of every semisimple weight-five case, not just
the21 same-support cases or the525 five-column frames in isolation.
