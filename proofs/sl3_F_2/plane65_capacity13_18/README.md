# Thirteen live factors and weight eight on the plane65 centralizers

For every ordinary decomposition of the actual trace tensor of
sl3(F2) with at most eighteen terms, every factor family has at least
**thirteen live factors** on each of the eight plane65 common radical
planes. Every mode has weight at least **eight** at all their nonzero
points. This gives 24 positive live-thirteen bounds and 72 positive
point-weight-eight bounds. It does not yet prove global rank nineteen.

Zero and repeated factors are allowed. Padding with zero terms reduces
the proof to exactly eighteen slots. The required premises are the
actual rank-six contractions and common two-dimensional radicals,
the generic matrix radical-defect lemma, the different-mode
common-centralizer tight exclusion, and the checked live-twelve theorem
in [plane65_capacity12_18](../plane65_capacity12_18/README.md). The
completed Lean composition uses a direct six-column argument below,
so it does not require the separate stronger companion-weight-ten
theorem in [plane65_tight_weights18](../plane65_tight_weights18/README.md).

## Excluding a family with exactly twelve live factors

Fix a plane R and suppose A is live exactly twelve times. Its three
point weights sum to twenty-four. The no-seven theorem excludes weight
seven. If a point x had weight six, tightness at x would make the opposite
families vanish on R on those six slots. Live twelve makes their
other twelve restrictions nonzero. The common-centralizer exclusion
forbids any opposite weight-six point on R, and no-seven excludes
weight seven, so all three opposite point weights are eight and each
restricted color occurs four times. Among the
remaining six first-family R-live slots, both opposite restriction
matrices consequently have rank two. Their matrix N annihilates R on
both sides, so radical defect bounds rank(N) by 6-2-2=2. Replacing
this common-color six-slot block by rank(N) terms would express the
actual pencil using at most 6+2=8 terms, contradicting its certified
rank nine. This is the direct tight-six exclusion used in Lean. Thus
every A point weight is at least eight and the exact profile is
eight, eight, eight.

For x in R nonzero, let I_x be the eight slots on which A evaluates
to one. The actual contraction M_x has rank six and annihilates R
on both sides. Let B_x,C_x be the eight-column opposite factor
matrices and let B_R,x,C_R,x denote their restrictions to R. The
matrix radical-defect inequality gives

`6 = rank(M_x) <= 8 - rank(B_R,x) - rank(C_R,x)`.

The universal live-twelve bound makes each opposite zero-restriction
set have at most six slots. An eight-slot I_x therefore contains a
nonzero restricted B factor and a nonzero restricted C factor. Both
restriction ranks are at least one. Consequently both ranks equal
one, for every x in R nonzero.

Any two nonzero binary covectors on a two-dimensional plane share a
point on which both evaluate to one: each support has two of the three
nonzero points. It follows that any two slots in the A-live set belong
together to some I_x. On that I_x all nonzero B restrictions lie on
one line. Hence all nonzero B restrictions across the entire A-live
set lie on a single line. This line exists because B is live at least
twelve times but the complement of A-live has only six slots. Write
u for its nonzero covector and choose its unique nonzero kernel point
y in R. Every B slot active at y lies outside the A-live set, so

`6 <= weight_B(y) <= 18 - 12 = 6`.

Thus B is tight at y. The same argument for C produces a tight point
z in R. These are two tight rank-six occurrences in different modes
with the same common radical plane. The common-centralizer exclusion
forbids this, even when y=z. This contradiction excludes A-live twelve.

The previously proved live-twelve bound excludes all smaller counts.
Every mode therefore has at least thirteen live factors on R.

## Weight-eight consequence

If a family has weight six at a point of R, the tight slice lemma
makes both opposite families vanish on R on those six active slots.
Each is then live at most twelve times, contradicting the new bound.
If a family has weight seven, the near-tight slice lemma makes one
opposite family vanish on R on its seven active slots; that family
is live at most eleven times, again a contradiction. Since the actual
slice rank is six, all three point weights are therefore at least eight.

The eight planes have disjoint nonzero point sets, giving twenty-four
directions. Exact finite data identifies these as all directions of
the order-seven class denoted class27 in the floor-chain code.

## Scope and verification

The pairing of two supports in a binary two-dimensional plane is
essential. This proof is about ordinary tensor rank over F2 and does
not assert the same support result over an extension field. It uses
neither distinctness nor nonzero factors nor the global lower18 theorem.

`verify.py` checks the actual eight common radicals, point ranks, the
binary support-sharing fact, the finite rank-one consistency argument,
the complete twenty-four direction class, and the full512 coefficients
and proposed bounds on every available genuine19-term control. The
larger-length controls do not substitute for the universal argument.

The global certified interval remains18–19. The complete actual
composition is checked in [Main.lean](../../../lean/sl3_F_2/plane65_capacity13_18/Main.lean),
with the semantic audit and exact inherited axiom accounting in
[its README](../../../lean/sl3_F_2/plane65_capacity13_18/README.md). The
at-most-eighteen statements are `Rec.plane65_live_thirteen_le18` and
`Rec.plane65_weight_eight_le18`; zero padding preserves all counts.
Agent1 admitted the fully checked solver packet at
2026-10-13 22:23:20.521177 UTC, as recorded in the
[admission report](../../../results/sl3_F_2/plane13_capacity18/REPORT.md).
This local theorem does not resolve the remaining rank18 case.

`lean_support_schema.json` is an additional compact formalization aid.
It gives the three nonzero binary covector support/kernel tables, all
nine shared-support witnesses and pair determinants, the finite rank
choices in the five-column and eight-column arguments, and all twelve
two-mode near-choice cases proving coverage of the three zero-set
disjointness pairs. It also lists the eleven-live profiles used by the
precursor proof. These tables express finite identities; they do not
replace any universal cardinality or matrix-rank argument.
