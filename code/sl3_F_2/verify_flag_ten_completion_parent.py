"""Root replay of the free-factor middle-ten completion-query package."""
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import time

from ram_cdcl import REPO, utc

SPEC = REPO / 'proofs/sl3_F_2/flag_minimal_live13_ten_completion_query18'
PINS = {
    'data.json': '9949d9c9d04a60d7961dae1f36388eb84bade03161f8e0ecf8ee1a7d05bf7275',
    'query.py': '2198f222fa9b5e0bba4696a0d518cf839f82f027179c03ba646929ffbc4d90af',
    'verify.py': '6ebf26b7eb475b36c03b5ead33e8288ba5bee929b8a0a212b41298c5e18475e0',
    'independent_audit.py': 'aa113654bca9a2da9462daaf12f45877213c7447c4b51d7d94d36a45e2a035b1',
}


def main():
    for name, digest in PINS.items():
        assert hashlib.sha256((SPEC / name).read_bytes()).hexdigest() == digest, name
    cover = json.loads((REPO / 'results/sl3_F_2/flag_minimal_live13_middle_ten_codes18/parent_audit.json').read_text())
    assert 'PASS' in cover['status']
    report = dict(status='RUNNING', started_utc=utc(), pins=PINS, global_rank_claim=None,
                  formal_composition_pending=True, production_admitted=False,
                  parent_auditor_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest())
    destination = REPO / 'results/sl3_F_2/flag_minimal_live13_ten_completion_query18/parent_audit.json'
    destination.parent.mkdir(parents=True, exist_ok=True)
    started = time.monotonic()
    try:
        outputs = {}
        for source in ('verify.py', 'independent_audit.py'):
            result = subprocess.run([sys.executable, '-B', str(SPEC / source)], cwd=REPO,
                                    capture_output=True, text=True, timeout=120)
            assert result.returncode == 0, result.stdout + result.stderr
            value = json.loads(result.stdout)
            assert 'PASS' in value['status']
            outputs[source] = value
        primary, peer = outputs['verify.py'], outputs['independent_audit.py']
        assert primary['actual_cases'] == peer['actual_query_cases'] == 64
        assert primary['free_factor_bits'] == peer['free_raw_opposite_bits'] == 182
        assert primary['free_commonline_bits'] == peer['free_raw_commonline_bits'] == 6
        assert primary['threshold_records_checked'] == peer['threshold_records_checked'] == 1024
        assert primary['actual_query_clauses'] == peer['actual_query_clauses_checked'] == 759104
        assert primary['full_guard_synthetic_controls'] == peer['full_guard_synthetic_controls'] == 64
        assert primary['genuine_controls_completion_guards_disabled'] is True
        assert peer['genuine_guard_clauses_disabled_explicitly'] is True
        assert peer['query_negative_claim'] is False
        for name, digest in PINS.items():
            assert hashlib.sha256((SPEC / name).read_bytes()).hexdigest() == digest
        report.update(status='INDEPENDENT_AND_ROOT_FULL_COMPLETION_QUERY_REPLAY_PASS_LEAN_PENDING',
                      primary=primary, independent=peer, mathematical_scope_reviewed=True,
                      actual_coefficients=196, all_opposite_factor_bits_free=182,
                      all_commonline_bits_free=6, query_negative_claim=False,
                      genuine_controls_completion_guards_enabled=False,
                      complete_case_count=64, actual_orbit_count=10)
    except BaseException as error:
        report.update(status='FAILED', error=repr(error))
        raise
    finally:
        report.update(stopped_utc=utc(), elapsed_s=round(time.monotonic()-started, 6))
        destination.write_text(json.dumps(report, indent=2)+'\n')
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    main()
