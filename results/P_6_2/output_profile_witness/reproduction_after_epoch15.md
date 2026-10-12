# Reproduction after the wider conditional extension

The shared helper version with SHA-256 `4e852a7c269f0dbcbe58661a5a4694cce25624e23217e4f71104a78110acde49` includes the 342-condition main packet. The [profile reproduction](reproduction_4e852a7c.json) and [restricted branch reproduction](../fixed_output_profile/reproduction_4e852a7c.json) authenticate their unchanged historical originals under this helper version.

The profile remains the same 3,471-variable, 183,584-clause satisfying necessary instance, with identical assignment, displayed rows, 255 support counts and CNF hash `9ce3bccddf336ed70641a9b2d943ae855bf782bd35353669c6d5b9e5e5cb3be4`. The explicitly restricted branch remains the same 21,268-variable, 326,025-clause CNF, with unchanged fixed rows, kernel, selectors and units, and hash `5a1b5e04b612ee4926d4702318f76624265b0f1ef3b850b26f82c7296655364e`.

All original witness and proof-acceptance records, earlier reproductions and historical source commitments retain their bytes. These checks run no compiler, solver or proof replay and add no tensor-rank conclusion. Reproduce them with the two current-reproduction scripts linked in the [earlier explanation](reproduction_after_epoch14.md).
