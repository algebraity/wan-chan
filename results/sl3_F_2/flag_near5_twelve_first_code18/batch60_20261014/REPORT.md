# Twenty fixed-first-code middle-twelve queries

The batch ran from 2026-10-14T21:51:50.113829+00:00 to 2026-10-14T21:56:29.876712+00:00, with a
sixty-second bound for each case on four CPUs. Nine cases returned strict
static LRAT refutations; eleven reached their actual time limits. No SAT
restriction or full eighteen-term decomposition was found.

The [complete mathematical cover and encoder](../../../../proofs/sl3_F_2/flag_near5_twelve_first_code18/README.md)
leave all 182 opposite factor bits free and impose 196 actual coefficients.
Queries have 2,044–2,191 variables and 7,007–7,595 clauses. The
[actual symmetry cover](../../../../proofs/sl3_F_2/flag_near5_twelve_code_symmetry18/README.md)
reduces the twenty cases to representatives 0,6,8. Representatives 0 and6
were refuted;8 timed out. Cover and encoder composition and every negative
Lean replay remain pending. No complete middle-twelve exclusion is claimed.

The [root retention audit](parent_retention_audit.json) rehashed all nine
live proof histories and their exact DIMACS snapshots in anonymous RAM:
873,096,150 proof bytes total, held by PID 1575389.
No release marker has been created. Strict streaming-checker success alone
was insufficient; every recorded negative also passed the strict static
positive-LRAT checker. These are still pending formal and rank semantics.

The active batch used the [preserved v1 driver](../../../../code/sl3_F_2/hold_flag_twelve_first_code_ram_v1.py).
All its actual negative paths passed hash checks and registered their proof
and CNF descriptors. The [corrected future driver](../../../../code/sl3_F_2/hold_flag_twelve_first_code_ram.py)
registers those descriptors before any intervening exception can occur;
see the [independent driver review](../../../../proofs/sl3_F_2/flag_near5_twelve_first_code18/INDEPENDENT_DRIVER_REVIEW.md).
The production rank-eighteen searches were unaffected.

The certified global rank remains **18–19**. Exact per-case sizes, hashes,
times, strict-check states and RAM handles are in [status.json](status.json)
and the case subdirectories.

| Case | Variables | Clauses | Elapsed seconds | Outcome |
|---:|---:|---:|---:|---|
| [0](case_00/status.json) | 2191 | 7595 | 44.27 | strict negative; Lean pending |
| [1](case_01/status.json) | 2191 | 7595 | 60.028 | UNKNOWN_TIMEOUT |
| [2](case_02/status.json) | 2142 | 7399 | 60.028 | UNKNOWN_TIMEOUT |
| [3](case_03/status.json) | 2191 | 7595 | 60.027 | UNKNOWN_TIMEOUT |
| [4](case_04/status.json) | 2142 | 7399 | 60.034 | UNKNOWN_TIMEOUT |
| [5](case_05/status.json) | 2191 | 7595 | 60.036 | UNKNOWN_TIMEOUT |
| [6](case_06/status.json) | 2191 | 7595 | 9.455 | strict negative; Lean pending |
| [7](case_07/status.json) | 2191 | 7595 | 10.116 | strict negative; Lean pending |
| [8](case_08/status.json) | 2093 | 7203 | 60.019 | UNKNOWN_TIMEOUT |
| [9](case_09/status.json) | 2093 | 7203 | 60.004 | UNKNOWN_TIMEOUT |
| [10](case_10/status.json) | 2142 | 7399 | 60.03 | UNKNOWN_TIMEOUT |
| [11](case_11/status.json) | 2142 | 7399 | 60.011 | UNKNOWN_TIMEOUT |
| [12](case_12/status.json) | 2044 | 7007 | 60.004 | UNKNOWN_TIMEOUT |
| [13](case_13/status.json) | 2044 | 7007 | 60.053 | UNKNOWN_TIMEOUT |
| [14](case_14/status.json) | 2044 | 7007 | 2.574 | strict negative; Lean pending |
| [15](case_15/status.json) | 2093 | 7203 | 18.041 | strict negative; Lean pending |
| [16](case_16/status.json) | 2044 | 7007 | 2.315 | strict negative; Lean pending |
| [17](case_17/status.json) | 2093 | 7203 | 35.969 | strict negative; Lean pending |
| [18](case_18/status.json) | 2044 | 7007 | 21.829 | strict negative; Lean pending |
| [19](case_19/status.json) | 2044 | 7007 | 9.89 | strict negative; Lean pending |
