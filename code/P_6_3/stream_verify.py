#!/usr/bin/env python3
"""Independent P6 replay with sealed original clauses and a RAM-only proof pipe."""
import argparse
import importlib.util
import json
from pathlib import Path
import resource
import sys

sys.dont_write_bytecode = True
from reconstruct import ROOT, digest, reconstruct


def main():
    p = argparse.ArgumentParser()
    p.add_argument("--manifest", type=Path, default=ROOT / "results/P_6_3/rank14/status.json")
    p.add_argument("--packets", type=Path)
    p.add_argument("--seconds", type=int, default=0)
    p.add_argument("--seed", type=int)
    p.add_argument("--output", type=Path)
    args = p.parse_args()
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
    contents = args.manifest.read_bytes()
    manifest = json.loads(contents)
    if manifest.get("status") != "UNSAT_VERIFIED" or not manifest.get("stopped_utc"):
        p.error("independent replay requires a completed inline-verified UNSAT portfolio")
    if args.seconds < 0:
        p.error("seconds must be nonnegative; zero means unlimited")
    # A conclusion belongs to its actual input epoch, even if later additions
    # had already been queued to other workers when the result arrived.
    prefix = dict(manifest)
    prefix["constraint_packets"] = manifest["constraint_packets"][:manifest["decisive_epoch"]]
    prefix["variables"] = manifest["decisive_variables"]
    prefix["clauses"] = manifest["decisive_clauses"]
    cnf, reconstruction, _ = reconstruct(prefix, args.packets)
    spec = importlib.util.spec_from_file_location(
        "wan_chan_shared_p63_ram_replay", ROOT / "code/C_6_2/stream_verify.py")
    shared = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    shared.SCRATCH = ROOT / ".work/agent1/P_6_3/verification-bin"
    seed = manifest["decisive_worker"] if args.seed is None else args.seed
    report = shared.replay(cnf, seconds=args.seconds, seed=seed)
    report["artifact_sha256"].pop("code/C_6_2/replay_cadical.cpp", None)
    report.update(seconds_limit=args.seconds, seed=seed, algebra="P_6_3",
        dimension=6, output_dimension=11, rank=14, field=3, tensor="full_polynomial",
        replay_driver_source="code/T_6_2/replay_cadical.cpp",
        reconstruction=reconstruction, search_manifest_sha256=digest(contents),
        decisive_epoch=manifest["decisive_epoch"])
    report["artifact_sha256"].update({name: digest((ROOT / name).read_bytes()) for name in
        ["code/P_6_3/stream_verify.py", "code/P_6_3/reconstruct.py",
         "code/P_6_3/build_replay.sh", "code/P_6_3/encode.py",
         "code/P_6_3/constraints.py", "code/P_6_3/four_evaluations.py",
         "code/P_6_3/tail_sorting.py", "code/P_6_3/monomial_input_tail_support.py",
         "code/P_6_3/endpoint_plane_tail_support.py",
         "code/P_6_3/adjacent_tail_distinctness.py",
         "code/P_6_3/factor_class_capacity.py",
         "code/T_6_2/replay_cadical.cpp"]})
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        temporary = args.output.with_suffix(".tmp")
        temporary.write_text(json.dumps(report, indent=2) + "\n")
        temporary.replace(args.output)
    print(json.dumps(report, indent=2))
    return int(report["status"] != "UNSAT_INDEPENDENT_RUP_RAM_CHECKED")


if __name__ == "__main__":
    raise SystemExit(main())
