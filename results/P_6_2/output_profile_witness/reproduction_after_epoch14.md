# Reproduction after the conditional generator extension

The shared [reconstruction helper](../../../code/P_6_2/reconstruct.py) changed to include the small prefix-conditioned packet. Its version with SHA-256 `f45d1c8999db031a73dc4e81402fdb379da9033399694351408a0bdef523cf95` reproduces both historical problems exactly.

The [profile reproduction](reproduction_f45d1c89.json) checks the unchanged 3,471-variable, 183,584-clause profile CNF, its complete satisfying assignment, displayed thirteen rows, all 255 support inequalities, and the existing 84-module formal witness bindings. The [restricted branch reproduction](../fixed_output_profile/reproduction_f45d1c89.json) checks the unchanged 21,268-variable, 326,025-clause conditional CNF, fixed profile, kernel coordinates, selected indices and fixed units.

Their CNF hashes remain `9ce3bccddf336ed70641a9b2d943ae855bf782bd35353669c6d5b9e5e5cb3be4` and `5a1b5e04b612ee4926d4702318f76624265b0f1ef3b850b26f82c7296655364e`. Every original witness, reconstruction, proof-acceptance and earlier reproduction record retains its historical bytes and source commitments. These new records perform no compiler, solver or proof replay. The first problem has a satisfying necessary support profile; the second remains a verified refutation of its explicitly restricted conditional CNF. Neither record supplies a global tensor-rank bound.

Reproduce the current bindings with `python3 -B code/P_6_2/verify_profile_witness_current_reproduction.py` and `python3 -B code/P_6_2/verify_fixed_profile_current_reproduction.py`.
