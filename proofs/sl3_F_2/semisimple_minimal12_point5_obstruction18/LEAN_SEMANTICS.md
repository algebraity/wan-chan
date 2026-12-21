# Actual SEM12 point-five exclusion in Lean

The public theorem `Sl3Rank.Sl3.Sem12Point5.actual_sem_live12_own_point_ne_five`
applies to every ordinary full expression `D` for the actual binary trace
tensor, with any length `r <= 18`. If `x` is one of the rank-four directions
in `rank4` and is outside the complete FLAG list `PC.flagsL`, then an
original second-family radical-live count of twelve forces the original
second-family point weight at `x` to differ from five. No condition is
placed on individual factors being nonzero or distinct.

`actual_sem_all_modes_point5_live_ge_thirteen` gives the corresponding
completion statement in all three original families: point weight five
forces own radical-live support at least thirteen. This is a statement
about the original full decomposition in this particular point-weight
branch. The intrinsic ordinary rank of the SEM one-mode restriction
remains twelve. The full SEM12 completion exclusion is not established
by this proof alone.

## Original terms and the unknown full-column kernel

The frozen actual SEM12 extraction in the matching
`semisimple_minimal12_exclusion18` directory uses the inherited sharp
rank-twelve restriction lower bound. Applied to a live-twelve original
family, ordinary minimality and absorption force every selected original
first and third factor to vanish at the actual input `x`. All twelve
selected original slots, with their full first/third lifts and original
second restrictions, are preserved. At most six original outside slots
remain. Their second factors annihilate the entire actual radical.

`OutsideKernel.lean` defines `H` as the kernel of the matrix whose rows
are the full original outside first factors. Rank-nullity and the
at-most-six row count give `dim H >= 2`; no preferred lifts or row
normal form are chosen. For `z` in `H`, the complete original expression
for `tau(z,w,x)` is zero: outside first factors vanish at `z`, and
selected third factors vanish at `x`. Actual tensor symmetry then proves
`z` lies in `W_x`. The actual point is outside `H`, because all selected
first factors vanish there and putting the outside first factors zero
there would make the nonzero actual rank-four contraction vanish.

Lean constructs an independent pair inside this unknown `H`, takes its
physical span `U`, and proves `dim U = 2`, `U <= H <= W_x`, and `x` is
outside `U`. Thus the plane used in the proof comes from arbitrary
original full factors, rather than from a predetermined finite example.

## Exactly seven original survivors

`SevenSurvivors.lean` defines the five point-active second-family slots
`K` directly in the original index set. The actual point belongs to its
own radical, so every such slot is one of the twelve selected slots
`J`. Consequently `|J \\ K| = 7`.

The ordinary rank-four near-tight matrix theorem, applied to the actual
second-family point weight five, proves that one opposite active family
annihilates `W_x`. If this is the first family, every original outside
first factor vanishes on `U` by construction, and all five original
active first factors vanish on `U` because they annihilate `W_x`.
The restriction of the same complete original expression to `U`
therefore has rank at most seven. If the annihilating opposite family
is the third one, the proof exchanges the complete first and third
families and repeats the same argument. This is a whole-mode symmetry
of an ordinary decomposition, with all original slots retained.

## Every possible actual avoiding plane is covered

The deterministic exporter retains all 28 physical SEM centers and all
784 actual avoiding planes from the frozen analytic data. Each context
contains its complete sixteen-vector radical code list and its 28
existing actual pencil certificates. The Lean kernel checks, separately
for each context:

* actual rank-four membership and actual computed contraction rank four;
* every binary eight-coordinate input satisfying the actual radical
  equations occurs in that context's sixteen-vector code list;
* every independent ordered pair of listed vectors whose span avoids
  the center has the same full physical span as a recorded pencil;
* each of the 28 pencil records has valid original certificate geometry
  and certified lower bound at least eight.

`kernel8_complete` proves the converse of the inherited executable
radical check from the actual contraction equations; therefore the
finite code cover applies to any physical vector in the unknown `U`.
`PencilCover.lean` chooses a basis of an arbitrary two-dimensional `U`,
maps its two full vectors into those complete code lists, proves the
recorded span equals the whole `U`, and applies the inherited actual
pencil theorem. This gives `rank(tau restricted to U) >= 8`, contradicting
the seven original survivors. The 784 records include 588 rank-eight
and 196 rank-ten lower bounds. There is no unproved catalogue-membership
or normal-form premise in the public actual theorem.

`Main.lean` also checks the entire center cover for all 256 physical
binary inputs. Rank-four inputs outside `PC.flagsL` are precisely covered
by the 28 exported centers. The ordinary near-tight theorem supplies
both opposite orientations, and complete mode permutations supply the
three public family statements.

## Reproduction and trust scope

The exact fresh-source reproducer is
[verify_sem12_point5_actual_lean.py](../../../code/sl3_F_2/verify_sem12_point5_actual_lean.py).
It regenerates and byte-compares all thirty deterministic Lean exports,
rebuilds all 35 proof sources, including the unchanged frozen SEM12
extraction, in a new isolated library, and rechecks source, input,
reproducer, cached-dependency and prior-receipt pins after compilation.
The public axiom sets are checked exactly for every printed theorem.
The machine receipt is
[verification.json](../../../lean/sl3_F_2/semisimple_minimal12_point5_obstruction18/verification.json).

The geometric, coefficient and counting lemmas and finite closed
checks use at most the standard three Lean axioms. The closed center-cover
check needs only `propext` and `Quot.sound`; its exact smaller set is
checked separately. The actual SEM12
kernel extraction additionally inherits the existing E12/H1 native
certificates for the true intrinsic rank-twelve lower bound. The actual
pencil lower bounds inherit the existing seventy pencil certificates.
The complete actual theorem has exactly these 75 qualified axioms in
total. There is no new native premise, `sorryAx`, FLAG lower-thirteen
premise, no-FLAG-five premise, or global rank-eighteen lower-bound premise.

All frozen analytic data, primary sources and previous receipts are
preserved. The reproducer does not call a solver, export a CNF, or alter
production state. This formal proof excludes the full SEM12 point-five
branch; it makes no exact global tensor-rank or extension-field claim.
