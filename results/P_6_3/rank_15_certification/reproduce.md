# Reproducing the exact ordinary rank of P_6(3)

Run commands from the repository root. Generated inputs, logs and objects
belong in ignored `.work`; derived clausal proof bytes stay in RAM.
The [summary](../SUMMARY.md) explains the actual mathematical statement,
historical search, completed new certificate and implementation boundaries.

In a scratch checkout, restore the generated Lean data first.
[Source pack instructions](../../../lean/README.md).

```sh
python3 lean/source_packs.py restore P_6_3 --into .
```

## Unconditional mathematical theorem

The verifier defaults to the retained Lean 4.34.1 installation and pinned
mathlib; `--lean` and `--mathlib` can point to matching installations.
Its default authenticates successful retained source/object checks and
freshly compiles the semantic and final endpoints into an isolated closure.
Write new audits to scratch so historical packet hashes remain valid:

```sh
python3 code/P_6_3/verify_rank15_release.py \
  --build .work/reproduction/P_6_3/olean \
  --output .work/reproduction/P_6_3/formal_verification.json
```

Use `--fresh` to compile all 431 repository dependencies without object
reuse. Add `--kernel-replay` to have `leanchecker --fresh` reconstruct and
check imported declarations in a fresh kernel environment as well.
The complete rank endpoint prints axiom reports for `no_fourteen`, both
arbitrary-length lower bounds and both exact-fifteen specifications.
Only the three standard logical axioms are accepted.
The recorded broad full-library replay was stopped as optional and is not
claimed to have passed; [release_semantics.md](../../../lean/P_6_3/rank_15_certification/release_semantics.md)
identifies the completed required checks.

The matching [analytic review](../../../proofs/P_6_3/rank_15_certification/analytic_release_review.md)
and [final Lean statement](../../../lean/P_6_3/rank_15_certification/Complete.lean)
connect these checks to arbitrary ordinary full polynomial multiplication.
The upper witness has an independent exhaustive checker:

```sh
python3 proofs/P_6_3/rank_15_upper_bound/verify.py --exhaustive
```

## Completed numeric certificate

Reconstruct exactly the final 35,122-variable, 162,485-clause input:

```sh
python3 code/P_6_3/reconstruct.py \
  --manifest results/P_6_3/rank14_certification/status.json \
  --output .work/reproduction/P_6_3/reconstruction.json
```

All original clause generators, current mathematical sources, seven packet
hashes, counts and final input hash must match. If retained private packets
are available, add `--packets .work/agent1/P_6_3/final_certification/packets`
to compare their complete original bytes too.

Build the independent checker and replay driver and stream a fresh
refutation into RAM checking:

```sh
bash code/P_6_3/build_replay.sh
python3 code/P_6_3/stream_verify.py \
  --manifest results/P_6_3/rank14_certification/status.json \
  --seconds 0 \
  --output .work/reproduction/P_6_3/independent_ram_verification.json
```

The build uses CaDiCaL 3.0.1 at its retained local installation;
`CADICAL_DIR` may point to another matching source/build tree. Zero seconds
means unlimited. Acceptance requires solver result 20, independent checker
exit 0, all authenticated originals and a checked global empty clause.
The driver also enables CaDiCaL inline RAM checking. Core dumps are disabled;
derived clauses and failed-checker clause diagnostics are never persisted.
The retained [successful replay](../rank14_certification/independent_ram_verification.json)
and [reconstruction](../rank14_certification/reconstruction.json) supply the
expected counts and artifact bindings.

Every literal calibration can also be rerun using the eight
`code/P_6_3/audit_*.py` scripts listed in
[emitter_verification.json](emitter_verification.json). The independent
label audit verifies the retained actual Lean digit/class table, all 7,322
ordered clauses, all label assignments and all fourteen-position masks.

## A new incremental search and replay

To repeat the full one-worker sequence, select new scratch and result
directories; the helper refuses to overwrite a prior terminal certificate:

```sh
python3 code/P_6_3/certify_rank14.py \
  --scratch .work/reproduction/P_6_3/search \
  --output .work/reproduction/P_6_3/search_result
```

It authenticates the complete closed formal sources and literal map,
reconstructs the six historical packets, constructs the approved seventh
packet, and adds all of them to one persistent new worker. Each addition
is published after the preceding solve interval to avoid duplicate queued
run commands. It then records exact reconstruction and runs independent
RAM replay. The original successful run's
[maintenance record](../rank14_certification/protocol_maintenance.json)
documents the no-restart repair needed before that sequencing change.
The [helper revision record](../rank14_certification/tooling_revision.json)
authenticates the exact initially executed helper and the current sequencing
and Markdown-publication changes. The mathematical generators and search
and replay drivers remain unchanged.

The original twenty-worker portfolio was already absent at resumption.
Its [archived observation](../rank14/process_observation.json) records that
absence and leaves the unrecorded exact stop time unknown. Neither helper
claims that the final one-worker run resumed those old processes.
Do not edit frozen earlier source/artifact files to repair historical prose;
the analytic release addendum supplies the current status reconciliation.
