#!/usr/bin/env python3
"""Authenticate every repository import, then freshly check rank-15 endpoints.

Default reuse requires a retained successful source/object audit and matching
SHA-256 hashes. --fresh recompiles the entire closure without object reuse.
--kernel-replay also rechecks all imported proof declarations in one fresh
kernel environment, detecting an inconsistent combination of cached imports.
Only scratch objects are written; the selected output is a reviewable audit.
"""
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
TARGETS = ["P_6_3/rank_15_certification/Complete.lean",
           "P_6_3/factor_class_capacity/Complete.lean"]
# Recheck mathematical interfaces, the formerly unaudited index leaf, and both
# endpoints even when all their old source/object hashes match.
RECHECK = {
    "P_6_3/encoding_semantics/Polynomial.lean",
    "P_6_3/encoding_semantics/LinearForms.lean",
    "P_6_3/encoding_semantics/ZeroPadding.lean",
    "P_6_3/four_evaluation_product_normalization/Shape.lean",
    "P_6_3/support_classification_capacity/ClassificationSupport.lean",
    "P_6_3/sorted_factor_classification/Bridge.lean",
    "P_6_3/natural_pair_annihilation_check/FiniteIndices.lean",
    "P_6_3/same_color_support_rank_15/CompleteSupport.lean",
    "P_6_3/rank_15_certification/Conditional.lean",
    *TARGETS,
}


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def now():
    return datetime.now(timezone.utc).isoformat()


def axioms(output):
    return {a.strip() for group in re.findall(
        r"depends on axioms:\s*\[([^\]]*)\]", output)
        for a in group.split(",") if a.strip()}


def acceptable(check):
    output = check.get("stdout", "") + check.get("stderr", "")
    return (check.get("exitcode") == 0 and
            check.get("source_unchanged_during_check") is True and
            not axioms(output) - STANDARD and
            "sorryAx" not in output and "declaration uses 'sorry'" not in output)


def closure(names):
    ordered, visited, active = [], set(), set()
    def visit(name):
        if name in visited:
            return
        if name in active:
            raise ValueError(f"cyclic repository import: {name}")
        active.add(name)
        source = ROOT / "lean" / name
        for line in re.findall(r"^import\s+([^\n]+)", source.read_text(), re.M):
            for module in line.split():
                if module.startswith("P_6_3."):
                    visit(module.replace(".", "/") + ".lean")
        active.remove(name)
        visited.add(name)
        ordered.append(name)
    for name in names:
        visit(name)
    return ordered


def audited_checks():
    found = {}
    def walk(value, path):
        if isinstance(value, dict):
            if {"source", "source_sha256", "exitcode"} <= value.keys():
                found.setdefault(value["source"], []).append((path, value))
            for entry in value.values():
                walk(entry, path)
        elif isinstance(value, list):
            for entry in value:
                walk(entry, path)
    for directory in (ROOT / "lean/P_6_3", ROOT / "results/P_6_3"):
        for path in sorted(directory.rglob("*.json")):
            walk(json.loads(path.read_text()), path)
    return found


def audited_object(check):
    name = check.get("object") or check.get("olean")
    command = check.get("command", [])
    if not name and "-o" in command:
        name = command[command.index("-o") + 1]
    return ROOT / name if name else None


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--fresh", action="store_true")
    p.add_argument("--kernel-replay", action="store_true")
    p.add_argument("--lean", type=Path,
                   default=ROOT / ".work/agent3/lean-4.34.1-linux/bin/lean")
    p.add_argument("--mathlib", type=Path, default=ROOT / ".work/agent3/mathlib")
    p.add_argument("--build", type=Path,
                   default=ROOT / ".work/agent3/P_6_3_release/olean")
    p.add_argument("--output", type=Path,
                   default=ROOT / "lean/P_6_3/rank_15_certification/release_verification.json")
    args = p.parse_args()
    lean, mathlib, build = args.lean.resolve(), args.mathlib.resolve(), args.build.resolve()
    output = args.output.resolve()
    build.mkdir(parents=True, exist_ok=True)
    paths = [build, mathlib / ".lake/build/lib/lean"]
    paths.extend(x / ".lake/build/lib/lean"
                 for x in sorted((mathlib / ".lake/packages").iterdir()))
    env = dict(os.environ, LEAN_PATH=":".join(map(str, paths)))
    version = subprocess.check_output([str(lean), "--version"], text=True).strip()
    revision = subprocess.check_output(["git", "rev-parse", "HEAD"],
                                       cwd=mathlib, text=True).strip()
    names = closure(TARGETS)
    audits = {} if args.fresh else audited_checks()
    audit = {"status": "RUNNING", "started_utc": now(), "lean_version": version,
             "lean_binary_sha256": digest(lean), "mathlib_revision": revision,
             "verifier": str(Path(__file__).resolve().relative_to(ROOT)),
             "verifier_sha256": digest(Path(__file__)), "fresh_all": args.fresh,
             "repository_import_count": len(names), "targets": TARGETS,
             "build": str(build), "checks": [], "reused_compilations": [],
             "scope": "Complete transitive public Lean import closure; standard axioms only. "
                      "Every reused source/object is authenticated. Endpoints are freshly "
                      "compiled against this isolated closure. This audit makes no CDCL claim."}
    snapshots = {}
    failed = False
    try:
        for name in names:
            source = ROOT / "lean" / name
            relative = str(source.relative_to(ROOT))
            source_hash = digest(source)
            obj = build / Path(name).with_suffix(".olean")
            obj.parent.mkdir(parents=True, exist_ok=True)
            selected = None
            if name not in RECHECK:
                for path, check in audits.get(relative, []):
                    old_object = audited_object(check)
                    old_hash = check.get("object_sha256") or check.get("olean_sha256")
                    if (acceptable(check) and check["source_sha256"] == source_hash and
                            old_object and old_object.is_file() and old_hash and
                            digest(old_object) == old_hash):
                        selected = path, check, old_object, old_hash
                        break
            if selected:
                path, check, old_object, old_hash = selected
                if old_object.resolve() != obj.resolve():
                    shutil.copyfile(old_object, obj)
                audit["reused_compilations"].append({"source": relative,
                    "source_sha256": source_hash, "object": str(obj.relative_to(ROOT)),
                    "object_sha256": digest(obj),
                    "original_object": str(old_object.relative_to(ROOT)),
                    "original_audit": str(path.relative_to(ROOT)),
                    "original_audit_sha256": digest(path),
                    "printed_axioms": sorted(axioms(check.get("stdout", "") +
                                                    check.get("stderr", "")))})
                print("authenticated", name, flush=True)
            else:
                command = [str(lean), "-j1", "-o", str(obj), str(source)]
                started = now()
                run = subprocess.run(command, cwd=ROOT, env=env,
                                     capture_output=True, text=True)
                check = {"source": relative, "source_sha256": source_hash,
                    "source_sha256_after": digest(source),
                    "source_unchanged_during_check": digest(source) == source_hash,
                    "command": command, "exitcode": run.returncode,
                    "started_utc": started, "finished_utc": now(),
                    "object": str(obj.relative_to(ROOT)),
                    "object_sha256": digest(obj) if run.returncode == 0 and obj.is_file() else None,
                    "stdout": run.stdout, "stderr": run.stderr}
                audit["checks"].append(check)
                if not acceptable(check) or not check["object_sha256"]:
                    raise RuntimeError(f"Lean check failed: {name}\n{run.stdout}\n{run.stderr}")
                # Endpoints already contain named #print axioms commands. Check
                # those commands really produced a report for the exact theorem.
                if name == TARGETS[0]:
                    required = ["no_fourteen", "ordinary_coefficient_rank_at_least_fifteen",
                                "ordinary_full_polynomial_rank_at_least_fifteen",
                                "ordinary_rank_exact_fifteen", "full_polynomial_rank_exact_fifteen"]
                    for theorem in required:
                        if f"TanukiP63.RankFifteenCertification.Complete.{theorem}' depends on axioms:" not in run.stdout:
                            raise RuntimeError(f"Missing axiom report for {theorem}")
                print("freshly checked", name, flush=True)
            snapshots[relative] = (source_hash, str(obj), digest(obj))
        changed = [name for name, (sha, obj, objsha) in snapshots.items()
                   if digest(ROOT / name) != sha or digest(Path(obj)) != objsha]
        if changed:
            raise RuntimeError(f"Source/object changed during closure audit: {changed}")
        audit["all_sources_and_objects_unchanged_during_audit"] = True
        if args.kernel_replay:
            # The helper contains only imports; its environment is the union of
            # both endpoints. No new mathematical statement or axiom is added.
            helper = build.parent / "ReleaseEndpoints.lean"
            helper.write_text("".join("import " + name[:-5].replace("/", ".") + "\n"
                                      for name in TARGETS))
            helper_object = build / "ReleaseEndpoints.olean"
            command = [str(lean), "-j1", "-o", str(helper_object), str(helper)]
            subprocess.run(command, cwd=build.parent, env=env, check=True,
                           capture_output=True, text=True)
            checker = lean.parent / "leanchecker"
            checker_env = dict(env, PATH=str(lean.parent) + os.pathsep + env.get("PATH", ""))
            command = [str(checker), "--fresh", "--verbose", "ReleaseEndpoints"]
            print("replaying all imported declarations into a fresh kernel environment", flush=True)
            started = now()
            run = subprocess.run(command, cwd=build.parent, env=checker_env,
                                 capture_output=True, text=True)
            audit["kernel_replay"] = {"command": command,
                "checker_sha256": digest(checker), "helper_source_sha256": digest(helper),
                "helper_object_sha256": digest(helper_object),
                "started_utc": started, "finished_utc": now(),
                "exitcode": run.returncode, "stdout": run.stdout, "stderr": run.stderr,
                "scope": "All safe nonpartial declarations in the combined imported environment "
                         "are replayed from an empty environment by Lean's kernel. This is "
                         "the same kernel implementation, not an independently implemented prover."}
            if run.returncode != 0:
                raise RuntimeError(f"Fresh kernel replay failed:\n{run.stdout}\n{run.stderr}")
            changed = [name for name, (sha, obj, objsha) in snapshots.items()
                       if digest(ROOT / name) != sha or digest(Path(obj)) != objsha]
            if changed:
                raise RuntimeError(f"Source/object changed during kernel replay: {changed}")
    except Exception as exc:
        failed = True
        audit["failure"] = str(exc)
        print(str(exc), flush=True)
    audit.update(status="FAILED" if failed else "CHECKED", finished_utc=now(),
                 standard_axioms=sorted(STANDARD))
    output.parent.mkdir(parents=True, exist_ok=True)
    temporary = output.with_suffix(".tmp")
    temporary.write_text(json.dumps(audit, indent=2) + "\n")
    temporary.replace(output)
    return int(failed)


if __name__ == "__main__":
    raise SystemExit(main())
