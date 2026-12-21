`Sl3Rank.Sl3.FlagLine.flag_impossible` in [Main.lean](Main.lean) proves the full
ordinary FLAG profile `(5,7,5)` impossible for every actual binary tau
decomposition with at most eighteen terms and every input in the twenty-one
`flagsL`. Zero and repeated factors are allowed.

The theorem has exactly the three standard axioms and the inherited certified
FLAG restriction rank-thirteen premise. It adds no native premise. The generic
compression and rank-five common-factor obstruction have only the three
standard axioms. The complete arbitrary-weight line-block assertion in the
mathematical README is broader than this public theorem; this verification
specifically closes weight seven and proves the more explicit line-plus-plane
helper `line_plane_impossible`.

The proof uses the same actual near-five normal form as the short weight-six
proof. `Normal` retains all thirteen middle-live slots, their seven active
slots, and the remaining six slots. `BSpan` proves the remaining middle
restrictions span three coordinates using actual pairwise Alt3 containment.
No factor restriction on a remaining opposite factor is imposed.

The inherited active defect and support theorem shows that at weight seven
one opposite active restriction has rank one, and the other has rank at most
two. `ActivePlane` chooses its nonzero line alpha and an annihilator for the
other restriction. `PlaneCover` gives an explicit independent pair beta,gamma
spanning that annihilator plane, with all seven binary cases checked in the
kernel. It may extend a smaller active span to a plane; both aggregate middle
coefficients are allowed to vanish.

`PlaneAugmented` proves a coefficient identity for each actual full-mode
projection: aggregate all active products into the two formal products
`alpha⊗beta` and `alpha⊗gamma`, and retain all six remaining products. The
resulting eight-term pair representation contains the actual Alt3 slice space.
The actual U-cube is zero. Its middle restrictions have rank three because
they retain the six remaining middle factors. The standard kernel/rank
inequality therefore gives augmented AC span at most five; the actual Alt3
floor gives at least five.

A rank-five rank-one-spanned superspace of Alt3 cannot contain two nonzero
supplied products with a common left factor and distinct right factors.
`RankFiveLine` proves this from the already frozen complete P5 classifier,
using a small kernel check of fixed-left uniqueness in its seven six-point
spaces. Applying it to the two added products yields beta=gamma, contradicting
their independence. The argument remains valid when either aggregate middle
coefficient is zero: the zero-cube rank inequality still applies to the entire
supplied AC family. `CanonicalLine` instantiates these facts from the same D.
`Seven` treats either possible line orientation, and `Main` uses actual
conjugations to cover all FLAG inputs and the near-five length equality to
handle r≤18.

[verification.json](verification.json) pins the twelve sources for this result.
[The fresh-source reproducer](../../../code/sl3_F_2/verify_flag_seven_line_block18_lean.py)
checks these hashes and the frozen P5 hashes, recompiles every new source into
an isolated package overlay, and checks an explicit actual theorem alias and
the standard-axiom generic compression alias.

This is a full-completion local obstruction and a dependency of the pending
no-FLAG-five composition. It does not increase the intrinsic FLAG restriction
rank or change the global certified interval 18–19. Production metadata and
retained solver processes are untouched.
