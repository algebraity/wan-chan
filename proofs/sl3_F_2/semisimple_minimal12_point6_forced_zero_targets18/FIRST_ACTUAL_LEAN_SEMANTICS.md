# First literal forced-zero actual representative exclusion

The literal original-factor case `(24,0,5)` is now excluded in Lean. Its frozen analytic certificate has three minor rounds. The export checks 73 necessary equations against the unchanged original 300 product coordinates, using XORs of the initial 256 coefficient equations and earlier necessary equations. Thirty final source-XOR readouts force all five last-row products to vanish at each of the six original active slots. The full opposite factor is nonzero, so the original active first factor must vanish on the actual radical. The actual same-label complete witness supplies a positive original active restriction, giving the contradiction.

`ForcedZero24_0_5.lean` checks the literal chain and an ordinary-factor interface in 60.267552 s, one fresh source and two exact standard-three axiom gates. `FirstActual.lean` checks the exact literal profiles/full bases/target matches and applies the actual original raw-case bridge in 21.502744 s, one fresh source and two exact gates. The final actual exclusion has exactly the standard three axioms plus the old Sat E12/H1 axioms; no new native assumption appears. The caller supplies only the actual <=18 decomposition, its exact tensor evaluation, embedding, and raw case. There is no extra support, positivity, nonzero-factor, full-lift, or layout-match premise.

Frozen receipts:

- `lean/sl3_F_2/semisimple_minimal12_point6_forced_zero_targets18/first_verification.json`, SHA256 `5bad2b7a89d025b75d54ba68f80514149759ae52806e3e76f4aa72c31ae5e097`.
- `lean/sl3_F_2/semisimple_minimal12_point6_forced_zero_targets18/first_actual_verification.json`, SHA256 `221a9ff06a3b07792c4379bc6f404ac3ccc9f1c92ad02cc65c3bda41abf98ea1`.

Reproducers: `verify_sem12_first_forced_zero_target_lean.py` and `verify_sem12_first_forced_zero_actual_lean.py` under `code/sl3_F_2`. The separate exporter `generate_sem12_forced_zero_target_lean.py` is pinned by the first receipt; the earlier multi-round exporter is unchanged. Two initial development compilations reported wrapper elaboration errors (basis/submodule distinction, then argument placement); all failure logs are retained in `.work/agent3/sem12_first_forced_zero_fresh` and `...fresh2`. The successful corrected source and output are frozen in `...fresh3` and were not rebuilt.

The remaining 75 forced-zero leaves and a complete actual collection have been launched on CPUs48/49, each capped at12GB. The first leaf and all completed foundation objects are reused. Final family completeness, the other nonlinear families, whole SEM12 exclusion, and the global rank remain pending. No production formula, solver, or protected RAM evidence was changed.
