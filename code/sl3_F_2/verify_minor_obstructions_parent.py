"""Parent replay of frozen, independently reviewed minor certificates.

These are conditional algebraic obstructions, not CDCL refutations or a
global rank bound. No proof history is read from or written to disk.
"""
from datetime import datetime, timezone
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import time


ROOT = Path(__file__).resolve().parents[2]
PACKAGES = {
    'six_low_rankone_minor_obstruction18': (
        'f0f620852f51b771d4b9fbf15be8006a2ca0b7727f1ef86506a81ce25b36d931',
        'ff49a959e833250bca9e58c0d9413309543a98cc476d7cc8bda8586240c9063f',
        '60f96b0b9485a6c1e6343089dc167512a48438b22c8a4c705c82d0da7f817da0',
        'INDEPENDENT_TWELVE_CASE_MINOR_AUDIT_PASS',
    ),
    'code19_six_fixed_target_minor_obstruction18': (
        '927f7e1045aea81cd94e9806fbc87b12041f9c2eff60105634f77d8bf4c76712',
        'a639dee152d9738e97ad6113bc56d29a86d3cc910ffb0739f2a245df13c9f7e3',
        '282f29a97086c3048385eecfe7e166da1ae27db887e3825d8e291ba0e8864f7a',
        'INDEPENDENT_SIX_FIXED_TARGET_RAW_MINOR_AUDIT_PASS',
    ),
    'three_image_common_radicals18': (
        '3897d4169a3a6e59b0460ffa7fed689e41d709f0c8284c56d5b06e0a0939fb85',
        '7114e5b5200be9e39886903b1d274de8acc34638fd27e2146c6b1e244953b889',
        '9c62b83540fe88c8d0372ae63d46b1b1f60782f0214ea7a4ac18899b00bff70e',
        'INDEPENDENT_THREE_FIELD_GENERIC_COMMON_RADICALS_PASS',
    ),
}


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def utc():
    return datetime.now(timezone.utc).isoformat()


def main():
    env = dict(os.environ, PYTHONDONTWRITEBYTECODE='1')
    for name, (data_sha, source_sha, audit_sha, expected_status) in PACKAGES.items():
        directory = ROOT / 'proofs/sl3_F_2' / name
        pins = {'data.json': data_sha, 'verify.py': source_sha,
                'independent_audit.py': audit_sha}
        out = ROOT / 'results/sl3_F_2' / name / 'parent_audit.json'
        report = dict(status='RUNNING', started_utc=utc(),
                      global_rank_claim=None, certified_rank_interval=[18, 19],
                      complete_six_exception_cover_claim=False,
                      Lean_composition='PENDING', production_admitted=False,
                      solver_calls=0, cdcl_variables=None, cdcl_clauses=None)
        began = time.monotonic()
        try:
            for filename, digest in pins.items():
                assert sha(directory / filename) == digest, filename
            run = subprocess.run([sys.executable, str(directory / 'independent_audit.py')],
                                 cwd=ROOT, env=env, capture_output=True, text=True,
                                 timeout=60)
            assert run.returncode == 0, run.stdout + run.stderr
            audit = json.loads(run.stdout)
            assert audit['status'] == expected_status, audit['status']
            for filename, digest in pins.items():
                assert sha(directory / filename) == digest, filename
            if name == 'six_low_rankone_minor_obstruction18':
                assert len(audit['cases']) == 12
                assert audit['counts']['direct_cases'] == 9
                assert audit['counts']['binary_cases'] == 3
                assert audit['counts']['binary_leaf_candidates'] == 16
                assert audit['direct_row_vector_coverage_checked_as_sets']
                assert audit['all_binary_leaf_radical_dimensions_at_least_six']
            if name == 'three_image_common_radicals18':
                assert len(audit['cases']) == 3
                assert audit['counts']['final_parameter_generators'] == 129
                assert audit['counts']['zero_scalar_radical_entries'] == 6192
                assert all(c['radical_dimension'] == 6 for c in audit['cases'])
            report.update(status='FROZEN_INDEPENDENT_MINOR_CERTIFICATES_PARENT_REPLAY_PASS',
                          frozen_sha256=pins, independent_replay=audit,
                          parent_verifier_sha256=sha(Path(__file__)),
                          frozen_primary_files_unchanged=True)
        except BaseException as error:
            report.update(status='FAILED', error=repr(error))
            raise
        finally:
            report.update(stopped_utc=utc(), elapsed_s=round(time.monotonic()-began, 6))
            out.parent.mkdir(parents=True, exist_ok=True)
            out.write_text(json.dumps(report, indent=2)+'\n')
        print(json.dumps({'package': name, 'status': report['status'],
                          'elapsed_s': report['elapsed_s']}))


if __name__ == '__main__':
    main()
