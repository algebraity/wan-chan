#!/usr/bin/env python3
"""Fresh public Lean checking with explicit, hash-authenticated optional reuse."""
import argparse
from datetime import datetime, timezone
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess

ROOT = Path(__file__).resolve().parents[2]
STANDARD = {"propext", "Classical.choice", "Quot.sound"}
BASE = ["P_6_2/encoding_semantics/Complete.lean"]


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def now():
    return datetime.now(timezone.utc).isoformat()


def accepted(check):
    output = check.get("stdout", "") + check.get("stderr", "")
    axioms = {a.strip() for group in re.findall(
        r"depends on axioms:\s*\[([^\]]*)\]", output)
        for a in group.split(",") if a.strip()}
    return (check.get("exitcode") == 0 and
            check.get("source_unchanged_during_check") is True and
            bool(check.get("olean_sha256")) and not axioms - STANDARD and
            "sorryAx" not in output and "declaration uses 'sorry'" not in output)


def dependencies(names):
    ordered, visited, active = [], set(), set()
    def visit(name):
        if name in visited:
            return
        if name in active:
            raise ValueError(f"cyclic repository import: {name}")
        active.add(name)
        source = ROOT / "lean" / name
        for line in re.findall(r"^import\s+([^\n]+)", source.read_text(), re.M):
            for imported in line.split():
                if imported.startswith(("P_6_2.",)):
                    visit(imported.replace(".", "/") + ".lean")
        active.remove(name)
        visited.add(name)
        ordered.append(name)
    for name in names:
        visit(name)
    return ordered


def main():
    p = argparse.ArgumentParser()
    p.add_argument("--lean", type=Path,
                   default=ROOT / ".work/agent3/lean-4.34.1-linux/bin/lean")
    p.add_argument("--mathlib", type=Path, default=ROOT / ".work/agent3/mathlib")
    p.add_argument("--build", type=Path,
                   default=ROOT / ".work/agent3/P_6_2/olean",
                   help="Isolated output object directory")
    p.add_argument("--extra", action="append", default=[],
                   help="Additional source relative to lean, including its algebra prefix")
    p.add_argument("--recorded", type=Path,
                   help="Compile the dependencies of every recorded packet artifact")
    p.add_argument("--reuse-audit", action="append", type=Path, default=[])
    p.add_argument("--max-rec-depth", type=int, default=100000,
                   help="Lean elaboration recursion limit, including literal finite-data exports")
    p.add_argument("--max-heartbeats", type=int, default=0,
                   help="Lean heartbeat budget; zero uses no heartbeat limit")
    p.add_argument("--output", type=Path,
                   default=ROOT / ".work/agent3/P_6_2/formal_verification.json")
    args = p.parse_args()
    if args.max_rec_depth <= 0 or args.max_heartbeats < 0:
        p.error("--max-rec-depth must be positive and --max-heartbeats must be nonnegative")
    lean, mathlib, destination = args.lean.resolve(), args.mathlib.resolve(), args.output.resolve()
    build = args.build.resolve()
    build.mkdir(parents=True, exist_ok=True)
    paths = [build, mathlib / ".lake/build/lib/lean"]
    paths.extend(x / ".lake/build/lib/lean"
                 for x in sorted((mathlib / ".lake/packages").iterdir()))
    env = dict(os.environ, LEAN_PATH=":".join(map(str, paths)))
    version = subprocess.run([str(lean), "--version"], capture_output=True,
                             text=True, check=True).stdout.strip()
    revision = subprocess.run(["git", "rev-parse", "HEAD"], cwd=mathlib,
                              capture_output=True, text=True, check=True).stdout.strip()
    audit = {"started_utc": now(), "lean_version": version,
             "mathlib_revision": revision, "checks": [], "reused_compilations": [],
             "lean_resource_options": {"maxRecDepth": args.max_rec_depth,
                                       "maxHeartbeats": args.max_heartbeats},
             "scope": "Mathematical Lean sources and objects; executable numbering remains a separately reviewed implementation"}
    reuse = {}
    for path in args.reuse_audit:
        path = path.resolve()
        old = json.loads(path.read_text())
        if (old.get("status"), old.get("lean_version"), old.get("mathlib_revision")) != ("CHECKED", version, revision):
            raise ValueError(f"incompatible or incomplete audit: {path}")
        for check in old.get("checks", []):
            if accepted(check):
                reuse[check["source"]] = (check, path)
    names = BASE + args.extra
    if args.recorded:
        manifest = json.loads(args.recorded.read_text())
        names += [str(Path(a).relative_to("lean"))
                  for packet in manifest["constraint_packets"]
                  for a in packet["lean_artifacts"] if a.endswith(".lean")]
    failed = False
    for name in dependencies(names):
        source = ROOT / "lean" / name
        output = build / Path(name).with_suffix(".olean")
        output.parent.mkdir(parents=True, exist_ok=True)
        relative = str(source.relative_to(ROOT))
        source_hash = digest(source)
        cached = reuse.get(relative)
        if cached:
            check, path = cached
            obj = Path(check["command"][check["command"].index("-o") + 1])
            if not obj.is_absolute():
                obj = ROOT / obj
            if (check["source_sha256"] == source_hash and obj.is_file() and
                    digest(obj) == check["olean_sha256"]):
                if obj.resolve() != output.resolve():
                    shutil.copyfile(obj, output)
                audit["reused_compilations"].append({"source": relative,
                    "source_sha256": source_hash, "olean_sha256": digest(output),
                    "audit": str(path.relative_to(ROOT)) if path.is_relative_to(ROOT) else str(path),
                    "audit_sha256": digest(path)})
                print("reused", name, flush=True)
                continue
        command = [str(lean), "-j1", f"-DmaxRecDepth={args.max_rec_depth}",
                   f"-DmaxHeartbeats={args.max_heartbeats}", "-o", str(output), str(source)]
        started = now()
        run = subprocess.run(command, cwd=ROOT, env=env, capture_output=True, text=True)
        check = {"source": relative, "source_sha256": source_hash,
                 "command": command, "exitcode": run.returncode,
                 "started_utc": started, "checked_utc": now(),
                 "source_unchanged_during_check": digest(source) == source_hash,
                 "olean_sha256": digest(output) if run.returncode == 0 and output.is_file() else None,
                 "stdout": run.stdout, "stderr": run.stderr}
        audit["checks"].append(check)
        if not accepted(check):
            failed = True
            print("failed", name, flush=True)
            break
        print("checked", name, flush=True)
    audit.update(status="FAILED" if failed else "CHECKED", stopped_utc=now())
    destination.parent.mkdir(parents=True, exist_ok=True)
    temporary = destination.with_suffix(".tmp")
    temporary.write_text(json.dumps(audit, indent=2) + "\n")
    temporary.replace(destination)
    return int(failed)


if __name__ == "__main__":
    raise SystemExit(main())
