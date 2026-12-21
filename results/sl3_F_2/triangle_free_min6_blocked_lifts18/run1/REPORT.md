# Normalized lift completeness searches

The certified ordinary tensor rank remains **18–19**. These two formulas
check only the finite normalized lift-classification leaf. No physical
orientation or tensor coefficient equations are present. Every global
normalization and residual premise still needs complete Lean composition.

The [proof specification](../../../../proofs/sl3_F_2/triangle_free_min6_blocked_lifts18/README.md)
and independent review were frozen before solving. Root verified two
positive controls, one per residual type, on every CNF clause and all 256
codewords. Their exact timings, counts and decoded lifts are in
[control0.json](control0.json) and [control1.json](control1.json).

The batch began at 2026-10-14T16:42:48.297933+00:00 and stopped at 2026-10-14T16:42:48.882090+00:00.
Each query blocks all 168 listed normalized lifts of its residual type.

| Query | Started UTC | Stopped UTC | Variables | Clauses | Outcome |
|---|---|---|---|---|---|
| [type0](query0.json) | 2026-10-14T16:42:48.621229+00:00 | 2026-10-14T16:42:48.830796+00:00 | 1,122 | 9,867 | UNSAT_VERIFIED |
| [type1](query1.json) | 2026-10-14T16:42:48.619789+00:00 | 2026-10-14T16:42:48.880357+00:00 | 1,144 | 10,081 | UNSAT_VERIFIED |

The [driver](../../../../code/sl3_F_2/hold_blocked_lifts18_ram.py) authenticates
every formula hash and streams proof verification in RAM. Verified histories
remain in anonymous memfds for Lean replay. Formula hashes, proof hashes,
sizes and process handles are in [status.json](status.json). No histories
are written to disk. No global rank result is claimed from these queries.
