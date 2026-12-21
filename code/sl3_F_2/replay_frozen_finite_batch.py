"""Fresh finite replays of pinned analytic packages, preserving frozen receipts.

This checks certificate execution and receipt agreement. It does not replace a
mathematical scope review or Lean verification. The manifest names every pin.
"""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import time

from ram_cdcl import REPO, utc
from verify_sem_finite_parent import final_json, semantic


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--manifest', type=Path, required=True)
    parser.add_argument('--out', type=Path, required=True)
    parser.add_argument('--cpu', type=int, default=18)
    parser.add_argument('--timeout', type=float, default=300)
    args = parser.parse_args()
    manifest_bytes = args.manifest.read_bytes()
    records = json.loads(manifest_bytes)
    report = dict(status='RUNNING', started_utc=utc(), packages=[],
                  manifest_sha256=hashlib.sha256(manifest_bytes).hexdigest(),
                  auditor_sha256=sha(Path(__file__)), solver_calls=0,
                  scope='Finite replay only; independent semantic reviews and Lean gates remain distinct.',
                  production_changed=False, global_rank_claim=None)
    args.out.parent.mkdir(parents=True, exist_ok=True)

    def save():
        args.out.write_text(json.dumps(report, indent=2) + '\n')

    save()
    for record in records:
        name = record['package']
        assert Path(name).name == name
        base = REPO / 'proofs/sl3_F_2' / name
        pins = record['pins']
        assert set(pins) == {'data.json', 'verify.py', 'independent_audit.py',
                            'verification.json', 'independent_audit.json'}
        assert all(sha(base / p) == h for p, h in pins.items())
        preserved = {p: p.read_bytes() for p in base.glob('*.json')
                     if p.name != 'data.json'}
        started = utc()
        tick = time.monotonic()
        outputs = {}
        try:
            for source, receipt in [('verify.py', 'verification.json'),
                                    ('independent_audit.py', 'independent_audit.json')]:
                result = subprocess.run(
                    ['taskset', '-c', str(args.cpu), sys.executable, '-B', str(base / source)],
                    cwd=REPO, capture_output=True, text=True, timeout=args.timeout)
                assert result.returncode == 0, (source, result.stdout, result.stderr)
                value = final_json(result.stdout)
                assert 'PASS' in value['status'] and value.get('solver_calls', 0) == 0
                assert semantic(value) == semantic(json.loads(preserved[base / receipt])), source
                outputs[source] = value
                for path, blob in preserved.items():
                    path.write_bytes(blob)
            assert all(sha(base / p) == h for p, h in pins.items())
            entry = dict(package=name, status='FROZEN_PRIMARY_AND_PEER_FINITE_ROOT_REPLAY_PASS',
                         started_utc=started, stopped_utc=utc(),
                         elapsed_s=round(time.monotonic() - tick, 6), pins=pins,
                         primary=outputs['verify.py'], independent=outputs['independent_audit.py'],
                         frozen_receipts_preserved=True, semantic_receipts_unchanged=True,
                         semantic_scope_reviewed_by_this_finite_driver=False,
                         solver_calls=0, formal_composition_pending=True,
                         production_admitted=False, global_rank_claim=None)
            destination = REPO / 'results/sl3_F_2' / name
            destination.mkdir(parents=True, exist_ok=True)
            (destination / 'finite_root_audit.json').write_text(json.dumps(entry, indent=2) + '\n')
            report['packages'].append(entry)
            save()
            print(json.dumps(dict(package=name, status=entry['status'],
                                  elapsed_s=entry['elapsed_s'])), flush=True)
        except BaseException as error:
            report.update(status='FAILED', failed_package=name, error=repr(error), stopped_utc=utc())
            save()
            raise
        finally:
            for path, blob in preserved.items():
                path.write_bytes(blob)
    assert args.manifest.read_bytes() == manifest_bytes
    report.update(status='ALL_PINNED_PRIMARY_AND_PEER_FINITE_REPLAYS_PASS', stopped_utc=utc())
    save()
    print(json.dumps(dict(status=report['status'], packages=len(report['packages']))), flush=True)


if __name__ == '__main__':
    main()
