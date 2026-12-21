# Original-source forced-zero minor chains

The generic `OriginalForcedZeroChainTarget` is now kernel checked. It records necessary minor equations in the same original 300-coordinate vector used for the original twelve selected outer products. Every affine readout is an XOR of the initial 256 tensor coefficient equations and earlier necessary equations. Final XOR readouts force every active original last-row or last-column product to zero.

The ordinary-factor theorem uses the original full opposite factor being nonzero. Its nonzero full coordinate vector forces the selected last coefficient to vanish. The first four basis vectors annihilate the radical, so that original active factor vanishes on the radical. This contradicts an explicit actual positive original active restriction. Both outer orientations are covered; the original factors, indices, and full lifts are retained.

The fresh gate compiled one new source in 3.466839 seconds. Both public theorems have exactly `propext`, `Classical.choice`, and `Quot.sound`; there are no new native assumptions. Frozen dependencies were authenticated and reused without rebuilding completed leaves. An initial dependency-setup attempt stopped before invoking Lean because one frozen minor-core object was missing from its inventory; the successful gate adds that frozen receipt and uses a separate fresh output directory.

Receipt: `lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/forced_zero_chains_verification.json`, SHA256 `9c33e9f3ae5268e4823451b73aa0dbe0bfac7d546e619e5bca6110cedfe46347`. Reproducer: `code/sl3_F_2/verify_sem12_forced_zero_chains_lean.py`. Source: `lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/ForcedZeroChains.lean`.

This gate does not check the 76 literal forced-zero certificates or supply their actual representative interface. It proves no whole SEM12 completion exclusion, rank-19 lower bound, or extension-field result. No solver or production formula was changed.
