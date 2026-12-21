# Plane65 needs twelve live factors in every mode at length eighteen

For every ordinary decomposition of the actual sl3(F2) trace tensor
with at most eighteen terms, every mode has at least **twelve live
factors** on each of the eight plane65 common centralizer planes.
Zero and repeated factors are allowed. This yields24 positive
threshold-twelve clauses; it does not alone prove global rank19.

Premises are the established actual point ranks/common radicals, the
tight and near-tight slice lemmas, the common-centralizer cross-mode
tight-pair exclusion, the eleven-live theorem
`../plane65_capacity11_19/README.md`, and the existing certified plane65
restricted tensor-rank lower bound nine. A generic matrix radical-defect
lemma is proved in `../plane65_radical_defect19/README.md`. All new
composition and this stronger theorem remain pending Lean verification.

For r<18, padding a decomposition with zero terms preserves every live
count and all the premises. We may therefore use exactly eighteen slots
throughout. Write Z_A,Z_B,Z_C for the slots where the corresponding
factor restriction to R is zero. A family live eleven times has exactly
seven such slots.

## First case: live eleven without a tight rank-six point

Suppose A-live=11 and none of its three point weights is six. Their
sum is22 by the binary plane identity. The rank-six floors force the
profile7,7,8. Let x,y be its two weight-seven directions. Near-tightness
chooses B or C to annihilate R on every A-active slot at each direction.
If both choices were the same family, that family would vanish on the
union of the active groups, which is the eleven-slot A-live set. Its
live count would be at most seven, contradicting the universal lower11.
Thus the two choices are opposite. Each opposite family vanishes on
seven slots, so its live count is at most11 and hence exactly11.

Across all point/mode positions there is at most one weight-six
occurrence, by the common-centralizer theorem. Therefore at least one
of B,C also has no weight-six point. It too has the profile7,7,8. We
have obtained three eleven-live families, at least two of which have
two near-tight directions.

For any near A direction whose chosen family is B, its seven-slot
active group equals Z_B: near-tightness gives containment and both
sets have size seven. Since this active group is disjoint from Z_A,
Z_A and Z_B are disjoint. A's other near direction similarly proves
Z_A and Z_C disjoint. The second family with two near directions proves
the remaining pair of zero sets disjoint. The three seven-slot zero
sets would then be pairwise disjoint inside eighteen slots, requiring
at least21 slots. This contradiction excludes the profile7,7,8.

## Second case: live eleven with a tight rank-six point

Now suppose A-live=11 has a weight-six direction x. Tight uniqueness
excludes another six. The two other point weights have sum16 and are
at least seven. A weight-seven direction y would select B or C, by
near-tightness, to vanish on its active group. Tightness at x makes
both opposite families vanish on its active group. The selected family
therefore vanishes on the union, the eleven-slot A-live set, and is
live at most seven times, contradicting lower11. Hence the exact
profile is6,8,8.

Neither B nor C can be live eleven times: the preceding case excluded
the7,7,8 profile, while a profile containing six would violate the
cross-mode common-centralizer exclusion with A's tight direction.
Thus B-live,C-live≥12. Tightness at x makes both vanish on R at its
six-slot group G, so their live counts are at most18−6=12. Both equal
twelve, and their restrictions are nonzero on **every slot outside G**.

Let H be the remaining five A-live slots. All A restrictions on H
equal the same nonzero covector annihilating x. At an independent y
that covector has value one. Put N=Σ_{t∈H} b_t c_t^T. As in the
radical-defect package, N annihilates R on both sides: it is the actual
contraction M_y minus the G contribution, whose factors both vanish
on R.

Replacing H's common-covector terms by a matrix-rank decomposition of
N gives a restricted-pencil algorithm of length at most6+rank(N).
The certified pencil rank nine therefore forces rank(N)≥3.

Write B_H,C_H for the five-column matrices and B_R,C_R for their
restrictions to R. All five columns of each restriction are nonzero,
so both restriction ranks are at least one. The generic matrix
radical-defect lemma gives

`rank(N) ≤ 5 − rank(B_R) − rank(C_R)`.

If either restriction rank were two, this upper bound would be at most
two. Hence both restriction ranks equal one. Over F2, all five nonzero
restricted columns of B_H must therefore equal one fixed u≠0, and all
five restricted columns of C_H one fixed v≠0. Restricting N on both
sides then gives

`N|_(R,R) = Σ_(five slots) u v^T = u v^T ≠0`.

This contradicts the previously established radical annihilation of N.
Thus the6,8,8 profile is impossible as well.

Both possible eleven-live cases have been excluded, proving every
mode live at least twelve on plane65 at length at most eighteen.

## Scope and formalization

The near-choice case uses finite binary evaluation identities and slot
cardinalities. The second case additionally uses the rank-nine pencil
premise, the generic radical-defect rank inequality, and the fact that
an odd number of equal nonzero binary outer products cannot cancel.
It needs neither global minimality nor nonzero or distinct factors.
The argument is specific to F2; neither the code support reasoning nor
the rank-one restriction parity can be transferred to extension fields.

`verify.py` checks the actual eight planes, all possible eleven-live
weight profiles, the finite zero-set equality/disjointness logic, the
rank-one odd-column obstruction, the generic matrix lemma's existing
finite controls, and all24 proposed live bounds on six genuine19
decompositions with full512 coefficient verification. Those19-term
controls happen to satisfy the conclusion, but the theorem asserted
here is only for length at most eighteen.

The proof, finite data and generic lemma must receive matching Lean
formalization before this packet is admitted. The certified global
interval remains18–19; no global lower19 is claimed here.
