# Analytic code20 branch obstruction

The certified ordinary rank remains **18–19**. The second classified code is
also excluded in the selected-family branch where all actual rank-four
weights are at least 7. The [proof](../../../proofs/sl3_F_2/code20_tight_domain_obstruction18/README.md)
covers every invertible change of basis. Independent exact and mathematical
review passed. The intrinsic theorem now compiles in Lean with only the
three standard axioms; complete actual classification composition remains
pending.

Tight rank-six slices give 16 two-dimensional opposite-factor domains and
2 four-dimensional exceptions. Polarizing the alternating diagonal shows
that each exceptional independent pair spans a plane containing the common
parity direction. The complete 196 cases contain 49 zero-diagonal cases,
146 cases with explicit inconsistent linear certificates, and one remaining
all-one diagonal case. Seventeen static switch certificates leave two
assignments, producing the same 512-cell tensor. Its contraction at nonzero
input 31 has rows `[0,0,0,0,0,192,160,96]`, of rank 2. Every nonzero actual
sl3 contraction has rank at least 4, yielding the contradiction.

The [independent replay](../../../proofs/sl3_F_2/code20_tight_domain_obstruction18/independent_audit.json)
checked 210 exceptional independent pairs, 65,536 coefficient masks,
all 196 cases, 17 switch certificates and all 512 final tensor cells.
It passed in 0.050054 seconds. Data SHA256:
`d248da0c61574fea6af9a4ffc2e8f4992807b88821edceb789d733d3c553651b`. See the
[full independent review](../../../proofs/sl3_F_2/code20_tight_domain_obstruction18/INDEPENDENT_REVIEW.md)
and [independent verifier](../../../proofs/sl3_F_2/code20_tight_domain_obstruction18/independent_audit.py).

No CDCL run was used; search start/stop and CDCL variable/clause counts are
not applicable. The exact replay was observed at 2026-10-14T14:56:22.215922+00:00.
Together with [code19](../code19_tight_domain_obstruction18/REPORT.md), this
closes the selected high-rank-four branch analytically. It does not exclude
the remaining rank-four weight-4/5/6 cases or establish global rank 19.


The [intrinsic Lean theorem](../../../lean/sl3_F_2/code20_tight_domain_obstruction18/Main.lean)
was verified at 2026-10-14 16:49:58 UTC. Its only axioms are propext,
Classical.choice and Quot.sound, with no sorry or native checker axioms.
Root independently reimported both code theorems, checked source and compiled
artifact hashes, and inspected their exact hypotheses in
[the parent audit](../rank4_low_direction18/parent_intrinsic_audit.json),
from 2026-10-14T16:56:22.612580+00:00 to
2026-10-14T16:56:24.872587+00:00 (2.260 seconds).
The [invertible normalization bridge](../../../lean/sl3_F_2/rank4_low_direction18/Obstructions.lean)
also compiles with those three axioms. This formalizes exclusion for a
selected family identified with this canonical code, under its listed
rank-six slice premises. The residual/lift/code classification of every
actual selected family remains to be instantiated before a universal
rank-four low-direction cut can be admitted.
