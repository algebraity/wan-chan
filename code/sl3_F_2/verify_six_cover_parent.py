"""Parent replay of the complete frozen six-omission hybrid cover."""
from datetime import datetime, timezone
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import time


ROOT = Path(__file__).resolve().parents[2]
DIRECTORY = ROOT / 'proofs/sl3_F_2/six_low_rank4_obstruction18'
PINS = {
    'data.json': 'a7a629a91f204ce4371482ab0d6a67379f05afd00dea0f75578c7fcd361ecec3',
    'six_cover.json': 'e9965bfe71a67cea011c28c26d44215d7bd22c30af7871e0d08e10feeab24130',
    'verify.py': '4af31c5bd7c5b3428811ee73608442e3b19acdcb9c30f979d0e9a1fbacc3bf0b',
}


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def utc():
    return datetime.now(timezone.utc).isoformat()


def main():
    out = ROOT / 'results/sl3_F_2/six_low_rank4_obstruction18/parent_audit.json'
    out.parent.mkdir(parents=True, exist_ok=True)
    report = dict(status='RUNNING', started_utc=utc(), frozen_sha256=PINS,
                  parent_verifier_sha256=sha(Path(__file__)),
                  certified_rank_interval=[18, 19], global_rank_claim=None,
                  formalization_pending=True, production_admitted=False,
                  global_minimum6_assumed=False, solver_calls=0,
                  cdcl_variables=None, cdcl_clauses=None)
    out.write_text(json.dumps(report, indent=2)+'\n')
    began = time.monotonic()
    try:
        for name, digest in PINS.items():
            assert sha(DIRECTORY / name) == digest, name
        env = dict(os.environ, PYTHONDONTWRITEBYTECODE='1')
        run = subprocess.run([sys.executable, str(DIRECTORY / 'verify.py')],
                             cwd=ROOT, env=env, capture_output=True, text=True,
                             timeout=600)
        assert run.returncode == 0, run.stdout + run.stderr
        result = json.loads(run.stdout)
        assert result['status'] == 'COMPLETE_SIX_EXCEPTION_RANKONE_OBSTRUCTION_PASS'
        assert result['counts']['literal_subset_maps'] == 65892
        assert result['counts']['representative_cases'] == 581
        assert result['counts']['direct_radical_cases'] == 526
        assert result['counts']['binary_image_cases'] == 55
        assert result['counts']['affine_minor_hints'] == 381
        assert result['counts']['affine_hints_with_boolean_square_reduction'] == 0
        for name, digest in PINS.items():
            assert sha(DIRECTORY / name) == digest, name
        report.update(status='COMPLETE_FROZEN_SIX_OMISSION_HYBRID_PARENT_REPLAY_PASS',
                      replay=result, frozen_primary_files_unchanged=True,
                      selected_code_branch_rank4_low_count_lower_bound=7,
                      field_scope='Complete cover over F2 with fixed canonical first factors')
        independent = DIRECTORY / 'independent_audit.json'
        if independent.exists():
            audit = json.loads(independent.read_text())
            assert audit['status'] == 'INDEPENDENT_COMPLETE_SIX_OMISSION_HYBRID_AUDIT_PASS'
            assert audit['data_sha256'] == PINS['data.json']
            assert audit['six_cover_sha256'] == PINS['six_cover.json']
            assert audit['analytic_verifier_sha256'] == PINS['verify.py']
            assert sha(DIRECTORY / 'independent_audit.py') == audit['independent_audit_sha256']
            report['independent_audit_sha256'] = audit['independent_audit_sha256']
            report['independent_review_status'] = 'PASS'
        else:
            report['independent_review_status'] = 'PENDING'
    except BaseException as error:
        report.update(status='FAILED', error=repr(error))
        raise
    finally:
        report.update(stopped_utc=utc(), elapsed_s=round(time.monotonic()-began, 6))
        out.write_text(json.dumps(report, indent=2)+'\n')
    print(json.dumps({k: v for k, v in report.items() if k != 'replay'}, indent=2))


if __name__ == '__main__':
    main()
