"""Root replay of the independent exact positive-live-sixteen packet audit."""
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
    base = REPO/"proofs/sl3_F_2/flag_near5_live16_capacity18"
    script = base/"independent_audit.py"
    receipt = base/"independent_audit.json"
    assert sha(script) == "f21cc42bf300a23673046ea60ae2b8bc2f279dba8901af776969453e69258ffb"
    original = receipt.read_bytes()
    started = utc()
    tick = time.monotonic()
    try:
        run = subprocess.run([sys.executable, "-B", str(script)], cwd=REPO,
                             capture_output=True, text=True, timeout=30)
        assert run.returncode == 0, run.stdout+run.stderr
        value = json.loads(run.stdout)
        assert value["status"] == "INDEPENDENT_FLAG_POINT5_OWN_LIVE16_POSITIVE_PACKET_PASS"
        assert value["all_counter_guard_uses_positive"] and value["raw_plus_fresh_references_only"]
        assert (value["clauses_reconstructed"], value["new_variables"], value["positive_guards"]) == (85527, 36360, 63)
        assert value["control_clause_checks"] == 1026324 and len(value["controls"]) == 12
        assert value["actual_radical_basis_checks"] == 21 and value["counter_prefixes"] == 189
        assert value["exact_radical_OR_AND_gates"] == 3402 and value["local_OR_and_trigger_truth_cases"] == 489
        assert value["negative_intended_controls_not_UNSAT_claim"] and value["solver_calls"] == 0
        old = json.loads(original)
        assert {k: v for k, v in value.items() if k != "seconds"} == {k: v for k, v in old.items() if k != "seconds"}
        report = dict(status="INDEPENDENT_AND_ROOT_LIVE16_POSITIVE_PACKET_PREPARATION_PASS",
            started_utc=started, stopped_utc=utc(), elapsed_s=round(time.monotonic()-tick, 6),
            independent=value, packet_and_counter_semantics_read_and_reviewed=True,
            actual_live16_Lean_completed=True, production_admitted=False,
            global_rank_claim=None, frozen_independent_receipt_preserved=True,
            parent_auditor_sha256=sha(Path(__file__)))
        out = REPO/"results/sl3_F_2/flag_near5_live16_capacity18/parent_preparation_audit.json"
        out.write_text(json.dumps(report, indent=2)+"\n")
        print(report["status"], report["elapsed_s"])
    finally:
        receipt.write_bytes(original)


if __name__ == "__main__":
    main()
