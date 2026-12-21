"""Replay a pinned, mathematically reviewed SEM package and its peer audit.

Historical receipt bytes are restored after each run so dependency pins remain
valid. This tool checks finite certificates; the written necessity argument and
Lean formalization remain distinct obligations.
"""
import argparse
import hashlib
import json
import subprocess
import sys
import time
from pathlib import Path

from ram_cdcl import REPO, utc


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def semantic(value):
    if isinstance(value, dict):
        return {k: semantic(v) for k, v in value.items()
                if k not in {"seconds", "elapsed_s", "elapsed_seconds",
                             "total_seconds", "independent_complete_cover_total_seconds",
                             "started_unix", "stopped_unix"}}
    if isinstance(value, list):
        return [semantic(v) for v in value]
    return value


def final_json(output):
    for index in [0] + [i+1 for i, c in enumerate(output) if c == "\n"]:
        if output[index:index+1] == "{":
            try:
                return json.loads(output[index:])
            except json.JSONDecodeError:
                pass
    raise AssertionError("No final JSON receipt in verifier output")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--name", required=True)
    parser.add_argument("--data-sha", required=True)
    parser.add_argument("--verifier-sha", required=True)
    parser.add_argument("--peer", required=True)
    parser.add_argument("--peer-sha", required=True)
    parser.add_argument("--scope", required=True)
    parser.add_argument("--cpu", type=int, default=18)
    parser.add_argument("--timeout", type=int, default=300)
    args = parser.parse_args()
    assert args.cpu >= 0 and 1 <= args.timeout <= 3600
    assert Path(args.name).name == args.name
    assert Path(args.peer).name == args.peer and args.peer.endswith(".py")
    base = REPO/"proofs/sl3_F_2"/args.name
    pins = {"data.json": args.data_sha, "verify.py": args.verifier_sha,
            args.peer: args.peer_sha}
    for name, digest in pins.items():
        assert sha(base/name) == digest, name
    preserved = {p: p.read_bytes() for p in base.glob("*.json") if p.name != "data.json"}
    assert base/"verification.json" in preserved
    peer_receipt = base/args.peer.replace(".py", ".json")
    assert peer_receipt in preserved
    started = utc()
    tick = time.monotonic()
    values = {}
    try:
        for script, receipt in [("verify.py", base/"verification.json"),
                                (args.peer, peer_receipt)]:
            original = json.loads(preserved[receipt])
            run = subprocess.run(["taskset", "-c", str(args.cpu), sys.executable, "-B", str(base/script)],
                                 cwd=REPO, capture_output=True, text=True, timeout=args.timeout)
            assert run.returncode == 0, (script, run.stdout, run.stderr)
            summary = final_json(run.stdout)
            # Some reviewed peers print a compact projection but persist their
            # full positive witnesses. Authenticate the full fresh artifact.
            if receipt.read_bytes() != preserved[receipt]:
                value = json.loads(receipt.read_text())
                assert all(k in value and semantic(v) == semantic(value[k])
                           for k, v in summary.items()), (script, "summary mismatch")
            else:
                value = summary
            assert "PASS" in value["status"] and value.get("solver_calls", 0) == 0
            assert semantic(value) == semantic(original), (script, "semantic receipt changed")
            values[script] = value
            for path, content in preserved.items():
                path.write_bytes(content)
        for name, digest in pins.items():
            assert sha(base/name) == digest, name
        assert all(path.read_bytes() == content for path, content in preserved.items())
        report = dict(status="MATHEMATICAL_REVIEW_PRIMARY_AND_INDEPENDENT_ROOT_REPLAY_PASS_LEAN_PENDING",
            started_utc=started, stopped_utc=utc(), elapsed_s=round(time.monotonic()-tick, 6),
            mathematical_scope_reviewed=args.scope, mathematical_argument_read_and_reviewed=True,
            pins=pins, primary=values["verify.py"], independent=values[args.peer],
            frozen_receipts_preserved=True, semantic_receipts_unchanged=True,
            solver_calls=0, formal_composition_pending=True, production_admitted=False,
            global_rank_claim=None, parent_auditor_sha256=sha(Path(__file__)),
            cpu=args.cpu, per_gate_timeout_s=args.timeout)
        dest = REPO/"results/sl3_F_2"/args.name
        dest.mkdir(parents=True, exist_ok=True)
        (dest/"parent_audit.json").write_text(json.dumps(report, indent=2)+"\n")
        print(json.dumps(dict(package=args.name, status=report["status"],
                              elapsed_s=report["elapsed_s"])))
    finally:
        for path, content in preserved.items():
            path.write_bytes(content)


if __name__ == "__main__":
    main()
