# Original588-coordinate seven-by-seven slot-minor core

A generic Lean core now represents twelve original rank-one slot matrices with seven first and seven third coefficient coordinates each. The source vector has588 coordinates, with index `49*t+7*i+j` equal to the same original product `a[t,i]*c[t,j]`. Its decoding identity is proved in Lean, with no finite rank-one classification or factor normalization.

Every literal minor label keeps its original slot and two row/two column indices. A checked unit mask reads precisely that entry of the original588-vector. Commutativity and characteristic two then give each two-by-two determinant zero, including zero factors, repetitions and repeated row/column labels. The previously checked generic encoded-source engine propagates each necessary equation and every affine minor round against that unchanged original vector.

Five public theorems passed with exactly the three standard logical axioms; no new native premise is introduced. The gate ran from 2026-10-16T14:33:19.474949+00:00 to 2026-10-16T14:33:22.518868+00:00 in 3.043921 seconds on CPU48 with a6 GB cap. The existing engine and all frozen source/cache pins were authenticated; the old300-coordinate point6 core was preserved.

Receipt [original_slot_verification.json](../../../lean/sl3_F_2/semisimple_minimal12_point_seven_eight_obstruction18/original_slot_verification.json), SHA256 `766520ccc8b2936dcb47836f188a760b756f84fee7a93612f7f11123cadd58e7`. Source [OriginalSlots.lean](../../../lean/sl3_F_2/semisimple_minimal12_point_seven_eight_obstruction18/OriginalSlots.lean). Reproducer [verify_sem12_seven_eight_original_slot_minors_lean.py](../../../code/sl3_F_2/verify_sem12_seven_eight_original_slot_minors_lean.py).

This is the ordinary generic product/minor interface for the written point7/8 proof. Actual original-factor coordinate extraction, exact full domains, finite count/frame/near/line coverage, coefficient-row exports, and the literal obstruction leaves remain separate. No actual point7/8 exclusion, whole SEM12, extension-field conclusion, production change or global-rank improvement is claimed.
