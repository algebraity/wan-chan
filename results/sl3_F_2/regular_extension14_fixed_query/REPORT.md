# Six checked conditional extension refutations

All six representative queries returned **UNSAT with independently checked
RAM-LRAT certificates**. The ordinary tensor-rank interval remains **18–19**.
These results exclude the all-rank-six extension type only after universal
coverage and exact encoding semantics are composed in Lean. They do not
exclude the other three extension types or all 18-term decompositions.

The batch started at **2026-10-13 22:22:08.324723 UTC** and completed at
**22:22:09.493504 UTC**, with a 180-second per-case limit and no timeouts.
The [records](cases/status.json) pin every input/CNF hash, process identity,
start/stop time, proof hash and checker exit.

| Representative | Variables | Clauses | Seconds | RAM proof bytes |
| ---: | ---: | ---: | ---: | ---: |
| 0 | 5,082 | 14,461 | 0.257 | 571,219 |
| 1 | 5,103 | 14,549 | 0.264 | 590,109 |
| 2 | 5,170 | 14,815 | 0.259 | 1,348,365 |
| 3 | 5,591 | 16,431 | 0.326 | 2,607,067 |
| 4 | 5,580 | 16,129 | 0.885 | 7,276,062 |
| 5 | 5,929 | 17,453 | 0.963 | 8,465,471 |

Every solver exited20; every checker exited0 and reported a completed
refutation. All six histories, **20,858,293 bytes** total, remain in anonymous
memory files held by PID1538402. No proof history was written to disk. The
release marker has not been created.

The [analytic reduction](../../../proofs/sl3_F_2/regular_extension14_fixed_query/README.md)
enumerates all18 first-input histograms and parameterizes every opposite
factor in the annihilator of its active tight radicals. Five first-input
factors vanish on the extension; their opposite factors remain free slots.
The queries impose192 actual tensor equations, opposite-plane support floors,
orientation bounds and near-slice choices, permitting zero and repeated
ambient factors. The [encoder review](../../../proofs/sl3_F_2/regular_extension14_fixed_query/INDEPENDENT_REVIEW.md)
checks324 domain spans,5,184 factor-coordinate identities,3,456 tensor
identities and336 near-selector guards.

The [six-orbit symmetry proof](../../../proofs/sl3_F_2/regular_extension14_fixed_symmetry/README.md)
uses the actual joint stabilizer at automorphism indices0,92,322. Its
[independent review](../../../proofs/sl3_F_2/regular_extension14_fixed_symmetry/INDEPENDENT_REVIEW.md)
checks all18 transports, including affine extension-coordinate shifts and
restored whole-term sorting. The tested representatives cover the18 frozen
histograms mathematically; this coverage still awaits its Lean composition.
The remaining twelve queries were not separately run.

The genuine D19 control started at **22:17:26.679354 UTC** and stopped at
**22:17:26.738951 UTC**, elapsed **0.060 seconds**. It used **6,707 variables
and20,068 clauses**, including280 fixed raw parameters. Every clause and all
192 restricted coefficients passed. Independent review also checked its actual
automorphism and all512 full trace coefficients. See [control.json](control.json).

The frozen [emitter](../../../code/sl3_F_2/regular_extension14_fixed_query.py)
has SHA256 `48f3b8103c38362c7e80aa47d731fa5702cc13c4560084d5d5896792703415a8`.
The [RAM driver](../../../code/sl3_F_2/hold_regular_extension14_ram.py) reproduces
the selected cases against the pinned input hashes. These conditional
refutations are outside the production admission manifest. The existing
[actual plane13 theorem](../../../lean/sl3_F_2/plane65_capacity13_18/README.md)
provides some premises; complete compressed-query coverage remains pending.
