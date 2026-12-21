# Saved sl3(F2) work and replay layout

The certified ordinary tensor-rank interval is18–19. Exact rank is unresolved. The study is winding down at the user's request; its final Lean/CDCL endpoint and final consistency audit are still pending. See [WIND_DOWN.md](WIND_DOWN.md).

WAN-CHAN contains the usual per-algebra code/sl3_F_2, proofs/sl3_F_2, lean/sl3_F_2, results/sl3_F_2, references/sl3_F_2 and data/sl3_F_2 directories. They preserve the corresponding original algebra files, including completed, rejected and source-only work. Initial component copying completed without errors. All28,048 regular files in code, proofs, Lean, references and data now match by SHA256, with exact directory/link records and no missing or extra paths in those five components. The latest H11 parent and all31 frozen files, both decomposition data files and the global unconditional Lean receipt also match. See [the static-copy record](CANONICAL_STATIC_COPY_VERIFICATION_20261016.json). The preliminary results audit also matched all 2,101 static regular files (219,650,223 bytes). Its only three changing files were live process-status heartbeats; dated, byte-verified snapshots of those files are saved separately. The original differing audit is retained alongside the matching static manifests. See [the results-snapshot record](CANONICAL_RESULTS_SNAPSHOT_VERIFICATION_20261016.json). Mutable results and the full standalone snapshot still require final synchronization after the agreed endpoint.

The complete standalone research tree, including shared code/verification and code/sat, shared Lean modules and build support, the legacy research directory and all .work notes/objects/attempts, is being saved at:

    /hdd/math/wan-chan-ranks/.work/sl3_F_2/standalone_archive_20261016/

It preserves the original repository-relative layout. For historical replay use the original complete repository or that completed standalone snapshot; the standard per-algebra directories alone do not duplicate every shared support path. Some historical launchers name the original absolute repository path; inspect their documented invocation before resuming. Keep all frozen source bytes unchanged and distinguish their later result receipts from prospective README wording.

In a scratch WAN-CHAN checkout, restore the generated algebra-specific Lean sources and receipts at their original paths. The shared modules and replay tools still come from the standalone tree above. [Source pack instructions](../../lean/README.md).

```sh
python3 lean/source_packs.py restore sl3_F_2 --into .
```

The initial standalone copy is not yet a final consistent archive while existing jobs continue. Its _ARCHIVE_STATUS.json and the preservation records under the original .work/sl3_F_2/wind_down_preservation_20261016/ describe the exact phase. A final sync and full checksum comparison remain required after the agreed endpoint. The saved verify_preserved_tree.py compares ordinary files and link targets without opening IPC objects or following links; generated inventory reports are excluded from their own input tree.

Protected RAM proof, axiom and log streams remain in their existing evidence holders. They are not copied to disk or independently rehashed by preservation work. Symlinks are copied as links. Holder identities, metadata and regeneration/replay recipes are preserved; no release marker is created. No Git commit or push is performed.

A preliminary full-tree checksum audit is queued behind the original archive copy. It will first synchronize the changes made during copying, then compare ordinary files and symlink records, and retain all differences for review. It launches no research, sends no signals, and does not replace the final consistency pass after the agreed endpoint. The [queued-audit record](../../.work/sl3_F_2/wind_down_preservation_20261016/preliminary_audit_queue.json) identifies the exact worker and phase.
