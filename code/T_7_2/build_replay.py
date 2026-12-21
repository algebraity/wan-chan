#!/usr/bin/env python3
"""Build the established independent RAM checker and unlimited replay adapter."""
import argparse
from datetime import datetime, timezone
import hashlib
import json
import os
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parents[2]


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def now():
    return datetime.now(timezone.utc).isoformat()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--build', type=Path, default=ROOT / '.work/agent1/T_7_2/verification-bin')
    parser.add_argument('--cadical', type=Path, default=Path(os.environ.get('CADICAL_DIR', '/hdd/math/f2-sat/tools/cadical')))
    args = parser.parse_args()
    build, cadical = args.build.resolve(), args.cadical.resolve()
    if not build.is_relative_to(ROOT / '.work') or (build.exists() and any(build.iterdir())):
        parser.error('Choose a new empty build directory under .work.')
    build.mkdir(parents=True, exist_ok=True)
    sources = [ROOT / 'code/C_6_2/rup_check.cpp', ROOT / 'code/T_6_2/replay_cadical.cpp']
    dependencies = [cadical / 'src/cadical.hpp', cadical / 'src/tracer.hpp', cadical / 'build/libcadical.a']
    pins = {str(p): sha(p) for p in sources + dependencies}
    commands = [
        ['c++', '-O2', '-std=c++17', str(sources[0]), '-o', str(build / 'rup_check')],
        ['c++', '-O2', '-std=c++17', '-I' + str(cadical / 'src'), str(sources[1]),
         str(dependencies[2]), '-o', str(build / 'replay_cadical')],
    ]
    report = {'status': 'BUILDING', 'started_utc': now(), 'inputs_pinned_before_commands': pins,
        'compiler_version': subprocess.run(['c++', '--version'], capture_output=True, text=True, check=True).stdout.splitlines()[0],
        'commands': [], 'scope': 'Fresh native verifier/adapter build; no solver replay or tensor-rank conclusion.'}
    for command in commands:
        started = now()
        run = subprocess.run(command, capture_output=True, text=True)
        report['commands'].append({'command': command, 'started_utc': started,
            'stopped_utc': now(), 'exitcode': run.returncode, 'stdout': run.stdout, 'stderr': run.stderr})
        if run.returncode:
            raise RuntimeError('RAM verifier build failed: ' + run.stderr)
    assert all(sha(Path(p)) == expected for p, expected in pins.items())
    report.update(status='BUILT', stopped_utc=now(), all_inputs_unchanged=True,
        binary_sha256={name: sha(build / name) for name in ('rup_check', 'replay_cadical')},
        build_source_sha256=sha(Path(__file__)))
    with (build / 'build_receipt.json').open('x') as stream:
        stream.write(json.dumps(report, indent=2) + '\n')
    print(json.dumps({'status': 'BUILT', 'binary_sha256': report['binary_sha256']}))


if __name__ == '__main__':
    main()
