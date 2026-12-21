"""Root independent replay of the cached-counter commuting FLAG guards."""
import hashlib
import json
import subprocess
import sys
import time
from pathlib import Path

from ram_cdcl import REPO, utc


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    base = REPO/"proofs/sl3_F_2/flag_commuting_no5_capacity18"
    script = base/"independent_audit.py"
    receipt = base/"independent_audit.json"
    assert sha(script) == "5e896911dbb302b8bc71b2981c9623305961e9155605acd23849f9fb49b68e12"
    original = receipt.read_bytes()
    started = utc()
    tick = time.monotonic()
    try:
        run = subprocess.run([sys.executable, "-B", str(script)], cwd=REPO,
                             capture_output=True, text=True, timeout=30)
        assert run.returncode == 0, run.stdout+run.stderr
        value = json.loads(run.stdout)
        assert value["status"] == "INDEPENDENT_COMMUTING_FLAG_NO5_POSITIVE_CACHED_COUNTER_PACKET_PASS"
        assert value["positive_cached_counter_literals"]
        assert (value["new_clauses"], value["new_variables"], value["complete_commuting_actual_pairs"]) == (378, 0, 42)
        assert value["mode_pair_instances"] == 378 and value["weight_guard_truth_cases"] == 361
        assert value["intended_control_clause_checks"] == 515430 and len(value["controls"]) == 6
        assert value["exact_stage17_allocation_bound"] == 1143112
        assert value["negative_intended_controls_not_CNF_UNSAT_claim"] and value["solver_calls"] == 0
        old = json.loads(original)
        assert {k: v for k, v in value.items() if k != "seconds"} == {k: v for k, v in old.items() if k != "seconds"}
        report = dict(status="INDEPENDENT_AND_ROOT_COMMUTING_NO5_CACHED_COUNTER_PACKET_PASS",
            started_utc=started, stopped_utc=utc(), elapsed_s=round(time.monotonic()-tick, 6),
            independent=value, cached_point_counter_semantics_read_and_reviewed=True,
            production_admitted=False, global_rank_claim=None,
            frozen_independent_receipt_preserved=True, parent_auditor_sha256=sha(Path(__file__)))
        dest = REPO/"results/sl3_F_2/flag_commuting_no5_capacity18/parent_preparation_audit.json"
        dest.write_text(json.dumps(report, indent=2)+"\n")
        print(report["status"], report["elapsed_s"])
    finally:
        receipt.write_bytes(original)


if __name__ == "__main__":
    main()
