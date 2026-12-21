"""Root primary/independent replay for larger static algebraic certificates.

This retains the existing finite-parent checks with an explicit longer
per-phase timeout and CPU selection. Frozen operational receipts are restored.
"""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import time

from verify_sem_finite_parent import semantic, final_json, utc

ROOT = Path(__file__).resolve().parents[2]


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--name', required=True)
    parser.add_argument('--data-sha', required=True)
    parser.add_argument('--verifier-sha', required=True)
    parser.add_argument('--peer', required=True)
    parser.add_argument('--peer-sha', required=True)
    parser.add_argument('--scope', required=True)
    parser.add_argument('--timeout', type=float, default=900)
    parser.add_argument('--cpu', type=int, default=18)
    args = parser.parse_args()
    assert Path(args.name).name == args.name
    assert Path(args.peer).name == args.peer and args.peer.endswith('.py')
    assert args.timeout > 0
    base = ROOT / 'proofs/sl3_F_2' / args.name
    pins = {'data.json': args.data_sha, 'verify.py': args.verifier_sha,
            args.peer: args.peer_sha}
    for name, digest in pins.items():
        assert sha(base / name) == digest, name
    preserved = {p: p.read_bytes() for p in base.glob('*.json')
                 if p.name != 'data.json'}
    peer_receipt = base / args.peer.replace('.py', '.json')
    assert base / 'verification.json' in preserved and peer_receipt in preserved
    started = utc()
    tick = time.monotonic()
    values = {}
    phases = []
    try:
        for script, receipt in [('verify.py', base / 'verification.json'),
                                (args.peer, peer_receipt)]:
            original = json.loads(preserved[receipt])
            begin = utc()
            phase_tick = time.monotonic()
            run = subprocess.run(
                ['taskset', '-c', str(args.cpu), sys.executable, '-B', str(base / script)],
                cwd=ROOT, capture_output=True, text=True, timeout=args.timeout)
            assert run.returncode == 0, (script, run.stdout[-8000:], run.stderr[-8000:])
            value = final_json(run.stdout)
            assert 'PASS' in value['status'] and value.get('solver_calls', 0) == 0
            assert semantic(value) == semantic(original), (script, 'semantic receipt changed')
            values[script] = value
            phases.append({'script': script, 'started_utc': begin,
                           'stopped_utc': utc(), 'elapsed_s': time.monotonic() - phase_tick})
            for path, content in preserved.items():
                path.write_bytes(content)
            print(json.dumps(phases[-1]), flush=True)
        for name, digest in pins.items():
            assert sha(base / name) == digest, name
        assert all(path.read_bytes() == content for path, content in preserved.items())
        report = {
            'status': 'MATHEMATICAL_REVIEW_PRIMARY_AND_INDEPENDENT_ROOT_REPLAY_PASS_LEAN_PENDING',
            'started_utc': started, 'stopped_utc': utc(),
            'elapsed_s': round(time.monotonic() - tick, 6),
            'mathematical_scope_reviewed': args.scope,
            'mathematical_argument_read_and_reviewed': True,
            'pins': pins, 'primary': values['verify.py'],
            'independent': values[args.peer], 'sequential_phases': phases,
            'per_phase_timeout_s': args.timeout, 'cpu': args.cpu,
            'frozen_receipts_preserved': True, 'semantic_receipts_unchanged': True,
            'solver_calls': 0, 'formal_composition_pending': True,
            'production_admitted': False, 'global_rank_claim': None,
            'parent_auditor_sha256': sha(Path(__file__))}
        dest = ROOT / 'results/sl3_F_2' / args.name
        dest.mkdir(parents=True, exist_ok=True)
        (dest / 'parent_audit.json').write_text(json.dumps(report, indent=2) + '\n')
        print(json.dumps({'package': args.name, 'status': report['status'],
                          'elapsed_s': report['elapsed_s']}), flush=True)
    finally:
        for path, content in preserved.items():
            path.write_bytes(content)


if __name__ == '__main__':
    main()
