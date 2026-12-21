#!/usr/bin/env python3
"""Independent T7 UNSAT replay: sealed originals and an anonymous proof pipe.

The command accepts only a completed inline-verified UNSAT search. Synthetic
checker calibration is separate and provides no tensor-rank conclusion.
"""
import argparse
import importlib.util
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from reconstruct import ROOT, digest, reconstruct


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--manifest', type=Path, default=ROOT / 'results/T_7_2/rank17/status.json')
    parser.add_argument('--packets', type=Path)
    parser.add_argument('--build', type=Path, default=ROOT / '.work/agent1/T_7_2/verification-bin')
    parser.add_argument('--seconds', type=int, default=0, help='Zero means unlimited.')
    parser.add_argument('--seed', type=int, default=0)
    parser.add_argument('--calibrate-checker', action='store_true')
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    output, build = args.output.resolve(), args.build.resolve()
    if not output.is_relative_to(ROOT / '.work') or output.exists():
        parser.error('Choose a new ignored .work output path.')
    if not build.is_relative_to(ROOT / '.work') or args.seconds < 0 or args.seed < 0:
        parser.error('Build must be under .work; seconds and seed must be nonnegative.')
    receipt_path = build / 'build_receipt.json'
    receipt = json.loads(receipt_path.read_bytes())
    if receipt['status'] != 'BUILT' or not receipt['all_inputs_unchanged']:
        parser.error('A successful actual verifier build receipt is required.')
    for name, expected in receipt['inputs_pinned_before_commands'].items():
        if digest(Path(name).read_bytes()) != expected:
            parser.error('Native verifier input changed after the build.')
    for name, expected in receipt['binary_sha256'].items():
        if digest((build / name).read_bytes()) != expected:
            parser.error('Native verifier binary changed after the build.')
    if digest((ROOT / 'code/T_7_2/build_replay.py').read_bytes()) != receipt['build_source_sha256']:
        parser.error('The recorded native build producer source changed.')
    runtime_sources = (Path(__file__), ROOT / 'code/T_7_2/reconstruct.py',
        ROOT / 'code/T_7_2/encode.py', ROOT / 'code/C_6_2/encode.py',
        ROOT / 'code/C_6_2/stream_verify.py')
    runtime_pins = {str(p.relative_to(ROOT)): digest(p.read_bytes()) for p in runtime_sources}
    spec = importlib.util.spec_from_file_location('wan_chan_t7_shared_ram_replay', ROOT / 'code/C_6_2/stream_verify.py')
    shared = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    shared.SCRATCH = build
    if args.calibrate_checker:
        report = {'status': 'SYNTHETIC_RAM_CHECKER_CALIBRATION_PASSED',
            'calibration': shared.rejection_calibration(), 'rank_conclusion_claimed': False}
    else:
        contents = args.manifest.read_bytes()
        manifest = json.loads(contents)
        if manifest.get('status') != 'UNSAT_VERIFIED':
            parser.error('Replay requires an actual completed inline-verified UNSAT search.')
        cnf, reconstruction = reconstruct(manifest, packet_directory=args.packets)
        report = shared.replay(cnf, seconds=args.seconds, seed=args.seed)
        # The actual unlimited adapter is shared with T6; do not attribute
        # its built binary to the older time-limited C6 source.
        report['artifact_sha256'].pop('code/C_6_2/replay_cadical.cpp', None)
        report.update(algebra='T_7_2', tensor='truncated', field=2, dimension=7,
            output_dimension=7, rank=17, epoch=reconstruction['epoch'],
            seconds_limit=args.seconds, seed=args.seed, reconstruction=reconstruction,
            search_manifest_sha256=digest(contents), rank_conclusion_claimed=False)
    report['actual_build_receipt_sha256'] = digest(receipt_path.read_bytes())
    if any(digest((ROOT / name).read_bytes()) != expected for name, expected in runtime_pins.items()):
        raise RuntimeError('A runtime producer source changed during verification.')
    report['runtime_sources_pinned_before_operation'] = runtime_pins
    report['runtime_sources_unchanged_at_completion'] = True
    report.setdefault('artifact_sha256', {}).update({str(p.relative_to(ROOT)): digest(p.read_bytes())
        for p in (Path(__file__), ROOT / 'code/T_7_2/reconstruct.py', ROOT / 'code/T_7_2/build_replay.py',
                  ROOT / 'code/T_6_2/replay_cadical.cpp', ROOT / 'code/C_6_2/rup_check.cpp',
                  ROOT / 'code/C_6_2/stream_verify.py')})
    output.parent.mkdir(parents=True, exist_ok=True)
    with output.open('x') as stream:
        stream.write(json.dumps(report, indent=2) + '\n')
    print(json.dumps({k: report[k] for k in ('status', 'algebra', 'epoch', 'variables', 'clauses') if k in report}))
    return 0 if report['status'] in ('UNSAT_INDEPENDENT_RUP_RAM_CHECKED', 'SYNTHETIC_RAM_CHECKER_CALIBRATION_PASSED') else 1


if __name__ == '__main__':
    raise SystemExit(main())
