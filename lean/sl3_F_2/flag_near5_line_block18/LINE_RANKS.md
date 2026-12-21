The canonical actual near-five line-block exclusion is now proved in
[AllWeights.lean](AllWeights.lean):
`Sl3Rank.Sl3.FlagLine.canonical_active_ranks_ge_two`.
For any actual eighteen-term tau decomposition with A/C point weights five at
the canonical FLAG x=1 and middle point weight at least seven, both opposite
active radical restriction matrices have rank at least two. The matrices use
the unchanged four-row canonical radical basis `[1,2,32,64]`.

This adds five sources to the twelve-source weight-seven theorem, preserving
all of those frozen sources and its verification. `ActiveLine` derives a
nonzero common U-line from any putative rank-at-most-one active block, using
the inherited live-fourteen bound and active support positivity. At weight
seven the frozen line-plus-plane contradiction applies. At larger weights,
`ThreeAugmented` aggregates the active products into the three products of
that common first factor with the standard second basis vectors. All real
remaining products are retained. `ThreeSliced` proves actual Alt3 containment
and zero U-cube for this same decomposition. There are at most five remaining
slots and three added products. The remaining middle restrictions span three
coordinates. Thus the augmented AC span has dimension five; the frozen P5
classifier forbids its two first nonzero added products with the same first
factor and distinct second factors. Interchanging the opposite modes gives
the second rank bound.

Aggregate middle coefficients may vanish. No original nonzero-factor,
distinctness, global minimum-six, or minimality premise is added. The actual
theorem has exactly the three standard axioms and the inherited FLAG rank
thirteen premise, with no new native premise. The generic three-product
contradiction is standard-axiom only.

[line_verification.json](line_verification.json) pins all seventeen source
hashes. [The reproducer](../../../code/sl3_F_2/verify_flag_near5_line_ranks_lean.py)
checks every hash and the frozen P5 source inventory, recompiles the five
added sources into an isolated package overlay, and verifies explicit actual
and generic theorem aliases. The twelve inherited source artifacts have the
separate fresh-source receipt in [verification.json](verification.json).

This canonical theorem is a dependency for the still-pending actual
weight-eight and weight-nine obstructions. The separately frozen public
weight-seven theorem already covers arbitrary FLAG inputs and r≤18. No
production formula or global tensor-rank claim is changed by this extension.
