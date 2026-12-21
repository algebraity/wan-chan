# Exact actual pencil from the original four and eight slots

`ActualResidualPencil.lean` now proves the exact canonical actual residual-pencil expression and both stacked rank bounds. For any original decomposition D of the actual `sl3(F2)` trace tensor, write K for its original middle point-active set at64, J for its original radical-live set, and R=J\K. Let eK:Fin4≃K and eR:Fin8≃R. Define the three residual4x4 slices as the actual Z×Q×Z tensor, with the four exact original K contributions subtracted; Q=[1,4,128], Z=[2,8,16,32].

The first public theorem proves the pointwise equation

`N(u)[i,j] = sum_t A_Z[eR(t),i] * B_Q[eR(t),u] * C_Z[eR(t),j]`.

The proof uses the unchanged full original decomposition: outside J the original middle columns annihilate every Q row, K⊆J, and R=J\K. The exact original finite sum partitions as R plus K, and the two supplied equivalences merely enumerate those same slots. There is no replacement local algorithm, individual nonzero/distinct-factor assumption or independent outer-family permutation. All original zero/repeated products and full invisible lifts remain.

The second public theorem applies the generic original-pencil factorization to bound the horizontal and vertical stacks by the first/third off-radical row matrices built from the **same eR**. The third derives eK from the accepted actual paired-frame extraction and eR from the accepted joint direct mixed-block bound. Therefore every actual canonical own4/live12 decomposition has this exact same-original residual pencil with both full stacked ranks at most3.

The length r is arbitrary. No r<=18 premise, separate full remainder rank6, row-space-disjointness/rank-splitting identity, intrinsic live floor or finite frame/pencil catalogue is used. The first two lemmas accept the explicit original K/R equivalences; the final theorem derives them from the actual own4/live12 data, so it has no external slot-cover assumption.

The completed receipt [`actual_residual_pencil_verification.json`](../../../lean/sl3_F_2/semisimple_minimal12_tight4_remainder_ranks18/actual_residual_pencil_verification.json) has SHA256 `803539fab428a53e9063c1f62c21570c769a567d1ec1a07918715e84436d5eae`, stopped `2026-10-16T21:23:45.177423+00:00`. One fresh source passed all three exact STD3 gates (`propext`, `Classical.choice`, `Quot.sound`); new native assumptions zero. Its source SHA256 is `a042065febd38d3c39895a37e323a6137c3afc9da5cdcdf4d12bd30c295e2d1b`. The source/object/log, three original prerequisite receipts, 56-source inventory and exact engine/manifest pins are retained. Stage time 74.361015 seconds includes waits; actual compiler time 3.016308 seconds under4GB/24GiB direct-availability controls.

This source and its verifier/receipt/object/log are frozen; separate read-only peer review is requested. Complete59frame normalization, all241664 finite pencil checks and39 lower controls, exact projected pair rank5, full lifts/six-core cover and outside completion contradiction remain separate. This is no whole tight4/SEM12/global or extension-field tensor rank claim; production remains unchanged.
