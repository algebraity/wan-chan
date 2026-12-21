# Bounded compact geometry cases

The certified ordinary rank remains 18–19. These four cases concern only
the selected-family code19 branch with anchors 0/1, at point-placement
stage 0 and admitted-own-plane-13 stage 1. There are no opposite factors
or tensor coefficient equations. SAT is only a feasible placement; verified
UNSAT remains a conditional geometry result pending formal coverage.

The [specification](../../../../proofs/sl3_F_2/triangle_free_code_orientation18/README.md)
and independent review were frozen before execution. Root checked ten
genuine actual-geometry positive controls, cases 2..11 at stage 1; every
full clause, inverse/code identity and physical condition passed. Their
individual timings, counts and decoded placements are in control02..11.json.
These controls do not give tensor decompositions.

The batch began at 2026-10-14T14:35:38.006747+00:00 and stopped at 2026-10-14T14:35:41.118404+00:00.
Each actual case had a 30.0-second limit. Exact outcomes:

| Case/stage | Started UTC | Stopped UTC | Variables | Clauses | Outcome |
|---|---|---|---|---|---|
| [0/0](case00_stage0.json) | 2026-10-14T14:35:39.983329+00:00 | 2026-10-14T14:35:40.639592+00:00 | 2,464 | 11,883 | SAT_FEASIBLE_ORIENTATION_VERIFIED |
| [0/1](case00_stage1.json) | 2026-10-14T14:35:40.093137+00:00 | 2026-10-14T14:35:41.076489+00:00 | 3,256 | 16,043 | SAT_FEASIBLE_ORIENTATION_VERIFIED |
| [1/0](case01_stage0.json) | 2026-10-14T14:35:40.067041+00:00 | 2026-10-14T14:35:40.621624+00:00 | 2,464 | 11,883 | SAT_FEASIBLE_ORIENTATION_VERIFIED |
| [1/1](case01_stage1.json) | 2026-10-14T14:35:40.113513+00:00 | 2026-10-14T14:35:40.578739+00:00 | 3,256 | 16,043 | SAT_FEASIBLE_ORIENTATION_VERIFIED |

The [driver](../../../../code/sl3_F_2/hold_triangle_free_orientation_ram.py)
authenticates all case hashes, independently checks each SAT placement and
all 10,795 intrinsic pencil floors, and retains verified negative histories
in RAM only. Complete metadata is in [status.json](status.json).
No new global rank claim is made.
