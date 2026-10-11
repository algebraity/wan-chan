#!/usr/bin/env python3
"""Compile reviewed Lean artifacts into scratch and save a source-hashed audit.

This script verifies mathematical artifacts, not the SAT executable or the
Python encoder. Each new analytic constraint must still be reviewed by Agent3.
"""
import argparse
from datetime import datetime, timezone
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess

ROOT = Path(__file__).resolve().parents[2]
STANDARD_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
BASE_FILES = [
    "encoding_semantics/Gates.lean",
    "encoding_semantics/Quotient.lean",
    "encoding_semantics/Parity.lean",
    "encoding_semantics/BooleanField.lean",
    "summand_sorting/Sorting.lean",
    "summand_sorting/Comparator.lean",
    "rank_12_upper_bound/Witness.lean",
    "rank_12_upper_bound/F2Witness.lean",
    "contraction_rank_constraints/Contraction.lean",
]


def now():
    return datetime.now(timezone.utc).isoformat()


def recorded_path(path):
    try:
        return str(path.resolve().relative_to(ROOT))
    except ValueError:
        return str(path.resolve())


def accepted_check(check):
    """Apply the same axiom/admission policy to fresh and reused checks."""
    stdout, stderr = check.get("stdout", ""), check.get("stderr", "")
    axioms = {axiom.strip()
              for group in re.findall(r"depends on axioms:\s*\[([^\]]*)\]", stdout)
              for axiom in group.split(",") if axiom.strip()}
    return (check.get("exitcode") == 0 and
            check.get("source_unchanged_during_check") is True and
            bool(check.get("olean_sha256")) and
            not (axioms - STANDARD_AXIOMS) and
            "sorryAx" not in stdout + stderr and
            "declaration uses 'sorry'" not in stdout + stderr)


def dependency_order(names):
    """Order repository imports before consumers; external mathlib is pinned."""
    ordered, active, visited = [], set(), set()
    def visit(name):
        if name in visited:
            return
        if name in active:
            raise ValueError(f"cyclic repository import: {name}")
        active.add(name)
        source = ROOT / "lean/C_6_2" / name
        for imported in re.findall(r"^import\s+(C_6_2\.[A-Za-z0-9_.]+)", source.read_text(), re.MULTILINE):
            visit(imported.removeprefix("C_6_2.").replace(".", "/") + ".lean")
        active.remove(name)
        visited.add(name)
        ordered.append(name)
    for name in names:
        visit(name)
    return ordered


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--lean", type=Path,
                        default=ROOT / ".work/agent3/lean-4.34.1-linux/bin/lean")
    parser.add_argument("--mathlib", type=Path, default=ROOT / ".work/agent3/mathlib")
    parser.add_argument("--extra", action="append", default=[],
                        help="Extra reviewed Lean path relative to lean/C_6_2")
    parser.add_argument("--extra-only", action="store_true",
                        help="Reuse the previously checked, unchanged base modules")
    parser.add_argument("--base-audit", type=Path,
                        default=ROOT / "results/C_6_2/rank11/formal_verification.json")
    parser.add_argument("--recorded", type=Path,
                        help="Compile all repository dependencies of the packet artifacts in this retained status manifest")
    parser.add_argument("--reuse-audit", action="append", type=Path, default=[],
                        help="Reuse compilations only when source and compiled-output hashes both still match a checked audit")
    parser.add_argument("--output", type=Path,
                        default=ROOT / "results/C_6_2/rank11/formal_verification.json")
    args = parser.parse_args()
    for name in ("lean", "mathlib", "base_audit", "output", "recorded"):
        value = getattr(args, name)
        if value is not None:
            setattr(args, name, value.resolve())
    args.reuse_audit = [path.resolve() for path in args.reuse_audit]
    build = ROOT / ".work/agent1/formalizations/olean"
    build.mkdir(parents=True, exist_ok=True)
    paths = [build, args.mathlib / ".lake/build/lib/lean"]
    paths.extend(package / ".lake/build/lib/lean"
                 for package in sorted((args.mathlib / ".lake/packages").iterdir()))
    env = dict(os.environ, LEAN_PATH=":".join(str(path) for path in paths))
    version = subprocess.run([str(args.lean), "--version"], capture_output=True,
                             text=True, check=True).stdout.strip()
    mathlib_revision = subprocess.run(["git", "rev-parse", "HEAD"], cwd=args.mathlib,
                                      capture_output=True, text=True, check=True).stdout.strip()
    audit = {"started_utc": now(), "lean_version": version,
             "mathlib_revision": mathlib_revision, "checks": [],
             "scope": "Lean mathematical artifact compilation; source numbering and executable remain separate trust boundaries"}
    if args.extra_only:
        previous = json.loads(args.base_audit.read_text())
        if previous["status"] != "CHECKED" or previous["lean_version"] != version or previous["mathlib_revision"] != mathlib_revision:
            raise SystemExit("Base audit is incomplete or uses different tool versions")
        old_checks = {check["source"]: check for check in previous["checks"]}
        imported = []
        for name in BASE_FILES:
            source = ROOT / "lean/C_6_2" / name
            output = build / "C_6_2" / Path(name).with_suffix(".olean")
            check = old_checks.get(str(source.relative_to(ROOT)))
            if check is None or not accepted_check(check) or not output.is_file():
                raise SystemExit(f"Base module has no accepted compilation: {name}")
            if hashlib.sha256(source.read_bytes()).hexdigest() != check["source_sha256"]:
                raise SystemExit(f"Base source changed: {name}")
            if hashlib.sha256(output.read_bytes()).hexdigest() != check["olean_sha256"]:
                raise SystemExit(f"Base compiled artifact changed: {name}")
            imported.append({"source": check["source"],
                             "source_sha256": check["source_sha256"],
                             "olean_sha256": hashlib.sha256(output.read_bytes()).hexdigest()})
        audit["reused_base"] = {"audit": recorded_path(args.base_audit),
                                "audit_sha256": hashlib.sha256(args.base_audit.read_bytes()).hexdigest(),
                                "modules": imported}
    names = ([] if args.extra_only else BASE_FILES) + args.extra
    if args.recorded:
        recorded = json.loads(args.recorded.read_text())
        names.extend(artifact.removeprefix("lean/C_6_2/")
                     for packet in recorded["constraint_packets"]
                     for artifact in packet["lean_artifacts"]
                     if artifact.startswith("lean/C_6_2/") and artifact.endswith(".lean"))
        names.append("encoding_semantics/LinearForms.lean")
        names = dependency_order(names)
        if args.extra_only:
            names = [name for name in names if name not in BASE_FILES]
    reusable = {}
    for path in args.reuse_audit:
        previous = json.loads(path.read_text())
        if previous["status"] != "CHECKED" or previous["lean_version"] != version or previous["mathlib_revision"] != mathlib_revision:
            raise SystemExit(f"Cannot reuse audit with different or rejected tooling: {path}")
        for check in previous["checks"]:
            if accepted_check(check):
                reusable[check["source"]] = (path, check)
    audit["reused_compilations"] = []
    for name in names:
        source = ROOT / "lean/C_6_2" / name
        digest = hashlib.sha256(source.read_bytes()).hexdigest()
        output = build / "C_6_2" / Path(name).with_suffix(".olean")
        output.parent.mkdir(parents=True, exist_ok=True)
        old = reusable.get(str(source.relative_to(ROOT)))
        if old and old[1]["source_sha256"] == digest and output.is_file() and hashlib.sha256(output.read_bytes()).hexdigest() == old[1]["olean_sha256"]:
            path, check = old
            audit["reused_compilations"].append({"source": check["source"],
                "source_sha256": digest, "olean_sha256": check["olean_sha256"],
                "audit": recorded_path(path),
                "audit_sha256": hashlib.sha256(path.read_bytes()).hexdigest()})
            print(f"reused checked {name}", flush=True)
            continue
        command = [str(args.lean), "-j1", "-o", str(output), str(source)]
        started = now()
        result = subprocess.run(command, cwd=ROOT, env=env, capture_output=True, text=True)
        unchanged = digest == hashlib.sha256(source.read_bytes()).hexdigest()
        printed_axioms = sorted({axiom.strip()
                                 for group in re.findall(r"depends on axioms:\s*\[([^\]]*)\]", result.stdout)
                                 for axiom in group.split(",") if axiom.strip()})
        check = {"source": str(source.relative_to(ROOT)), "source_sha256": digest,
                 "command": command, "exitcode": result.returncode,
                 "source_unchanged_during_check": unchanged,
                 "printed_axiom_dependencies": printed_axioms,
                 "olean_sha256": hashlib.sha256(output.read_bytes()).hexdigest() if result.returncode == 0 else None,
                 "stdout": result.stdout, "stderr": result.stderr,
                 "started_utc": started,
                 "checked_utc": now()}
        audit["checks"].append(check)
        if not accepted_check(check):
            audit["status"] = "REJECTED"
            audit["stopped_utc"] = now()
            args.output.write_text(json.dumps(audit, indent=2)+"\n")
            raise SystemExit(f"Formal artifact rejected: {name}")
        print(f"checked {name}", flush=True)
    audit["status"] = "CHECKED"
    audit["stopped_utc"] = now()
    temporary = args.output.with_suffix(".json.tmp")
    temporary.write_text(json.dumps(audit, indent=2)+"\n")
    temporary.replace(args.output)
