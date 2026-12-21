"""Authenticate the completed bounded batch and strictly replay RAM negatives."""
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import subprocess
import time
from ram_cdcl import REPO, utc

DRIVER_SHA = 'da1f7700bd698319da198fbafa2cfd78eb84b36a5fb028e10c67e20e9bb99d98'
QUERY_SHA = '2198f222fa9b5e0bba4696a0d518cf839f82f027179c03ba646929ffbc4d90af'
STRICT_SHA = '3ab378b24de5f68200f4d1ae413c0bac200f1b7850523fbeb0af7a258d5ea04d'
CASES = [0,1,2,3,4,5,10,14,26,27]


def digest_file(path):
    digest = hashlib.sha256()
    with Path(path).open('rb') as stream:
        while block := stream.read(1048576):
            digest.update(block)
    return digest.hexdigest()


def main():
    batch = REPO/'results/sl3_F_2/flag_minimal_live13_ten_completion_query18/batch60_20261014'
    state = json.loads((batch/'status.json').read_text())
    assert state['status'] == 'CASES_FINISHED_PENDING_REVIEW'
    assert state['driver_sha256'] == DRIVER_SHA == digest_file(REPO/'code/sl3_F_2/hold_flag_ten_completion_ram.py')
    assert state['representatives'] == CASES
    assert sorted(x['case_index'] for x in state['completed']) == CASES
    assert state['genuine_control_completion_guards_enforced'] is False
    assert state['synthetic_full_guard_controls'] == 10 and state['genuine_actual196_gadget_controls'] == 2
    holder = state['holder_pid']
    assert Path(f'/proc/{holder}').is_dir() and state['proof_holder_alive'] is True
    assert not Path(state['release_file']).exists()
    source = REPO/'proofs/sl3_F_2/flag_minimal_live13_ten_completion_query18/query.py'
    assert digest_file(source) == QUERY_SHA
    spec = importlib.util.spec_from_file_location('root_retained_middle_ten',source)
    query = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(query)
    strict = REPO/'.work/sl3_F_2/check_positive_lrat'
    assert digest_file(strict) == STRICT_SHA
    report = dict(status='RUNNING',started_utc=utc(),holder_pid=holder,
                  parent_auditor_sha256=digest_file(Path(__file__)),global_rank_claim=None,
                  release_file=state['release_file'],negative_cases=[],other_cases=[],
                  formal_status='PENDING_LEAN_ENCODER_REPLAY_AND_COMPLETE_CASE_COVER')
    began = time.monotonic()
    target = batch/'parent_retention_audit.json'
    try:
        for index in CASES:
            case = json.loads((batch/f'case_{index:02}'/'status.json').read_text())
            encoded = query.encode_case(index)
            assert encoded['enforce_completion_guards'] is True
            assert (case['variables'],case['clauses']) == (encoded['nvars'],len(encoded['clauses']))
            assert case['cnf_sha256'] == query.cnf_sha256(encoded)
            assert case['holder_pid'] == holder
            assert not Path(f"/proc/{case['solver_pid']}").exists()
            assert not Path(f"/proc/{case['checker_pid']}").exists()
            if case['status'].startswith('UNSAT_STATIC_STRICT_VERIFIED'):
                for key in ('cnf_path','proof_path'):
                    path = Path(case[key])
                    assert str(path).startswith(f'/proc/{holder}/fd/')
                    assert 'memfd:' in os.readlink(path)
                assert digest_file(case['cnf_path']) == case['cnf_sha256']
                assert Path(case['proof_path']).stat().st_size == case['proof_bytes']
                assert digest_file(case['proof_path']) == case['proof_sha256']
                checked = subprocess.run([str(strict),case['cnf_path'],case['proof_path']],
                                         capture_output=True,text=True,timeout=180)
                assert checked.returncode == 0 and 'c VERIFIED_POSITIVE_LRAT' in checked.stdout
                report['negative_cases'].append(dict(case_index=index,cnf_sha256=case['cnf_sha256'],
                    proof_sha256=case['proof_sha256'],proof_bytes=case['proof_bytes'],
                    proof_path=case['proof_path'],cnf_path=case['cnf_path'],
                    root_strict_checker_exit=checked.returncode,root_strict_checker_output=checked.stdout+checked.stderr))
            else:
                assert case['status']=='UNKNOWN_TIMEOUT',case
                report['other_cases'].append(dict(case_index=index,status=case['status'],
                    elapsed_s=case['elapsed_s'],cnf_sha256=case['cnf_sha256']))
        assert len(report['negative_cases']) == state['retained_proofs']
        report.update(status='ROOT_RETAINED_RAM_HASHES_AND_STATIC_STRICT_REPLAY_PASS',
                      all_case_formulae_rebuilt=True,retained_proofs=state['retained_proofs'],
                      retained_proof_bytes=sum(c['proof_bytes'] for c in report['negative_cases']),
                      no_remaining_worker_processes=True,proof_holder_alive=True,
                      production_admitted=False,branch_exclusion_claim=False)
    except BaseException as error:
        report.update(status='FAILED',error=repr(error))
        raise
    finally:
        report.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-began,6))
        target.write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__ == '__main__':
    main()
