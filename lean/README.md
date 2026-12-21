# Verification packs

WAN-CHAN stores large generated Lean files, proof inputs and verification
records in packs under `lean/packs/`, `proofs/packs/` and `results/packs/`.
A pack contains a compressed tar archive
(`.tar.zst`) and a companion manifest (`.json.zst`). The manifest records
the archive's SHA-256 checksum along with each file's original path and
checksum.

## When to restore a pack

Use the compact checkout for baseline encoding, search, and native
witness checks. The baseline sources and the records needed to start a
search are available directly. [Project quick start](../README.md#quick-start).

Restore the packs for your target when a Lean proof imports a packed
module or a certificate replay needs a packed file. The restore step
places those files where the existing checkers and proof links expect to
find them.

## Restore and verify a result

Use Python 3 and `zstd`. From the root of a scratch checkout of the same
revision, restore the binary polynomial multiplication verification inputs.

```sh
for tree in lean proofs results; do
  python3 lean/source_packs.py restore P_6_2 --tree "$tree" --into .
done
```

The restore command checks the archive and each extracted file against the
manifest. You can run it again to fill in missing files. It stops on a
conflict if an existing file has different contents.

Use the pack name for your target, then follow its verification guide
for the pinned Lean toolchain and mathematics library (mathlib), and for
the checker commands.

| Target | Packs | Verification guide |
| --- | --- | --- |
| `P_6_2` | Generated Lean modules, certificate data and audit records | [Rank-17 verification](../results/P_6_2/rank_17_certification/reproduce.md) |
| `P_6_3` | Generated Lean support tables | [Rank-15 verification](../results/P_6_3/rank_15_certification/reproduce.md) |

The pack command defaults to the `lean` tree. Select `--tree proofs`
or `--tree results` to work with the other archives.

To copy a complete Lean subtree to another directory, use
`--include-loose` to include the files already present in the checkout.
Run result verifiers in a checkout that also contains the matching code,
result records, and dependencies.

```sh
python3 lean/source_packs.py restore P_6_2 --include-loose --into .work/lean-replay
```

## Update a pack

Read the manifest with `zstd -dc lean/packs/P_6_2.json.zst`. Its `files`
object lists the paths currently in the pack. In an expanded checkout, put
the updated list in a text file with one repository-relative path per line.

Create the replacement archive and manifest in a fresh output directory.

```sh
python3 lean/source_packs.py create P_6_2 --files-from path-list.txt --output .work/new-lean-packs
```

Restore the replacement in a scratch checkout with
`--pack-dir .work/new-lean-packs` and rerun the result checks. Version the
archive and manifest together with any changes to the generator.
