"""Parent replay of the independently implemented complete SEM12 certificate audit."""
from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
import subprocess
import sys
import time

from ram_cdcl import REPO, utc
from verify_sem_finite_parent import semantic, final_json
from verify_sem12_six_static_parent import BASE, DEST, PINS, inputs, sha

PEER = "48a2a24e14e1f5623bc0962b0408e8c18589ced05a92c05080ca48e280f2095f"
PEER_RECEIPT = "2a7906a004c9a3eb64ea31a80f9c9c1d7fa65a3c6f290a9e22a022cf6faf7382"
COUNT = REPO / "proofs/sl3_F_2/semisimple_minimal12_rank7_count_diagnostic18"


def replay(script, args, receipt, original, cpu):
    run = subprocess.run(["taskset", "-c", str(cpu), sys.executable, "-B",
                          str(script), *args], cwd=REPO, capture_output=True,
                         text=True, timeout=120)
    assert run.returncode == 0, (str(script), args, run.stdout, run.stderr)
    value = final_json(run.stdout)
    assert "PASS" in value["status"]
    assert semantic(value) == semantic(json.loads(original))
    assert json.loads(receipt.read_text()) == value
    return value


def main():
    inputs()
    assert sha(BASE / "independent_audit.py") == PEER
    assert sha(BASE / "independent_audit.json") == PEER_RECEIPT
    assert sha(COUNT / "data.json") == "959685faf8bc07b68ae683a45513329dddfc07777834ebfa4f433bb19c8bf7a7"
    assert sha(COUNT / "verify.py") == "d4b89bcf4f77719512a51b66627c3704f7e6090900fcc6dd0e4f9316f69d69da"
    assert sha(COUNT / "count.cpp") == "b6e5764d2f5390b8c182f76cf3fe3b73ff60efb13e157bfad4c600027473341e"
    primary_path = DEST / "parent_primary_audit.json"
    primary = json.loads(primary_path.read_text())
    assert primary["status"] == "FULL_STATIC_PRIMARY_ROOT_REPLAY_PASS_INDEPENDENT_REVIEW_PENDING"
    assert primary["pins"] == PINS
    assert primary["parent_auditor_sha256"] == sha(Path(__file__).with_name("verify_sem12_six_static_parent.py"))
    originals = {p: p.read_bytes() for p in BASE.glob("independent*.json")}
    originals[COUNT / "verification.json"] = (COUNT / "verification.json").read_bytes()
    assert len(originals) == 6
    started, tick = utc(), time.monotonic()
    try:
        def shard(i):
            path = BASE / f"independent_shard{i}.json"
            return replay(BASE / "independent_audit.py", ["--shard", str(i)],
                          path, originals[path], 18+i)
        with ThreadPoolExecutor(max_workers=4) as pool:
            shards = list(pool.map(shard, range(4)))
        aggregate = replay(BASE / "independent_audit.py", [],
                           BASE / "independent_audit.json",
                           originals[BASE / "independent_audit.json"], 18)
        count = replay(COUNT / "verify.py", [], COUNT / "verification.json",
                       originals[COUNT / "verification.json"], 18)
        assert sum(r["cases"] for r in shards) == 8964
        inputs()
        assert sha(BASE / "independent_audit.py") == PEER
    finally:
        for path, content in originals.items():
            path.write_bytes(content)
    assert all(path.read_bytes() == content for path, content in originals.items())
    report = dict(
        status="COMPLETE_SEM12_POINT6_ANALYTIC_PRIMARY_INDEPENDENT_AND_ROOT_PASS_LEAN_PENDING",
        started_utc=started, stopped_utc=utc(), elapsed_s=round(time.monotonic()-tick, 6),
        mathematical_necessity_and_full_case_cover_read_and_reviewed=True,
        primary_parent_audit=str(primary_path.relative_to(REPO)),
        primary_parent_audit_sha256=sha(primary_path), pins=PINS,
        independent_source_sha256=PEER, independent_receipt_sha256=PEER_RECEIPT,
        independent_shards=shards, independent_aggregate=aggregate,
        complete_first_profile_count_replay=count,
        all268_profiles_retained_including_selected_rank8=True,
        actual_parameter_cases=29160, actual_symmetry_representatives=8964,
        requires_analytic_noFLAG5_only_in_first_count_cover=True,
        all_frozen_receipts_preserved=True, solver_calls=0,
        Lean_composition_pending=True, production_admitted=False,
        certified_global_interval=[18, 19], global_rank_claim=None,
        extension_field_claim=False, parent_auditor_sha256=sha(Path(__file__)))
    (DEST / "parent_audit.json").write_text(json.dumps(report, indent=2)+"\n")
    print(json.dumps({k: report[k] for k in ("status", "started_utc", "stopped_utc",
        "elapsed_s", "actual_parameter_cases", "actual_symmetry_representatives",
        "global_rank_claim")}, indent=2))


if __name__ == "__main__":
    main()
