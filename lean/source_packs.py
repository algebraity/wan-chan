#!/usr/bin/env python3
"""Create deterministic archives of verification inputs and restore their original paths."""

import argparse
import hashlib
import io
import json
import os
from pathlib import Path, PurePosixPath
import re
import subprocess
import tarfile
import tempfile


ROOT = Path(__file__).resolve().parents[1]
TREES = ("lean", "proofs", "results")


def algebra_name(name):
    if not re.fullmatch(r"[A-Za-z0-9_]+", name):
        raise argparse.ArgumentTypeError("expected a Lean algebra directory name")
    return name


def member_path(tree, algebra, name):
    path = PurePosixPath(name)
    if (path.parts[:2] != (tree, algebra) or len(path.parts) < 3
            or ".." in path.parts or path.as_posix() != name):
        raise ValueError(f"invalid path in {tree}/{algebra} pack: {name}")
    return path


def stream_sha256(source, destination=None):
    checksum = hashlib.sha256()
    for block in iter(lambda: source.read(1 << 20), b""):
        checksum.update(block)
        if destination is not None:
            destination.write(block)
    return checksum.hexdigest()


def file_sha256(path):
    with path.open("rb") as source:
        return stream_sha256(source)


def create_pack(tree, algebra, paths, output):
    paths = sorted({member_path(tree, algebra, name) for name in paths})
    if not paths:
        raise ValueError("cannot create an empty source pack")
    output.mkdir(parents=True, exist_ok=True)
    archive = output / f"{algebra}.tar.zst"
    manifest = output / f"{algebra}.json.zst"
    if archive.exists() or manifest.exists():
        raise ValueError(f"choose a new pack output directory: {output}")
    hashes = {}
    with tempfile.TemporaryDirectory(dir=output) as temporary:
        packed = Path(temporary) / archive.name
        with packed.open("wb") as stream, subprocess.Popen(
            ["zstd", "-q", "-T2", "-9", "--long=27", "-c"],
            stdin=subprocess.PIPE, stdout=stream,
        ) as compressor:
            with compressor.stdin, tarfile.open(fileobj=compressor.stdin, mode="w|") as tar:
                for path in paths:
                    source = ROOT / path
                    if not source.is_file() or source.resolve() != source:
                        raise ValueError(f"expected a regular checkout file: {source}")
                    data = source.read_bytes()
                    name = path.as_posix()
                    hashes[name] = hashlib.sha256(data).hexdigest()
                    member = tarfile.TarInfo(name)
                    member.size = len(data)
                    tar.addfile(member, io.BytesIO(data))
            if compressor.wait() != 0:
                raise ValueError(f"zstd could not write {archive.name}")
        metadata = {"archive_sha256": file_sha256(packed), "files": hashes}
        pending = Path(temporary) / manifest.name
        with pending.open("wb") as stream:
            subprocess.run(
                ["zstd", "-q", "-c"], input=(json.dumps(metadata, indent=2) + "\n").encode(),
                stdout=stream, check=True,
            )
        os.link(packed, archive)
        os.link(pending, manifest)
    print(f"Packed {algebra}: {len(hashes)} files, {archive.stat().st_size} bytes")


def publish_file(destination, path, source, checksum):
    target = destination / path
    if target.resolve() != target:
        raise ValueError(f"refusing to restore through a symlink: {target}")
    if target.exists():
        if stream_sha256(source) != checksum:
            raise ValueError(f"file checksum differs: {path}")
        if file_sha256(target) != checksum:
            raise ValueError(f"existing file differs from the restore input: {target}")
        return
    target.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile(dir=target.parent) as pending:
        if stream_sha256(source, pending) != checksum:
            raise ValueError(f"file checksum differs: {path}")
        pending.flush()
        try:
            os.link(pending.name, target)
        except FileExistsError:
            if file_sha256(target) != checksum:
                raise ValueError(f"existing file differs from the restore input: {target}")


def restore_pack(tree, algebra, destination, pack_dir, include_loose):
    destination = destination.resolve()
    archive = pack_dir / f"{algebra}.tar.zst"
    manifest = pack_dir / f"{algebra}.json.zst"
    metadata = json.loads(subprocess.check_output(["zstd", "-q", "-dc", str(manifest)]))
    hashes = metadata["files"]
    if file_sha256(archive) != metadata["archive_sha256"]:
        raise ValueError(f"archive checksum differs: {archive}")
    pending = set(hashes)
    with subprocess.Popen(
        ["zstd", "-q", "-d", "--long=27", "-c", str(archive)],
        stdout=subprocess.PIPE,
    ) as decompressor:
        with decompressor.stdout as stream:
            with tarfile.open(fileobj=stream, mode="r|") as tar:
                for member in tar:
                    path = member_path(tree, algebra, member.name)
                    if not member.isfile() or member.name not in pending:
                        raise ValueError(f"unexpected archive entry: {member.name}")
                    with tar.extractfile(member) as source:
                        publish_file(destination, path, source, hashes[member.name])
                    pending.remove(member.name)
            while stream.read(1 << 20):
                pass
        if decompressor.wait() != 0 or pending:
            raise ValueError(f"incomplete source pack: {archive}")
    if include_loose and destination != ROOT:
        for source in (ROOT / tree / algebra).rglob("*"):
            if source.is_file() and not source.is_symlink():
                path = source.relative_to(ROOT)
                if path.as_posix() not in hashes:
                    checksum = file_sha256(source)
                    with source.open("rb") as stream:
                        publish_file(destination, path, stream, checksum)
    print(f"Restored and checked {len(hashes)} {tree}/{algebra} files in {destination}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="command", required=True)
    create = commands.add_parser("create", help="archive a list of repository-relative files")
    create.add_argument("algebra", type=algebra_name)
    create.add_argument("--files-from", type=Path, required=True)
    create.add_argument("--output", type=Path, required=True)
    create.add_argument("--tree", choices=TREES, default="lean")
    restore = commands.add_parser("restore", help="verify and restore source packs")
    restore.add_argument("algebras", metavar="algebra", type=algebra_name, nargs="+")
    restore.add_argument("--into", type=Path, required=True, help="destination repository root")
    restore.add_argument("--include-loose", action="store_true",
                         help="also copy unpacked files for each selected algebra")
    restore.add_argument("--pack-dir", type=Path, help="source pack directory")
    restore.add_argument("--tree", choices=TREES, default="lean")
    args = parser.parse_args()
    try:
        if args.command == "create":
            create_pack(args.tree, args.algebra, args.files_from.read_text().splitlines(), args.output)
        else:
            for algebra in args.algebras:
                pack_dir = args.pack_dir or ROOT / args.tree / "packs"
                restore_pack(args.tree, algebra, args.into, pack_dir, args.include_loose)
    except (OSError, ValueError, subprocess.CalledProcessError, tarfile.TarError) as error:
        parser.exit(1, f"{error}\n")


if __name__ == "__main__":
    main()
