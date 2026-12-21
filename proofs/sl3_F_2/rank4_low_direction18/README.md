# Every mode of an eighteen-term decomposition has a rank-four low direction

The new necessary condition is:

    For EACH factor family f of an actual ordinary at-most-eighteen-term
    sl3(F2) decomposition, there exists a physical rank-four input x
    with weight_f(x)<=6.

The global rank interval remains18–19. This theorem does not rule out weight
four, five or six on rank-four directions and does not prove rank nineteen.
It is an analytic composition awaiting the complete matching Lean proof chain;
no production clause is admitted by this package.

## Full proof and dependencies

The independently verified unconditional tensor-rank lower bound eighteen
makes an at-most-eighteen-term decomposition have exactly eighteen nonzero
rank-one terms. If any factor were zero, deleting that term would give an
at-most-seventeen-term expression, a contradiction. This is the already
admitted `minimal_factors18` result. Tensor conciseness makes the binary
factor evaluation code injective of dimension eight: a nonzero input
annihilating all factor forms would give a zero actual contraction, whereas
every nonzero actual matrix contraction has rank four or six.

Fix a factor family f and suppose for contradiction that its weight is at
least seven at ALL forty-nine physical rank-four directions. At the other
nonzero directions the matrix rank floor is six. Thus its injective,
full-support length-eighteen binary evaluation code has minimum six.

This code has no six-triple. A triple of inputs x,y,x+y of weight six would
consist entirely of physical rank-six inputs, because the rank-four weights
are assumed at least seven. Their input plane is nine-live by the binary
identity that its three weights sum to twice its live count. The complete
intrinsic pencil table bounds every rank-six-only pencil by ten except the
eight plane65 planes; on those the admitted point weight-eight bound excludes
all sixes. Hence this triple is impossible. The exact physical argument is in
[triangle_free_min6_residual18](../triangle_free_min6_residual18/README.md).

The complete self-contained residual/lift/equivalence proof gives only two
possible codes for an injective full-support binary[18,8,>=6] code with no
six-triple. Its finite lift cover has336 records, explicitly equivalent to
two canonical classes with nineteen and twenty weight-six words. See
[triangle_free_min6_lifts18](../triangle_free_min6_lifts18/README.md) and
[triangle_free_min6_equivalence18](../triangle_free_min6_equivalence18/README.md).
No claimed completeness of an external918-code catalogue is used.

Both canonical classes are now excluded intrinsically:

* [code19_tight_domain_obstruction18](../code19_tight_domain_obstruction18/README.md)
  forces fixed two-dimensional opposite slot domains, reduces alternating
  symmetry to two switch assignments and gives a rank-two contraction.
* [code20_tight_domain_obstruction18](../code20_tight_domain_obstruction18/README.md)
  additionally handles two four-dimensional exceptional domains through
  polarization and196 complete diagonal cases. It gives the same rank-two
  contraction contradiction.

The obstructions use only alternating tensor symmetry, actual contraction
rank at least four and tightness of every selected weight-six contraction.
All such contractions are rank six in the assumed branch. They exclude every
physical GL8 identification; no placement search or negative CDCL result is
needed. Thus both possible factor codes contradict the actual tensor. This
contradicts the assumption that all rank-four weights were at least seven.
There is some rank-four direction with weight at most six, as asserted.

The tensor is symmetric, so the same argument applies separately to all
three factor families. It does not assert that one shared physical input
works for all three modes.

## A possible positive-cardinality encoding

For one padded eighteen-slot family and each of the forty-nine physical
rank-four inputs x, let

    inactive_f(x) = #{ t : f_t(x)=0 }.

Weight_f(x)<=6 is equivalent to inactive_f(x)>=12. The proved condition is
therefore the single positive disjunction per mode

    OR_(x rank4) threshold12(inactive_f(x)).

There are three final clauses, each with forty-nine positive threshold
outputs. One-direction cardinality circuits suffice because a true output
implies its threshold, and intended prefix-threshold values extend any
actual family obeying one of the disjuncts. No negative threshold equivalence
is assumed. Agent1 owns the frozen circuit emission/admission and Agent3 the
exact CNF model; this text does not authorize an unverified packet.

The finite direction ordering and immutable dependency hashes are frozen in
`data.json`. The completed independent analytic reviews are attached to both
intrinsic code obstructions. The full classification/formal composition still
must be discharged before this necessary condition becomes an admitted
universal search constraint.
