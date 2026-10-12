#!/usr/bin/env python3
"""Replay a necessary-profile refutation with an independent RAM RUP checker."""
import argparse
import importlib.util
import json
from pathlib import Path
import resource
import sys

sys.dont_write_bytecode = True
from profile_reconstruct import ROOT, digest, reconstruct_profile


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--manifest', type=Path,
                        default=ROOT / 'results/P_6_2/output_profile/status.json')
    parser.add_argument('--packets', type=Path)
    parser.add_argument('--seconds', type=int, default=0)
    parser.add_argument('--seed', type=int)
    parser.add_argument('--output', type=Path)
    args = parser.parse_args()
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
    contents = args.manifest.read_bytes()
    manifest = json.loads(contents)
    if manifest.get('status') != 'PROFILE_UNSAT_INLINE_CHECKED' or not manifest.get('stopped_utc'):
        parser.error('replay requires a completed inline-checked profile refutation')
    if args.seconds < 0:
        parser.error('seconds must be nonnegative; zero means unlimited')
    prefix = dict(manifest)
    prefix['constraint_packets'] = manifest['constraint_packets'][:manifest['decisive_epoch']]
    prefix['variables'] = manifest['decisive_variables']
    prefix['clauses'] = manifest['decisive_clauses']
    cnf, reconstruction, _ = reconstruct_profile(prefix, args.packets)
    spec = importlib.util.spec_from_file_location(
        'wan_chan_profile_ram_replay', ROOT / 'code/C_6_2/stream_verify.py')
    shared = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    shared.SCRATCH = ROOT / '.work/agent1/P_6_2/verification-bin'
    seed = manifest['decisive_worker'] if args.seed is None else args.seed
    report = shared.replay(cnf, seconds=args.seconds, seed=seed)
    report['artifact_sha256'].pop('code/C_6_2/replay_cadical.cpp', None)
    report.update(seconds_limit=args.seconds, seed=seed, source_algebra='P_6_2',
                  field=2, dimension=8, column_count=13, tensor='output_weight_profile',
                  replay_driver_source='code/T_6_2/replay_cadical.cpp',
                  reconstruction=reconstruction, search_manifest_sha256=digest(contents),
                  decisive_epoch=manifest['decisive_epoch'],
                  scope='Necessary-profile refutation only; apply the checked ordinary-bound projection separately')
    sources = ['code/P_6_2/profile_stream_verify.py', 'code/P_6_2/profile_reconstruct.py',
               'code/P_6_2/reconstruct.py', 'code/P_6_2/build_replay.sh',
               'code/P_6_2/output_profile.py', 'code/P_6_2/output_quotient_tail_support.py',
               'code/P_6_2/profile_row_sorting.py', 'code/P_6_2/encode.py',
               'code/T_6_2/replay_cadical.cpp']
    report['artifact_sha256'].update({name: digest((ROOT / name).read_bytes()) for name in sources})
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        temporary = args.output.with_suffix('.tmp')
        temporary.write_text(json.dumps(report, indent=2) + '\n')
        temporary.replace(args.output)
    print(json.dumps(report, indent=2))
    return int(report['status'] != 'UNSAT_INDEPENDENT_RUP_RAM_CHECKED')


if __name__ == '__main__':
    raise SystemExit(main())
