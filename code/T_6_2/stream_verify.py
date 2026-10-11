#!/usr/bin/env python3
"""Independent T6 replay using sealed authentic axioms and an anonymous pipe.

No proof event is captured or persisted by Python. The shared checker does
not link CaDiCaL; its accepted empty clause must follow by RUP from exactly
the reconstructed originals. This command is for a completed UNSAT search.
"""
import argparse
import importlib.util
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from reconstruct import ROOT, digest, reconstruct


def main():
    p = argparse.ArgumentParser()
    p.add_argument("--manifest", type=Path, default=ROOT / "results/T_6_2/rank13/status.json")
    p.add_argument("--packets", type=Path)
    p.add_argument("--seconds", type=int, default=60)
    p.add_argument("--seed", type=int, default=0)
    p.add_argument("--output", type=Path)
    args = p.parse_args()
    manifest_bytes = args.manifest.read_bytes()
    manifest = json.loads(manifest_bytes)
    if manifest.get("status") != "UNSAT_VERIFIED":
        p.error("independent replay requires a completed inline-verified UNSAT search")
    if args.seconds < 0:
        p.error("seconds must be nonnegative; zero means unlimited")
    cnf, reconstruction, _ = reconstruct(manifest, args.packets)
    spec = importlib.util.spec_from_file_location(
        "wan_chan_shared_ram_replay", ROOT / "code/C_6_2/stream_verify.py")
    shared = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    shared.SCRATCH = ROOT / ".work/agent1/T_6_2/verification-bin"
    report = shared.replay(cnf, seconds=args.seconds, seed=args.seed)
    report["artifact_sha256"].pop("code/C_6_2/replay_cadical.cpp", None)
    report["seconds_limit"] = args.seconds
    report["seed"] = args.seed
    report["replay_driver_source"] = "code/T_6_2/replay_cadical.cpp"
    report["algebra"] = "T_6_2"
    report["dimension"] = 6
    report["rank"] = 13
    report["tensor"] = "truncated"
    report["reconstruction"] = reconstruction
    report["search_manifest_sha256"] = digest(manifest_bytes)
    report["artifact_sha256"].update({
        str(path.relative_to(ROOT)): digest(path.read_bytes()) for path in (
            Path(__file__).resolve(), ROOT / "code/T_6_2/reconstruct.py",
            ROOT / "code/T_6_2/replay_cadical.cpp", ROOT / "code/T_6_2/build_replay.sh",
            ROOT / "code/T_6_2/constraints.py", ROOT / "code/C_6_2/encode.py",
            ROOT / "code/C_6_2/constraints.py")})
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        temporary = args.output.with_suffix(".tmp")
        temporary.write_text(json.dumps(report, indent=2) + "\n")
        temporary.replace(args.output)
    print(json.dumps(report, indent=2))
    return 0 if report["status"] == "UNSAT_INDEPENDENT_RUP_RAM_CHECKED" else 1


if __name__ == "__main__":
    raise SystemExit(main())
