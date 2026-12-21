# Independent RAM replay input review through packet ten

Independent reconstruction covers the unrestricted rank-seventeen
baseline and all ten applied constraint packets. The resulting circuit
has 12,645 variables and 177,112 clauses, with ordered DIMACS SHA-256
`0f2ca767c299af651042c8752606d511994c536328d229af8f98b6d96e251ea0`.
The [immutable review](../../../proofs/T_7_2/ram_replay_verification/agent4_prefix_ten_review.md)
and [binding](../../../proofs/T_7_2/ram_replay_verification/agent4_prefix_ten_binding.json)
authenticate 408 public commitments. The [checker](../../../proofs/T_7_2/ram_replay_verification/verify_prefix_ten.py)
reconstructs the baseline from independent closed integer indices and
checks every subsequent ordered clause against exact public certificates.

Both public-only reconstruction and comparison with all ten retained
approved packets match these complete bytes. The tenth packet's 293
new flags and 15,643 clauses are checked against its exact literal
binding and [complete joint mathematical gate](coupling_formal_verification.json).
Its [actual insertion receipt](coupling_injection.json) records addition
at 2026-10-12T19:30:47.167927+00:00 and observed acknowledgments at
2026-10-12T19:31:24.218528+00:00. The original search began at
2026-10-12T04:36:58.460552+00:00 and was running at the reviewed
observations; the [live record](status.json) provides subsequent events
and any stop time.

All earlier ordered prefix digests agree with their immutable receipts.
A memory-only manifest with decisive epoch nine selects the original
12,352-variable, 161,469-clause circuit and its earlier exact digest.
That selection test does not assert an actual terminal solver event.

The original [native replay preparation](ram_replay_preparation.md),
[six-through-eight extension](ram_replay_prefix_extension.md) and
[ninth-packet extension](ram_replay_prefix_nine.md) remain unchanged.
Their build receipt, original native source inputs and actual binaries
were rehashed. No new compiler, native protocol calibration, solver or
production replay was executed for this additive input review.
CaDiCaL-derived proof clauses remain in RAM.

Run the complete historical input checker from the repository root:

```sh
python3 -B proofs/T_7_2/ram_replay_verification/verify_prefix_ten.py
```

The optional `--packets` argument also authenticates the retained
approved packet bytes. This historical checker requires the original
native build, build receipt, native input versions and binaries committed
in the preparation binding. The public-only circuit reconstruction needs
none of those retained private inputs:

```sh
python3 -B code/T_7_2/reconstruct.py --epoch 10 \
  --output .work/reproduce/T_7_2/replay/epoch10_reconstruction.json
```

The [production replay instructions](reproduce.md) apply only after an
actual terminal result at its decisive epoch. This input review establishes
neither a refutation nor a new tensor-rank bound.
