# Compact placement checks

The certified rank remains **18–19**. The corrected and independently
reviewed [geometry specification](../../../proofs/sl3_F_2/triangle_free_code_orientation18/README.md)
was promoted unchanged to [the encoder](../../../code/sl3_F_2/triangle_free_code_orientation18.py).
Stage 0 imposes point placement; stage 1 adds own plane-live 13. No
same-family plane-live 14 consequence of two-eights is used.

Ten actual-geometry controls passed every clause and decoded condition:

| Control | Started UTC | Stopped UTC | Variables | Clauses |
|---|---|---|---|---|
| [control02](stages01/control02.json) | 2026-10-14T14:35:38.092894+00:00 | 2026-10-14T14:35:38.168566+00:00 | 3,264 | 16,203 |
| [control03](stages01/control03.json) | 2026-10-14T14:35:38.278956+00:00 | 2026-10-14T14:35:38.353691+00:00 | 3,256 | 16,171 |
| [control04](stages01/control04.json) | 2026-10-14T14:35:38.469108+00:00 | 2026-10-14T14:35:38.543138+00:00 | 3,256 | 16,171 |
| [control05](stages01/control05.json) | 2026-10-14T14:35:38.653603+00:00 | 2026-10-14T14:35:38.728200+00:00 | 3,264 | 16,203 |
| [control06](stages01/control06.json) | 2026-10-14T14:35:38.834422+00:00 | 2026-10-14T14:35:38.908382+00:00 | 3,240 | 16,156 |
| [control07](stages01/control07.json) | 2026-10-14T14:35:39.018243+00:00 | 2026-10-14T14:35:39.092890+00:00 | 3,240 | 16,156 |
| [control08](stages01/control08.json) | 2026-10-14T14:35:39.203177+00:00 | 2026-10-14T14:35:39.277190+00:00 | 3,248 | 16,188 |
| [control09](stages01/control09.json) | 2026-10-14T14:35:39.391026+00:00 | 2026-10-14T14:35:39.464957+00:00 | 3,240 | 16,156 |
| [control10](stages01/control10.json) | 2026-10-14T14:35:39.579255+00:00 | 2026-10-14T14:35:39.641160+00:00 | 3,240 | 16,156 |
| [control11](stages01/control11.json) | 2026-10-14T14:35:39.756557+00:00 | 2026-10-14T14:35:39.830874+00:00 | 3,248 | 16,188 |

The four actual code19 anchor-0/1 stage-0/1 queries all returned
SAT_FEASIBLE_ORIENTATION_VERIFIED in 0.465–0.983 seconds. Each placement
passed all 10,795 intrinsic pencil floors. Exact counts, start/stop times
and models are in [the batch report](stages01/REPORT.md).
The overall batch ran from 2026-10-14T14:35:38.006747+00:00 to 2026-10-14T14:35:41.118404+00:00.

These are feasible geometric placements, not tensor decompositions.
The new [intrinsic code19 obstruction](../code19_tight_domain_obstruction18/REPORT.md)
uses cross-family tensor equations to exclude decompositions even though
all these geometric cases remain feasible. No global rank claim is made.
Proof streams were RAM only; no negative certificates were produced.
