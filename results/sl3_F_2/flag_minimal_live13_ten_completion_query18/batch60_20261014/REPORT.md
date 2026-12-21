# Ten middle-ten necessary-completion queries

The bounded batch ran from 22:35:49.059035 to 22:38:51.110074 UTC on
14 October 2026. It returned **three strict static negatives and seven
actual sixty-second timeouts**, with no SAT model and no branch-exclusion
claim. All ten actual symmetry representatives were queried. The
[reviewed encoder](../../../../proofs/sl3_F_2/flag_minimal_live13_ten_completion_query18/README.md)
leaves all 182 opposite factor bits and six common-line bits free,
enforces the actual 196 coefficients and every necessary completion guard.

| Representative | Variables | Clauses | Seconds | Result |
|---:|---:|---:|---:|---|
| [0](case_00/status.json) | 3,454 | 12,351 | 60.081 | Timeout; unresolved |
| [1](case_01/status.json) | 3,405 | 12,155 | 60.027 | Timeout; unresolved |
| [2](case_02/status.json) | 3,307 | 11,763 | 60.246 | Timeout; unresolved |
| [3](case_03/status.json) | 3,307 | 11,763 | 8.739 | Strict negative; Lean pending |
| [4](case_04/status.json) | 3,356 | 11,959 | 14.197 | Strict negative; Lean pending |
| [5](case_05/status.json) | 3,405 | 12,155 | 60.039 | Timeout; unresolved |
| [10](case_10/status.json) | 3,356 | 11,959 | 60.030 | Timeout; unresolved |
| [14](case_14/status.json) | 3,307 | 11,763 | 7.882 | Strict negative; Lean pending |
| [26](case_26/status.json) | 3,307 | 11,763 | 60.050 | Timeout; unresolved |
| [27](case_27/status.json) | 3,356 | 11,959 | 60.015 | Timeout; unresolved |

The [driver](../../../../code/sl3_F_2/hold_flag_ten_completion_ram.py)
passed [independent retention/control review](../../../../proofs/sl3_F_2/flag_minimal_live13_ten_completion_query18/INDEPENDENT_DRIVER_REVIEW.md)
with frozen SHA256
`da1f7700bd698319da198fbafa2cfd78eb84b36a5fb028e10c67e20e9bb99d98`.
It used four workers and a 512 MiB proof cap per case. Ten synthetic
controls enforce all guards; two genuine actual controls explicitly disable
completion-only guards and validate the target and gadgets.

All three strict histories and exact original CNFs remain in anonymous RAM,
held by PID 1713706. The histories total 180,042,684 bytes. The
[root retention audit](parent_retention_audit.json) ran from
22:39:54.113137 to 22:39:58.357512 UTC (4.244337 seconds). It rebuilt all ten
formulas, matched every retained formula/proof hash and size, and repeated
each strict positive-LRAT replay successfully. All query workers had exited;
the holder remains alive. The [reproducer](../../../../code/sl3_F_2/audit_flag_ten_completion_retention.py)
reads the retained RAM handles without storing proof text on disk.

Every negative still needs Lean encoder/proof replay and the actual case
cover. The seven timeouts remain unresolved. No ordinary eighteen-term
witness, complete middle-ten obstruction or global rank bound follows.
The certified interval remains 18–19. Full timestamps, hashes, handles,
source pins and checker results are in [status.json](status.json) and the
case records. Preserve the holder and do not create its release marker.
