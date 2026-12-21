# Independent FLAG near-five profile review

**PASS, 14 October 2026.** The owned independent geometry and scalar
audit passed in 1.772000 seconds. It reconstructs actual matrices
directly and imports no analytic verifier. Frozen primary files were
unchanged; no solver query was run or repeated.

Data SHA-256:
`cddf743cd135e897bd610af81cd663e3592e7b3752138de8395f3915275d2b50`.
Reviewed analytic verifier SHA-256:
`77e2302b4ef28d9a87c626b7a542ccfc79c997246e03f38bc7eed90fed724449`.
Owned independent audit SHA-256:
`2392e64d9edbdc0b7f33f027b99e0c8da769de804447fb80dfb8c0dd7fc8b2b6`.

## Generic proof

The near-five Sylvester argument is correct. A rank-four contraction
written on five active slots has both active opposite column ranks at
least four. Sylvester gives their sum at most nine, so one is exactly
four. Its column image is the actual contraction image, because the
two spaces have the same dimension. The selected columns therefore
annihilate the actual radical `W`. Repeated or zero global factors do
not invalidate this implication.

At a 13-live mode the restriction uses thirteen terms and has the
existing lower bound thirteen. Pair products in a minimal decomposition
are independent: a pair dependence eliminates a term by absorbing its
third factor into the others. The zero contractions `T(x,W,V)` and
`T(V,W,x)` then force both opposite point supports into the at-most-five
complementary slots. The strict tight-four theorem excludes weight four
in those opposite families, while the support size excludes weights
above five. Both therefore have weight five. This also forces the
unpadded length to be eighteen and their five active sets to coincide.

A weight-five trigger produces an opposite 13-live family by the near
argument and the restriction lower bound. The previously reviewed
radical-live pair theorem excludes 13-live in the other two modes:
its threshold is `rho+2d=13+8=21`, above the term limit eighteen.
Consequently the two opposite-to-minimal-live modes each have live at
least fourteen. The minimal-live mode cannot itself have point weight
five, since its own near implication would force one of those counts
back to at most thirteen. Its point weight is at least four and at
most its own live count thirteen because `x` belongs to `W`.

Thus the zero-or-exactly-two-five statement and all displayed live and
point-weight bounds follow. The argument uses the stated existing
restriction, tight and radical-pair premises; the finite scalar replay
does not establish those tensor lemmas by itself. No global lower-eighteen
or factor minimum-distance-six premise is needed.

## Five-slot normal form

The selected minimal-live mode's five complementary columns lie in
`Ann(W)` and span it by contraction rank four. Their sum vanishes by
alternation and the shared opposite point support. A rank-four map on
five columns has one-dimensional kernel, so the sole relation is the
all-ones relation. For each `y` in `W`, contracting against the active
opposite value at `x` puts the other five evaluations in this kernel.
Their restrictions to `W` are therefore common covectors evaluating to
one at `x`. This agrees with the reviewed thirty-frame normalization;
it does not assert that a full completion exists or is impossible.

As a useful consequence of the same hypotheses, both weight-five
active full opposite column sets have rank five. A rank-four set would
have span equal to the contraction image `Ann(W)`, forcing its values
at `x` to vanish, contrary to the five active values. This consequence
uses no additional independence premise.

## Geometry and scalar checks

The independent audit reconstructs all twenty-one nonzero square-zero
rank-one matrices, their rank-four contractions, and their exact
four-dimensional radical spans. All 2,688 radical scalar entries pass,
and each actual `x` belongs to its radical. The copied rank-thirteen
restriction lower bounds agree with the pinned existing artifact;
they are used as an existing proved premise, not inferred from matrix
rank or a new finite enumeration.

The independent scalar replay uses the unpadded length from thirteen
through eighteen. It checks near-five with the actual bound `r-5` and
minimal restriction with `r-13`. There are 216,675 compatible abstract
profiles at length eighteen, agreeing with the source replay. All 675
profiles with a five trigger occur at length eighteen and have the
asserted two-mode pattern. No-five profiles have all live counts at
least fourteen. Endpoint scalar controls permit remaining point weights
four and thirteen. These are consistency checks of the generic
implications, not tensor decompositions.

## Scope

The new own-live-fourteen rule is conditional on point weight five in
a full at-most-eighteen-term decomposition. It cannot be applied to
a bare rank-thirteen restricted algorithm. The genuine centralizer
rank-thirteen control and all thirty timed-out fixed-frame completion
branches remain preserved and open. The reviewed theorem neither raises
the unconditional centralizer rank to fourteen nor excludes near five
or ordinary rank eighteen globally. Lean composition and production
admission are pending; the certified interval remains 18–19.
