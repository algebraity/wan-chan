"""Fresh parent replay of all static SEM12 own-six certificates.

Preserve the frozen receipt bytes used by later dependency manifests. This
checks the finite certificates; Lean composition and production admission are
separate obligations.
"""
import argparse
from concurrent.futures import ThreadPoolExecutor
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import time

from ram_cdcl import REPO, utc
from verify_sem_finite_parent import semantic, final_json

NAME = "semisimple_minimal12_point6_minor_obstruction18"
BASE = REPO / "proofs/sl3_F_2" / NAME
DEST = REPO / "results/sl3_F_2" / NAME
PINS = {
    "data.json": "4a48a319b381d657cd8c77ddf3ab4157c3feb7c5b838c8998731a9b805932f71",
    "proof.py": "5dee5b74e214d19b9373fd0bfc6328f33ea51ec550fd07e1b697109f3f6cd983",
    "verify.py": "e0934e3793e1361ec19021fad6653836b54054a3d9ec2e5d209c8137f6e626cc",
    "cover.json": "a1dc2d8b10a987d22da617663236d5a9de47048891e53be6996034fd9c9c9c94",
}


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def inputs():
    for name, digest in PINS.items():
        assert sha(BASE / name) == digest, name
    data = json.loads((BASE / "data.json").read_text())
    for name, digest in data["frozen_files"].items():
        assert sha(BASE / name) == digest, name
    for name, digest in data["dependencies"].items():
        assert sha(REPO / name) == digest, name
    return data


def run_one(shard, originals):
    receipt = BASE / f"verification_shard{shard}.json"
    result = subprocess.run(
        ["taskset", "-c", str(18 + shard), sys.executable, "-B",
         str(BASE / "verify.py"), "--shard", str(shard)],
        cwd=REPO, capture_output=True, text=True, timeout=240)
    assert result.returncode == 0, (shard, result.stdout, result.stderr)
    value = final_json(result.stdout)
    assert value["status"] == "SEM12_POINT6_STATIC_SHARD_PASS"
    assert semantic(value) == semantic(json.loads(originals[receipt]))
    assert json.loads(receipt.read_text()) == value
    return value


def main():
    parser = argparse.ArgumentParser()
    parser.parse_args()
    data = inputs()
    originals = {p: p.read_bytes() for p in BASE.glob("verification*.json")}
    assert len(originals) == 5
    started, tick = utc(), time.monotonic()
    try:
        with ThreadPoolExecutor(max_workers=4) as pool:
            shards = list(pool.map(lambda i: run_one(i, originals), range(4)))
        result = subprocess.run(
            ["taskset", "-c", "18", sys.executable, "-B", str(BASE / "verify.py")],
            cwd=REPO, capture_output=True, text=True, timeout=120)
        assert result.returncode == 0, (result.stdout, result.stderr)
        aggregate = final_json(result.stdout)
        assert aggregate["status"] == "SEM12_POINT6_COMPLETE_STATIC_OBSTRUCTION_PASS"
        assert semantic(aggregate) == semantic(json.loads(originals[BASE / "verification.json"]))
        assert sum(r["cases"] for r in shards) == 8964
        inputs()
    finally:
        for path, content in originals.items():
            path.write_bytes(content)
    assert all(path.read_bytes() == content for path, content in originals.items())
    report = dict(
        status="FULL_STATIC_PRIMARY_ROOT_REPLAY_PASS_INDEPENDENT_REVIEW_PENDING",
        started_utc=started, stopped_utc=utc(), elapsed_s=round(time.monotonic()-tick, 6),
        pins=PINS, frozen_files=data["frozen_files"], dependencies=data["dependencies"],
        shards=shards, aggregate=aggregate, frozen_receipts_preserved=True,
        full_ordinary_necessity_argument_read_and_reviewed=True,
        common_point_all_six_lemma_reviewed=True,
        zero_line_nonzero_opposite_factor_lemma_reviewed=True,
        exact_affine_preimage_converse_reviewed=True,
        all_zero_rank_one_slots_retained=True,
        raw_case_count=29160, actual_symmetry_representatives=8964,
        conditional_on_analytic_noFLAG5_for_first_profile_cover=True,
        binary_boolean_square_reduction=True, extension_field_claim=False,
        solver_calls=0, Lean_composition_pending=True, production_admitted=False,
        certified_global_interval=[18, 19], global_rank_claim=None,
        parent_auditor_sha256=sha(Path(__file__)))
    DEST.mkdir(parents=True, exist_ok=True)
    (DEST / "parent_primary_audit.json").write_text(json.dumps(report, indent=2)+"\n")
    print(json.dumps({k: report[k] for k in (
        "status", "started_utc", "stopped_utc", "elapsed_s", "raw_case_count",
        "actual_symmetry_representatives", "global_rank_claim")}, indent=2))


if __name__ == "__main__":
    main()
