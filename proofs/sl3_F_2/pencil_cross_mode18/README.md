# Prepared pencil and cross-mode weight packet

This packet is **not admitted**. Its complete Lean tensor-to-CNF semantics
remain pending. It combines the frozen
[all-pencil packet](../pencil_capacity18/README.md) with the
[206-direction cross-mode inequality](../cross_mode_directions18/README.md).
For every rank-six direction and every pair of modes, at least one mode has
weight seven or greater in an 18-slot tensor decomposition.

The [emitter](../../../code/sl3_F_2/pencil_cross_mode18.py) preserves all
539,946 pencil clauses byte for byte and appends 618 binary positive clauses.
The new clauses use the existing final-row threshold-seven literals and
allocate no variables. Starting after the admitted plane packet at variable
231,829, the combined packet adds 142,008 variables and 540,564 clauses.
The proposed full formula would have 373,837 variables and 1,227,223 clauses.
The admitted manifest has not been changed.

[preparation.json](preparation.json) records exact hashes. A synthetic circuit
control repeats the [702 family](synthetic702.json) in all three modes and
fixes all 432 original bits. It passed every clause in 0.766 seconds, with
373,837 variables and 540,996 clauses, from 2026-10-13 20:00:27.202315 to
20:00:28.001944 UTC. This control has no tensor coefficient equations and
is not a tensor decomposition. The existing 19-/20-term controls apply to
the pencil prefix; the new cross-mode inequality is specific to 18 slots.

The [independent ID audit](verify_ids.py) records the threshold literals
returned by the frozen pencil counter emitter and compares them with the
allocation-size calculation for all 206 directions in all three modes.
Run it with `python3 proofs/sl3_F_2/pencil_cross_mode18/verify_ids.py`.

To regenerate the packet after its pencil prefix has been prepared:

```sh
python3 code/sl3_F_2/pencil_cross_mode18.py --out .work/sl3_F_2/pencil_cross_packet18.json --pencil-packet .work/sl3_F_2/pencil_packet18.json --synthetic-control proofs/sl3_F_2/pencil_cross_mode18/synthetic702.json
```

No negative tensor-rank conclusion follows from preparation or circuit controls.
