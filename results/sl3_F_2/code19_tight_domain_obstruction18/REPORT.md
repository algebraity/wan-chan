# Analytic code19 branch obstruction

The certified ordinary rank remains **18–19**. A fully written analytic
argument excludes the code19 class in the selected-family branch where
all physical rank-four weights are at least 7. It covers every invertible
change of basis. Independent exact and mathematical review passed. The intrinsic theorem
now compiles in Lean with only the three standard axioms; the complete
actual binary-code classification composition remains pending. This is not a global exclusion of rank 18.

The [proof](../../../proofs/sl3_F_2/code19_tight_domain_obstruction18/README.md)
uses tight rank-six slices to confine each of 18 opposite-factor pairs to
an explicitly determined two-dimensional domain with common parity direction.
An alternating tight slice forces the pair to be independent. Static
row-combination certificates constrain the remaining diagonal and switch
choices. The zero-diagonal alternative has every contraction of rank at
most 2; the other alternative yields one tensor with a rank-2 contraction
at nonzero input 31. Actual sl3 has nonzero contraction ranks at least 4,
so every orientation is excluded.

The [independent replay](../../../proofs/sl3_F_2/code19_tight_domain_obstruction18/independent_audit.json)
rebuilt 18 domains, checked 108 independent domain pairs, 17 diagonal and
17 switch row certificates, compared all 512 tensor cells, and checked
2,048 repeated-input evaluations. It passed in 0.056189 seconds.
Data SHA256: `48b5ec8a8d2b1c084dd1a94f503d73bd0be67a60f747baec9aaca359b7539512`. The
[full independent review](../../../proofs/sl3_F_2/code19_tight_domain_obstruction18/INDEPENDENT_REVIEW.md)
checks the alternating dual-basis argument and all-basis transport.

No CDCL run was used: search start/stop and variable/clause counts are not
applicable. The finite exact verification was observed at 2026-10-14T14:44:27.834318+00:00.
The [independent verifier](../../../proofs/sl3_F_2/code19_tight_domain_obstruction18/independent_audit.py)
is the reproducer. No global bound or production packet is admitted from
this result before the required formal composition.


The [intrinsic Lean theorem](../../../lean/sl3_F_2/code19_tight_domain_obstruction18/Main.lean)
was verified at 2026-10-14 15:40:39 UTC. Its only axioms are propext,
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
