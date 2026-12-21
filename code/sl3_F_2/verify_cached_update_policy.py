"""Regression checks for cached-counter admission and nonfatal rejection."""
import contextlib
import hashlib
import io
import json
from pathlib import Path
import sys
import tempfile
import threading
import time
from types import SimpleNamespace

from ram_cdcl import REPO, utc
from verified_packet_dependencies import validate_packet_variables


def reject(call):
    try:
        call()
    except ValueError:
        return
    raise AssertionError("unverified cached update was accepted")


def runtime_check(fail_command=False):
    import tensor_rank_search_cached as driver
    with tempfile.TemporaryDirectory(prefix="sl3-cached-policy-", dir="/tmp") as tmp:
        root = Path(tmp)
        (root/"formal.lean").write_text("-- mock file for runtime rejection control\n")
        packet = dict(start_var=100, variables=100, clauses=[[50]])
        blob = (json.dumps(packet)+"\n").encode()
        (root/"packet.json").write_bytes(blob)
        spec = dict(name="UNREGISTERED_CACHED_PACKET", admitted_by="Agent1", lean_verified=True,
                    formalization="formal.lean", semantic_review="formal.lean",
                    clauses_file=str(root/"packet.json"), clauses_sha256=hashlib.sha256(blob).hexdigest())
        (root/"manifest.json").write_text(json.dumps([spec]))
        made = []

        class FakeLeaf:
            def __init__(self, *args, **kwargs):
                self.solver = SimpleNamespace(pid=10001, returncode=None)
                self.checker = SimpleNamespace(pid=10002, returncode=None)
                self.solver.poll = lambda: self.solver.returncode
                self.checker.poll = lambda: self.checker.returncode
                self.lock = threading.Lock()
                self.slog = self.clog = None
                self.commands = self.packets = 0
                self.closed = False
                made.append(self)

            def add_packet(self, *args):
                self.packets += 1
                raise AssertionError("unregistered packet reached solver mutation")

            def command(self, data):
                self.commands += 1
                if fail_command:
                    raise RuntimeError("controlled driver exception")

            def stop(self):
                self.solver.returncode = -15
                self.checker.returncode = 1

            def close(self):
                self.closed = True

        driver.REPO = root
        driver.build = lambda rank: SimpleNamespace(n=100, clauses=[[1]])
        driver.Leaf = FakeLeaf
        driver.read_fd = lambda _: ""
        driver.time = SimpleNamespace(monotonic=time.monotonic, sleep=lambda _: None)
        argv = sys.argv
        sys.argv = ["runtime-policy-control", "--rank", "1", "--seconds", "0.005",
                    "--out", str(root/"out"), "--updates", str(root/"manifest.json")]
        try:
            with contextlib.redirect_stdout(io.StringIO()):
                try:
                    driver.main()
                except RuntimeError as error:
                    assert fail_command and str(error) == "controlled driver exception"
                else:
                    assert not fail_command
            state = json.loads((root/"out/status.json").read_text())
            events = [json.loads(line) for line in (root/"out/events.jsonl").read_text().splitlines()]
            assert len(made) == 1 and made[0].commands > 0 and made[0].packets == 0 and made[0].closed
            assert state["epoch"] == 0 and state["clauses"] == 1 and state["new_rank_claim"] is None
            assert state["last_rejected_update"]["solver_unchanged"]
            assert sum("update_rejected" in event for event in events) == 1
            assert state["status"] == ("DRIVER_EXCEPTION" if fail_command else "UNKNOWN_TIMEOUT")
            assert "terminal" in events[-1]
            return dict(rejected_update_did_not_mutate_solver=True,
                        prior_formula_continued=True, cleanup_completed=True,
                        terminal_status=state["status"])
        finally:
            sys.argv = argv


def main():
    started = utc()
    manifest = json.loads((REPO/".work/sl3_F_2/admitted_tau18.json").read_text())
    assert len(manifest) == 18
    n = 225133
    policies = []
    for spec in manifest:
        packet = json.loads(Path(spec["clauses_file"]).read_text())
        result = validate_packet_variables(REPO, spec, packet, n, range(1, 433))
        policies.append(result)
        n = packet["variables"]
    assert all(r["policy"] == "RAW_INPUTS_AND_FRESH_VARIABLES" for r in policies[:-1])
    assert policies[-1]["policy"] == "PINNED_SAME_DECOMPOSITION_FULL_CNF_MODEL"
    assert policies[-1]["cached_variables"] == 126
    spec = manifest[-1]
    packet = json.loads(Path(spec["clauses_file"]).read_text())
    reject(lambda: validate_packet_variables(REPO, dict(spec, name="unregistered"), packet, n, range(1, 433)))
    changed = json.loads(json.dumps(packet))
    changed["clauses"][0][0] += 1
    reject(lambda: validate_packet_variables(REPO, spec, changed, n, range(1, 433)))
    reject(lambda: validate_packet_variables(REPO, dict(spec, clauses_sha256="0"*64), packet, n, range(1, 433)))
    reject(lambda: validate_packet_variables(REPO, spec, packet, n-1, range(1, 433)))
    ordinary = runtime_check()
    exception = runtime_check(True)
    report = dict(status="CACHED_COUNTER_ADMISSION_AND_RUNTIME_REJECTION_REGRESSION_PASS",
                  started_utc=started, stopped_utc=utc(), all18_admitted_packet_policies_checked=True,
                  cached_variables=126, tamper_controls_rejected=4,
                  rejected_update_runtime=ordinary, driver_exception_runtime=exception,
                  real_solver_calls=0, production_modified=False, global_rank_claim=None)
    dest = REPO/"results/sl3_F_2/campaign_20261015/cached_update_policy_verification.json"
    dest.write_text(json.dumps(report, indent=2)+"\n")
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
