#!/usr/bin/env python3
"""Independent RAM-only replay of an explicitly restricted tensor branch."""
import argparse
import importlib.util
import json
from pathlib import Path
import resource
import sys

sys.dont_write_bytecode = True
from fixed_output_profile import ROOT, digest, reconstruct_fixed_profile


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--manifest', required=True, type=Path)
    parser.add_argument('--witness', required=True, type=Path)
    parser.add_argument('--seed', type=int, default=3)
    parser.add_argument('--seconds', type=int, default=0)
    parser.add_argument('--output', type=Path)
    args = parser.parse_args()
    if args.seconds < 0:
        parser.error('seconds must be nonnegative')
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
    cnf, reconstruction = reconstruct_fixed_profile(json.loads(args.manifest.read_text()),
        json.loads(args.witness.read_text())['columns'])
    spec = importlib.util.spec_from_file_location('wan_chan_fixed_profile_ram', ROOT / 'code/C_6_2/stream_verify.py')
    shared = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    shared.SCRATCH = ROOT / '.work/agent1/P_6_2/verification-bin'
    report = shared.replay(cnf, seconds=args.seconds, seed=args.seed)
    report['artifact_sha256'].pop('code/C_6_2/replay_cadical.cpp', None)
    checked = report['status'] == 'UNSAT_INDEPENDENT_RUP_RAM_CHECKED'
    report.update(status='CONDITIONAL_CNF_UNSAT_INDEPENDENT_RAM_CHECKED' if checked else 'NO_VERIFIED_CONDITIONAL_UNSAT',
                  reconstruction=reconstruction, scope=reconstruction['scope'],
                  seed=args.seed, seconds_limit=args.seconds)
    for name in ('code/P_6_2/verify_fixed_profile_ram.py', 'code/P_6_2/fixed_output_profile.py',
                 'code/T_6_2/replay_cadical.cpp', 'code/P_6_2/reconstruct.py'):
        report['artifact_sha256'][name] = digest((ROOT / name).read_bytes())
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps({k: report[k] for k in ('status', 'started_utc', 'stopped_utc', 'variables', 'clauses', 'scope')}, indent=2))
    return int(not checked)


if __name__ == '__main__':
    raise SystemExit(main())
