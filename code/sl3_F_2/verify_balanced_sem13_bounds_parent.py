"""Parent replay of balanced SEM13 weight-eight exclusion and upper-ten proof."""
import json
from pathlib import Path
import subprocess
import sys
import time

from ram_cdcl import REPO, utc
from verify_sem_finite_parent import sha, semantic

PROOFS = REPO / "proofs/sl3_F_2"
EIGHT = "semisimple_near5_thirteen_balanced_point8_obstruction18"
UPPER = "semisimple_near5_thirteen_balanced_point_upper10_18"
PINS = {
    EIGHT: {
        "data.json": "ea58313d2c731955551b2072d40be47f5173c13e088f0f67f3f4deabe16a58ec",
        "verify.py": "55200246d7cabf7b1a0a714809bbce0453032a034fc104aac2bc7783e5242d33",
        "independent_audit.py": "90beeba65e8195dd048944061c4a87ceaa5eb3f67e8de6824c7c87e31474ed5e",
        "independent_audit.json": "6dca19a89cd9ae3b634cd9948d1a31739bcaef516e1937c564c43eb095e59e34",
    },
    UPPER: {
        "data.json": "a6fd449f2bbc6a0a5991591f6af4aa76562bbe4df66e53907e03cfecb9a46d7a",
        "verify.py": "91a420c0be3dff7507e24efefb531e33dbdcf51cea928abdf8d65c63499b41e6",
        "independent_audit.json": "15836e83f5a0e02e5b6ba594781d96f23c683a570eeef8455b5153be649976f5",
    },
}


def check_inputs():
    for name, files in PINS.items():
        for filename, digest in files.items():
            assert sha(PROOFS / name / filename) == digest, (name, filename)
        data = json.loads((PROOFS / name / "data.json").read_text())
        for dep, digest in data["dependencies"].items():
            assert sha(REPO / dep) == digest, dep


def main():
    check_inputs()
    originals = {PROOFS/name/filename: (PROOFS/name/filename).read_bytes()
                 for name in PINS for filename in ("verification.json", "independent_audit.json")}
    started, tick = utc(), time.monotonic()
    fresh = {}
    try:
        for name, script in ((EIGHT, "verify.py"), (UPPER, "verify.py"),
                             (EIGHT, "independent_audit.py")):
            run = subprocess.run(["taskset", "-c", "18", sys.executable, "-B",
                                  str(PROOFS/name/script)], cwd=REPO,
                                 capture_output=True, text=True, timeout=120)
            assert run.returncode == 0, (name, script, run.stdout, run.stderr)
            receipts = [PROOFS/name/"verification.json"] if script == "verify.py" else [
                PROOFS/EIGHT/"independent_audit.json", PROOFS/UPPER/"independent_audit.json"]
            for path in receipts:
                value = json.loads(path.read_text())
                assert "PASS" in value["status"]
                assert semantic(value) == semantic(json.loads(originals[path]))
                fresh[str(path.relative_to(PROOFS))] = value
        for path, content in originals.items():
            path.write_bytes(content)
        check_inputs()
    finally:
        for path, content in originals.items():
            path.write_bytes(content)
    assert all(path.read_bytes() == content for path, content in originals.items())
    stopped, elapsed = utc(), round(time.monotonic()-tick, 6)
    for name in PINS:
        report = dict(
            status="BALANCED_SEM13_ANALYTIC_PRIMARY_INDEPENDENT_AND_ROOT_REPLAY_PASS_LEAN_PENDING",
            package=name, started_utc=started, stopped_utc=stopped, elapsed_s=elapsed,
            pins=PINS, full_ordinary_necessity_argument_read_and_reviewed=True,
            primary=fresh[f"{name}/verification.json"],
            independent=fresh[f"{name}/independent_audit.json"],
            all_frozen_receipts_preserved=True, solver_calls=0,
            uses_universal_noFLAG5=False, uses_global_minimum_six=False,
            uses_new_SEM12_point6_obstruction=False, Lean_composition_pending=True,
            production_admitted=False, certified_global_interval=[18, 19],
            global_rank_claim=None, parent_auditor_sha256=sha(Path(__file__)))
        dest = REPO / "results/sl3_F_2" / name
        dest.mkdir(parents=True, exist_ok=True)
        (dest/"parent_audit.json").write_text(json.dumps(report, indent=2)+"\n")
    print(json.dumps(dict(status="BOTH_BALANCED_SEM13_BOUNDS_ROOT_PASS", started_utc=started,
                         stopped_utc=stopped, elapsed_s=elapsed, global_rank_claim=None)))


if __name__ == "__main__":
    main()
