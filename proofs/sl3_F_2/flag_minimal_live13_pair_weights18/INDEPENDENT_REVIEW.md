# Independent minimal-FLAG13 paired-weight review

**PASS, 14 October 2026.** The owned independent audit passed in 0.086490
seconds. Frozen source and data were unchanged. It imports direct owned
3-by-3 matrix arithmetic rather than the analytic tensor helper, and
makes no solver call.

Data SHA-256:
`dab3bcef588ebf6ddf4ccb50e1bc866c22671093cc1dd2601bc7cee53de880c5`.
Reviewed analytic verifier SHA-256:
`69bdcab70f19d0aca63179c2c6ff6fd681e9340342819b0ad0ffb5358b1a635c`.
Owned audit SHA-256:
`9da8ea19cc3daa984001fee9c7d6b20d76e0a8f1c68d8b5253324cb02163925b`.

## Pair formula and coverage of all lifts

The previously reviewed minimal-live proof gives the complete relevant
structure: eighteen slots, thirteen selected factors live on `W`, five
selected factors annihilating `W`, all thirteen inside opposite factors
annihilating `x`, and each outside opposite family having one common
restriction to `W` evaluating to one at `x`. Consequently its inside
weight `k` is identical at `y` and `y+x`, while its outside contribution
is respectively zero/five or five/zero. The displayed full pair weights
are therefore exactly `k,k+5` in some order.

This argument covers every common covector and all its full lifts. It
does not fix the seven-bit common shifts, the five-column frame, or
the first-factor extension coordinates. Such coordinates cannot repair
an inside count below the minimum of the two actual contraction ranks.
The implication uses the full-completion/minimal-live premises; it is
not an unconditional condition on bare centralizer algorithms.

## Geometry and tight-six refinement

The independent audit rebuilt all 255 actual contractions and radicals.
The twenty-one FLAG radicals contain exactly 147 unordered nonzero
`y,y+x` pairs: forty-two rank-four/rank-four, eighty-four mixed, and
twenty-one rank-six/rank-six. Each FLAG has one regular pair. Both
regular points have the exact common radical `P=span(x,y)`. Every
copied pair and certified pencil record matches its frozen input.

The pencil lower bound eight also follows directly from this checked
geometry: its three nonzero input contractions have ranks four, six,
six; every nonzero binary first factor contributes twice to the sum of
their active counts. Any restriction algorithm therefore has at least
`(4+6+6)/2=8` terms. No stronger numerical pencil assumption is needed.

Two tight rank-six supports in different modes, at either regular point,
are disjoint because their active opposite factors annihilate this same
`P`. The third mode's `P`-live slots exclude both six-slot sets and have
count at most six, contradicting the pencil floor eight. Thus a selected
weight six forces both opposite full weights at both regular points to
be at least seven. The pair formula gives inside counts at least seven.
All six selected active slots are inside the thirteen-slot block, and
tightness makes both opposite evaluations zero there. Their inside
counts are consequently at most seven, hence exactly seven. Their
thirteen-entry vectors are the selected six-support complements.

If the selected weights were six at both regular inputs, these two
complement identities and the unchanged opposite inside vector would
force all thirteen selected factors to annihilate `x`. The five outside
selected factors already annihilate `W`, giving full selected point
weight zero at `x`, contrary to its matrix rank four. The stated
six/six exclusion is therefore sound.

## Fixed genuine control

The audit preserved the full copied compatible algorithm and verified
all 256 actual one-mode restriction coefficients. The seven-dimensional
opposite lift is an exact basis of `Ann(x)`. Both opposite inside counts
are five at physical inputs `34,35`, whose actual contraction ranks are
both six. Every possible common outside covector flips its value across
that pair, leaving one full opposite weight five. This alone excludes
every eighteen-term completion of this fixed restriction algorithm,
regardless of all first extensions, added frames and common shifts.
The other three recorded defects were also checked, giving five defects
in total. All 28 binary common-line evaluation cases for the seven
control pairs passed the complete pair formula.

The fixed control remains a genuine rank-thirteen centralizer upper
witness. This fixed-domain completion obstruction does not raise the
restriction rank, classify other thirteen-term algorithms, or refute
the open thirty-frame generic completion search. No old CDCL query was
run. Lean composition and production admission remain pending, and the
global certified interval remains 18–19.
