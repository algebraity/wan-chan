# Actual common-point diagonal source augmentation

The six extra diagonal equations used in some static minor certificates now have a generic Lean derivation from the actual full original decomposition. This gate verifies their coefficient meaning and source augmentation. It does not instantiate a literal augmented certificate or complete the point-six branch.

## Original factors and exact row meaning

`DiagonalRows.lean` retains the same twelve selected full factors, their five-coordinate expansions and the original 300-vector of ordinary products. For one original slot and a full physical point `y`, `diagonalValue` is the coefficient mask of `(af[slot] dot y) * (cf[slot] dot y)`. The theorem `original_full_factor_diagonal_row` proves that meaning by reindexing the original 300 coordinates and expanding the two original full factors. The Boolean packed version has the same meaning for arbitrary full basis vectors and arbitrary point bits.

The value one is proved from the actual common-point theorem. Given `D.eval = tau`, a physical rank-four point, a six-slot original remainder containing both original outer point supports, and at least two original remainder middle factors nonzero at that point, both outer supports equal that same six-slot remainder. Hence each of its original slots has both evaluations one. The actual wrapper derives every extra diagonal equation this way. It does not assume that a relaxed matrix completion satisfies these equations.

`AugmentedLinearTargets.lean` proves that appending the six rows preserves `SourceHolds` for the same original 300-vector. Its closed cited-row criterion permits the 262 source equations and proves the same XOR contradiction as the unaugmented criterion. The public `actual_common_point_impossible` supplies the six equations from the actual full decomposition and an embedding identifying the selected original factors. Its physical point/rank, both original support containments, middle-count, factor-domain memberships and selected restriction identity remain explicit.

Zero factors, repetitions, full lifts and arbitrary original decomposition length remain allowed. The original ordinary factor products supply every equation; there is no new factorization or independent affine-completion premise.

## Isolated gate

`code/sl3_F_2/verify_sem12_diagonal_source_lean.py` rebuilt `DiagonalRows.lean` and `AugmentedLinearTargets.lean` in a fresh library in 5.199467 seconds. It authenticated 39 formal source pins and 325 prior source/object/log/tool/input pins, including the preserved common-point and original coefficient proofs. Eight prior proof objects were authenticated and reused; unrelated prior objects do not add axioms to the public conclusions.

The frozen receipt `lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/diagonal_source_verification.json` has SHA-256 `91f85cf7dd4fe7dde97c2b5ca5a9e1beaa406a9f0f697de491693e14927d9821`. All nine exact public gates use only `propext`, `Classical.choice`, and `Quot.sound`. New native premises, solver calls and production changes are zero.

No literal augmented certificate is claimed checked by this gate. In particular, all 76 flagged *linear* certificates were found to cite only the original 256 rows and are being checked without these extra equations. This augmentation remains useful for the nonlinear certificates that actually cite common-point rows. Actual count/profile normalization, geometric transport, the complete minor cover and whole SEM12 point-six exclusion remain separate.
