# Actual three-dimensional extension restrictions

The ordinary tensor-rank interval remains **18–19**. These conditional tests
give no unrestricted rank result. Eighteen cases returned verified local
models; six cases reached their time limits. No negative certificate was
accepted or retained.

The batch started at **2026-10-13 22:01:43.847467 UTC** and stopped at
**22:05:55.040650 UTC**. Each case had a 180-second limit. The exact per-case
times, counts, hashes and process exits are in [cases](cases/status.json).
The six multiplicity profiles, in table order, are
`(3,5,5), (4,4,5), (4,5,4), (5,3,5), (5,4,4), (5,5,3)`.

| Extension representative | Orbit size | Outcomes in profile order |
| --- | ---: | --- |
| 1 | 21 | SAT, SAT, SAT, SAT, SAT, SAT |
| 5 | 14 | timeout, timeout, timeout, timeout, timeout, timeout |
| 6 | 21 | SAT, SAT, SAT, SAT, SAT, SAT |
| 38 | 7 | SAT, SAT, SAT, SAT, SAT, SAT |

The corresponding variable/clause counts are
`7757/22880, 7783/23020, 7719/22764, 7757/22880, 7719/22764, 7629/22368`.
Each query imposes 192 coefficients of the actual trace tensor on a
three-dimensional first-input subspace. Opposite factors retain their physical
coordinates; no independent coordinate normalization changes the third slice.
Repeated and zero factors are permitted. Five terms vanish on the first-input
subspace; their opposite factors still occur in the local support constraints.

Every SAT assignment passed every input clause before decoding. Each decoded
model then passed all 192 actual coefficient equations and the local support
and orientation bounds. It is a restriction model, not a full 18-term bracket
decomposition. A SAT run has no closing LRAT refutation; the checker's
`NOT VERIFIED` output is not used as evidence for SAT. The independently
checked assignment and tensor coefficients supply that evidence. Timeouts,
including their incomplete checker streams, remain unknown.

The genuine D19 control started at **21:59:37.010199 UTC** and stopped at
**21:59:37.069598 UTC**, elapsed **0.059 seconds**. It used **8,319 variables
and 24,860 clauses**, with 318 raw bits fixed. Every clause and all 192
restricted coefficients passed; the independently reviewed D19 witness also
passes all 512 full coefficients. See [control.json](control.json).

The [frozen reduction and inputs](../../../proofs/sl3_F_2/regular_plane_extension13_query/README.md),
[independent review](../../../proofs/sl3_F_2/regular_plane_extension13_query/INDEPENDENT_REVIEW.md)
and [audit recipe](../../../proofs/sl3_F_2/regular_plane_extension13_query/independent_audit.py)
check all 63 extensions, the four stabilizer orbits, all 24 CNF hashes and
4,608 symbolic coefficient equations. The [query emitter](../../../code/sl3_F_2/regular_plane_extension13_query.py)
and [RAM driver](../../../code/sl3_F_2/hold_regular_extension13_ram.py)
are pinned by the batch status. Proof histories went only through anonymous
RAM pipes and transient memory files. The holder exited after completion with
zero retained proofs; no release marker was created.

The subsequent [global-floor audit](global_floor_audit.json) rechecked all
18 local models, 9,180 point conditions and 388,620 pencil conditions. All
stored models violate necessary global bounds. Eighteen of the 36 fixed
opposite inside families have a single pencil deficit exceeding five, which
no five outside terms can repair. These are exclusions of the stored factors
only. Other factorizations of the same restricted tensor remain possible.
The [audit source](../../../code/sl3_F_2/audit_regular_extension13_models.py)
recomputes all actual contraction ranks independently and records its sources.

The existing [formal plane theorem](../../../lean/sl3_F_2/plane65_capacity13_18/README.md)
proves the actual live13 and weight8 bounds. Universal coverage and exact
CNF semantics for these extension queries remain pending in Lean; they are
outside the production admission manifest. No local SAT or timeout is used
to raise the lower bound.
