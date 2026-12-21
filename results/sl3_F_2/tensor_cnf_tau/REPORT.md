# Unrestricted eighteen-term tensor searches

The certified rank is **18–19**. The [generic actual encoding](../../../lean/sl3_F_2/tensor_cnf_tau/README.md)
and every admitted necessary packet have Lean model proofs. No run below
has supplied an eighteen-term bracket witness or a completed refutation.
The current formula has 1,143,112 variables and 3,186,367 clauses,
SHA-256 `3308100dad911dfbd65e5a8049ad3f987f1e2d0e8b6d17935bc2ecd38564671e`.

| Run | Started UTC | Status | Epoch | Variables | Clauses | Stopped UTC |
|---|---|---|---|---|---|---|
| [seed0](rank18/status.json) | 2026-10-13T18:37:29.368630+00:00 | UNKNOWN_TIMEOUT | 1 | 231829 | 686659 | 2026-10-13T20:37:41.972251+00:00 |
| [seed2](rank18_seed2/status.json) | 2026-10-13T19:01:31.364904+00:00 | UNKNOWN_TIMEOUT | 2 | 231829 | 686713 | 2026-10-13T21:01:44.004366+00:00 |
| [seed1](rank18_seed1/status.json) | 2026-10-13T19:41:07.774120+00:00 | UNKNOWN_TIMEOUT | 3 | 373837 | 1226659 | 2026-10-13T21:41:09.804161+00:00 |
| [seed3](rank18_seed3_minimal/status.json) | 2026-10-13T20:46:00.370094+00:00 | UNKNOWN_TIMEOUT | 5 | 535693 | 1626154 | 2026-10-14T00:46:03.407061+00:00 |
| [seed4](rank18_seed4_fresh/status.json) | 2026-10-13T21:45:38.209515+00:00 | UNKNOWN_TIMEOUT | 5 | 535693 | 1626154 | 2026-10-14T01:45:42.204461+00:00 |
| [seed5](rank18_seed5_20261014/status.json) | 2026-10-14T13:03:51.899918+00:00 | UNKNOWN_TIMEOUT | 8 | 831046 | 2397994 | 2026-10-14T17:04:05.343293+00:00 |
| [seed6](rank18_seed6_20261014/status.json) | 2026-10-14T13:03:51.298292+00:00 | UNKNOWN_TIMEOUT | 8 | 831046 | 2397994 | 2026-10-14T17:04:04.853022+00:00 |
| [seed7](rank18_seed7_20261014/status.json) | 2026-10-14T17:07:48.601450+00:00 | UNKNOWN_TIMEOUT | 12 | 1015312 | 2875822 | 2026-10-14T21:07:57.977895+00:00 |
| [seed8](rank18_seed8_20261014/status.json) | 2026-10-14T17:07:49.339212+00:00 | UNKNOWN_TIMEOUT | 12 | 1015312 | 2875822 | 2026-10-14T21:07:59.177775+00:00 |
| [seed9](rank18_seed9_retained_20261014/status.json) | 2026-10-14T21:08:47.724471+00:00 | UNKNOWN_TIMEOUT | 14 | 1051528 | 2952268 | 2026-10-15T01:09:02.516291+00:00 |
| [seed10](rank18_seed10_retained_20261014/status.json) | 2026-10-14T21:09:20.867297+00:00 | RAM_PROOF_CAPTURE_FAILED | 14 | 1051528 | 2952268 | 2026-10-14T23:33:05.553642+00:00 |
| [seed11](rank18_seed11_retained_20261015/status.json) | 2026-10-15T13:28:01.438291+00:00 | DRIVER_REJECTED_CACHED_COUNTER_UPDATE | 17 | 1143112 | 3185989 | 14:53:34.964042–14:54:22 (bounded) |
| [seed12](rank18_seed12_retained_20261015/status.json) | 2026-10-15T13:28:23.897616+00:00 | DRIVER_REJECTED_CACHED_COUNTER_UPDATE | 17 | 1143112 | 3185989 | 14:53:34.964042–14:54:22 (bounded) |
| [seed13](rank18_seed13_retained_20261015/status.json) | 2026-10-15T15:01:41.798047+00:00 | RUNNING |18|1143112|3186367|Running|
| [seed14](rank18_seed14_retained_20261015/status.json) | 2026-10-15T15:01:41.922000+00:00 | RUNNING |18|1143112|3186367|Running|

Seeds seven and eight stopped at their actual four-hour limits. Their
controllers, solvers and checkers were verified absent before seeds nine
and ten started. Observation-window expiry was not used as termination.
Their final formula had 1,015,312 variables and 2,875,822 clauses at epoch
twelve. The earlier stream-only histories cannot be recovered as complete
certificates, and their timeouts prove no negative statement.

The new [retained driver](../../../code/sl3_F_2/tensor_rank_search_ram.py)
keeps authenticated incremental proof events in compressed anonymous RAM.
The [stage-fourteen admission audit](../flag_near5_upper10_capacity18/live_admission_audit.json) and [fresh capture observation](../campaign_20261014/capture_observation_2318.json) confirmed both original process identities, full formula hashes, checker-reader progress and active compressed capture handles. It does not certify a terminal result.
Default bounds are eight GiB compressed and sixteen GiB normalized; failures
record no rank claim. Direct SAT models are checked against the actual
bracket. A negative must pass strict static replay, exact-CNF Lean replay
and the complete rank implication before it can resolve the interval.

Eighteen packets are admitted through an append-only manifest; the full
actual model has exactly 127 recorded axioms. Compatible incremental packets preserve learned clauses; the stage18 driver failure and fresh starts are recorded below. The [FLAG-six packet](../flag_six_common_lines_capacity18/REPORT.md) entered at 13:26:54.721138 UTC on15October after a fresh full-model audit and exact byte comparison. Its parent actual-model and complete-byte
comparison passed; no native premise was added by its bridge.

The [current checkpoint](../campaign_20261015/STATUS.md) records analytic
progress, and its [machine record](../campaign_20261015/latest.json) retains
source hashes and process observations. The [proof-retention controls](../live_proof_ram/REPORT.md)
document the tested strict/Lean workflow. Legacy external LRAT acceptance
alone is insufficient because of its demonstrated false-empty flaw.
Older seed-zero/two status hashes sometimes retain the base formula hash;
their epochs, counts and historical admission events identify their formula.
All large proof histories stay in RAM. No exact rank or field-extension
lower bound is claimed.


On15October, root verified both prior seed9/10 runs terminal and all original processes absent before starting11/12. Seed9 reached its actual four-hour limit; seed10 exceeded its8GiB compressed capture cap and has no negative certificate. Fresh runs use16GiB compressed and24GiB normalized bounds, on unchanged frozen driver sources. The [stage15 live audit](../flag_six_common_lines_capacity18/live_admission_audit.json) confirms complete formula bytes and active capture for both new runs. Launch records pin exact arguments and source hashes.

The [lower-ten packet](../flag_near5_lower10_capacity18/REPORT.md) entered as stage16 at13:49:12.586161UTC. The fresh full-model audit confirms the same127axioms and exact complete bytes. Both original seed11/12 processes accepted it without restarting; the [live audit](../flag_near5_lower10_capacity18/live_admission_audit.json) checks epoch16, authenticated bytes and capture progress.

The [own-live-sixteen packet](../flag_near5_live16_capacity18/REPORT.md)
entered as stage17 at 14:26:26.818362 UTC. A selected FLAG point of
weight five requires at least sixteen own-radical live factors. The
fresh root full-model audit passed in 29.444942 seconds with the same
127 axioms and exact whole-CNF bytes. The [live audit](../flag_near5_live16_capacity18/live_admission_audit.json)
and continuity comparison confirm both original searches at epoch17
with active RAM capture at 14:27:07.994423 UTC.

The commuting FLAG trigger packet entered as stage18. The original11/12 drivers rejected its cached-counter references before append and terminated; learned clauses were lost. The [failure/fix record](../campaign_20261015/CACHED_COUNTER_DRIVER_FIX.md) explains the versioned replacement and regression checks. Fresh13/14 started15:01:41UTC and the [authenticated live audit](../flag_commuting_no5_capacity18/live_admission_audit.json) confirms both at18. The earlier17 continuity observation remains true history, not evidence of18 on those old processes. No terminal negative certificate is claimed.
