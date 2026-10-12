#!/usr/bin/env python3
"""Freshly kernel-check the complete public ordinary P_6(2) rank-17 closure.

This entry point uses no retained project objects or private proof audits.
The matching Lean installation and built mathlib can be supplied explicitly.
The independent upper-witness check is recorded as native corroboration.
"""
import argparse
from datetime import datetime, timezone
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[2]
VERSION = "Lean (version 4.34.1, x86_64-unknown-linux-gnu, commit 5045d0056413266e57c625dcd7c365b10e377c52, Release)"
MATHLIB = "d13f23b723b8a846827a245b89c10fc7d3f11612"
STANDARD = {"propext", "Classical.choice", "Quot.sound"}
TARGET = "P_6_2/rank_17_certification/Complete.lean"
NAMESPACE = "TanukiP62.RankSeventeenCertification.Complete."
ENDPOINT_TYPES = {
    "no_sixteen": "¬∃ (u v : Fin 16 → VecIn) (w : Fin 16 → VecOut), coefficientExact u v w",
    "ordinary_coefficient_rank_at_least_seventeen": "∀ {r : Nat} (u v : Fin r → VecIn) (w : Fin r → VecOut), coefficientExact u v w → 17 ≤ r",
    "ordinary_full_polynomial_rank_at_least_seventeen": "∀ {r : Nat} (u v : Fin r → VecIn) (w : Fin r → VecOut), (∀ x y : VecIn, outputPolynomial (reconstructed u v w x y) = inputPolynomial x * inputPolynomial y) → 17 ≤ r",
    "ordinary_rank_exact_seventeen": "(∃ (u v : Fin 17 → VecIn) (w : Fin 17 → VecOut), coefficientExact u v w) ∧ (∀ r : Nat, ∀ (u v : Fin r → VecIn) (w : Fin r → VecOut), coefficientExact u v w → 17 ≤ r)",
    "full_polynomial_rank_exact_seventeen": "(∃ (u v : Fin 17 → VecIn) (w : Fin 17 → VecOut), ∀ x y : VecIn, outputPolynomial (reconstructed u v w x y) = inputPolynomial x * inputPolynomial y) ∧ (∀ r : Nat, ∀ (u v : Fin r → VecIn) (w : Fin r → VecOut), (∀ x y : VecIn, outputPolynomial (reconstructed u v w x y) = inputPolynomial x * inputPolynomial y) → 17 ≤ r)",
}


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def now():
    return datetime.now(timezone.utc).isoformat()


def type_binding_source():
    lines = ["import P_6_2.rank_17_certification.Complete", "open TanukiP62",
             "namespace Rank17ReleaseTypes", "noncomputable section",
             "set_option maxHeartbeats 0"]
    for name, expected in ENDPOINT_TYPES.items():
        lines += ["", "theorem type_" + name + " : " + expected + " :=",
                  "  @" + NAMESPACE + name,
                  "#print axioms type_" + name,
                  "#check type_" + name]
    return "\n".join(lines + ["end", "end Rank17ReleaseTypes", ""])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--lean", type=Path,
                        default=ROOT / ".work/agent3/lean-4.34.1-linux/bin/lean")
    parser.add_argument("--mathlib", type=Path, default=ROOT / ".work/agent3/mathlib")
    parser.add_argument("--build", type=Path,
                        default=ROOT / ".work/reproduction/P_6_2/rank17/olean")
    parser.add_argument("--output", type=Path,
                        default=ROOT / ".work/reproduction/P_6_2/rank17/formal_verification.json")
    args = parser.parse_args()
    lean, mathlib = args.lean.resolve(), args.mathlib.resolve()
    build, output = args.build.resolve(), args.output.resolve()
    if not build.is_relative_to((ROOT / ".work").resolve()):
        parser.error("--build must be a new scratch directory inside .work")
    if build.exists() and any(build.iterdir()):
        parser.error("--build must be empty; choose a new directory to preserve earlier checks")
    if output.exists():
        parser.error("--output already exists; choose a new audit path")
    helper = build.parent / "Rank17ReleaseTypes.lean"
    if helper.exists():
        parser.error("the scratch endpoint-type module already exists; choose a new build parent")
    source = ROOT / "lean" / TARGET
    if not source.is_file():
        parser.error("the final public rank-17 Complete.lean has not been released")
    version = subprocess.check_output([str(lean), "--version"], text=True).strip()
    revision = subprocess.check_output(["git", "rev-parse", "HEAD"],
                                       cwd=mathlib, text=True).strip()
    if version != VERSION or revision != MATHLIB:
        parser.error("Lean or mathlib does not match the pinned release toolchain")
    driver = ROOT / "code/P_6_2/verify_extended_formalizations.py"
    command = [sys.executable, str(driver), "--lean", str(lean), "--mathlib", str(mathlib),
               "--build", str(build), "--extra", TARGET, "--output", str(output)]
    # No --reuse-audit argument is passed: every repository dependency is compiled.
    started = now()
    run = subprocess.run(command, cwd=ROOT)
    if not output.is_file():
        return run.returncode or 1
    audit = json.loads(output.read_text())
    release = {
        "started_utc": started,
        "verifier": "code/P_6_2/verify_rank17_release.py",
        "verifier_sha256": digest(Path(__file__).resolve()),
        "driver_sha256": digest(driver),
        "lean_binary_sha256": digest(lean),
        "fresh_all_repository_dependencies": True,
        "endpoint_types": {NAMESPACE + k: v for k, v in ENDPOINT_TYPES.items()},
        "standard_axioms": sorted(STANDARD),
    }
    try:
        if run.returncode or audit.get("status") != "CHECKED":
            raise RuntimeError("fresh public Lean closure check failed")
        if audit.get("reused_compilations"):
            raise RuntimeError("fresh verification unexpectedly reused project objects")
        checks = audit["checks"]
        target = next(c for c in checks if c["source"] == "lean/" + TARGET)
        for name in ENDPOINT_TYPES:
            report = "'" + NAMESPACE + name + "' depends on axioms:"
            if report not in target["stdout"]:
                raise RuntimeError("missing exact endpoint axiom report: " + name)
        # These are actual Lean type assertions. Assigning each Complete theorem
        # directly to its expected unconditional proposition rejects any extra
        # Certificate, raw-stream, graph-exclusion or other premise.
        helper.write_text(type_binding_source())
        helper_hash = digest(helper)
        helper_object = build / "Rank17ReleaseTypes.olean"
        paths = [build, mathlib / ".lake/build/lib/lean"]
        paths += [p / ".lake/build/lib/lean"
                  for p in sorted((mathlib / ".lake/packages").iterdir())]
        env = dict(os.environ, LEAN_PATH=":".join(map(str, paths)))
        helper_command = [str(lean), "-j1", "-DmaxRecDepth=100000", "-DmaxHeartbeats=0",
                          "-o", str(helper_object), str(helper)]
        helper_started = now()
        helper_run = subprocess.run(helper_command, cwd=helper.parent, env=env,
                                    capture_output=True, text=True)
        helper_check = {
            "command": helper_command,
            "source": str(helper),
            "source_sha256": helper_hash,
            "source_unchanged_during_check": digest(helper) == helper_hash,
            "olean_sha256": digest(helper_object) if helper_run.returncode == 0 and helper_object.is_file() else None,
            "exitcode": helper_run.returncode,
            "started_utc": helper_started,
            "finished_utc": now(),
            "stdout": helper_run.stdout,
            "stderr": helper_run.stderr,
            "expected_endpoint_types": {NAMESPACE + k: v for k, v in ENDPOINT_TYPES.items()},
            "scope": "Fresh ordinary Lean kernel check of all five exact unconditional endpoint types, with no additional mathematical premises.",
        }
        release["endpoint_type_binding"] = helper_check
        if (helper_run.returncode or not helper_check["source_unchanged_during_check"] or
                not helper_check["olean_sha256"]):
            raise RuntimeError("fresh exact endpoint-type check failed:\n" + helper_run.stdout + helper_run.stderr)
        for name in ENDPOINT_TYPES:
            report = "'Rank17ReleaseTypes.type_" + name + "' depends on axioms:"
            if report not in helper_run.stdout:
                raise RuntimeError("missing exact type-binding axiom report: " + name)
        helper_axioms = {a.strip() for group in re.findall(
            r"depends on axioms:\s*\[([^\]]*)\]", helper_run.stdout + helper_run.stderr)
            for a in group.split(",") if a.strip()}
        if (helper_axioms - STANDARD or "sorryAx" in helper_run.stdout + helper_run.stderr or
                "declaration uses 'sorry'" in helper_run.stdout + helper_run.stderr):
            raise RuntimeError("nonstandard axiom in the exact endpoint-type check")
        for check in checks:
            obj = Path(check["command"][check["command"].index("-o") + 1])
            if not obj.is_absolute():
                obj = ROOT / obj
            if (digest(ROOT / check["source"]) != check["source_sha256"] or
                    digest(obj) != check["olean_sha256"]):
                raise RuntimeError("source or object changed during the fresh closure audit")
            axioms = {a.strip() for group in re.findall(
                r"depends on axioms:\s*\[([^\]]*)\]",
                check.get("stdout", "") + check.get("stderr", ""))
                for a in group.split(",") if a.strip()}
            if axioms - STANDARD:
                raise RuntimeError("nonstandard logical axiom in " + check["source"])
        upper = ROOT / "proofs/P_6_2/rank_17_upper_bound/verify.py"
        upper_command = [sys.executable, str(upper)]
        upper_run = subprocess.run(upper_command, cwd=ROOT, capture_output=True, text=True)
        release["upper_witness_native_corroboration"] = {
            "command": upper_command,
            "verifier_sha256": digest(upper),
            "witness_sha256": digest(upper.with_name("witness.json")),
            "coefficient_count": 396,
            "input_pair_count": 4096,
            "exitcode": upper_run.returncode,
            "stdout": upper_run.stdout,
            "stderr": upper_run.stderr,
            "scope": "Independent native corroboration; the imported public Lean witness supplies formal correctness.",
        }
        if (upper_run.returncode or
                "PASS actual396coefficients and4096fullproducts;17ordinaryterms." not in upper_run.stdout):
            raise RuntimeError("independent upper-witness corroboration failed")
        release["all_sources_and_objects_unchanged_during_audit"] = True
        release["repository_import_count"] = len(checks)
        release["status"] = "CHECKED"
    except Exception as exc:
        release["status"] = "FAILED"
        release["failure"] = str(exc)
        audit["status"] = "FAILED"
        print(str(exc), flush=True)
    release["finished_utc"] = now()
    audit["rank17_release"] = release
    temporary = output.with_suffix(output.suffix + ".tmp")
    temporary.write_text(json.dumps(audit, indent=2) + "\n")
    temporary.replace(output)
    return int(release["status"] != "CHECKED")


if __name__ == "__main__":
    raise SystemExit(main())
