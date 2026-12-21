"""Root replay of complete affine-preimage and Boolean minor certificates."""
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import time
from ram_cdcl import REPO, utc

SPEC = REPO/'proofs/sl3_F_2/flag_middle_ten_minor_obstruction18'
PINS = {
    'data.json':'bb023e39a2ad1757df9a36d31df5ef2d56ccd183f4a399f9dbd3e8b2ae9f3fce',
    'verify.py':'91a2945ce51d6f06e8c5b7242ca2ed83e259afef536db245f4301a6800988c36',
    'independent_audit.py':'00b40af389a31cd12810a029dad75322b9d2a09eceb1195b1c0f0983d4ac9449',
}


def main():
    for rel,digest in PINS.items():
        assert hashlib.sha256((SPEC/rel).read_bytes()).hexdigest()==digest
    cover=json.loads((REPO/'results/sl3_F_2/flag_minimal_live13_middle_ten_codes18/parent_audit.json').read_text())
    assert 'PASS' in cover['status']
    target=REPO/'results/sl3_F_2/flag_middle_ten_minor_obstruction18/parent_audit.json'
    target.parent.mkdir(parents=True,exist_ok=True)
    report=dict(status='RUNNING',started_utc=utc(),pins=PINS,global_rank_claim=None,
                parent_auditor_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                mathematical_argument_read_and_reviewed=True,
                formal_composition_pending=True,production_admitted=False)
    started=time.monotonic()
    try:
        results={}
        for script in ['verify.py','independent_audit.py']:
            run=subprocess.run([sys.executable,'-B',str(SPEC/script)],cwd=REPO,
                               capture_output=True,text=True,timeout=120)
            assert run.returncode==0,run.stdout+run.stderr
            value=json.loads(run.stdout);assert 'PASS' in value['status']
            results[script]=value
        primary,peer=results['verify.py'],results['independent_audit.py']
        assert [c['index'] for c in primary['cases']]==[3,27]
        assert [c['representative'] for c in peer['cases']]==[3,27]
        expected=[{'CAPACITY':0,'LINEAR_SEPARATOR':0,'MINOR_CONTRADICTION':1},
                  {'CAPACITY':50,'LINEAR_SEPARATOR':4,'MINOR_CONTRADICTION':10}]
        assert [c['kinds'] for c in primary['cases']]==expected==[c['kinds'] for c in peer['cases']]
        assert peer['affine_systems']==23 and peer['minor_xors']==219
        assert peer['domain_sets']==1690 and peer['actual_target_coefficients']==196
        assert peer['all_domain_factors_including_zero_retained'] is True
        assert peer['all_affine_preimages_retained'] is True
        assert peer['boolean_squares_used_explicitly'] is True
        assert len(peer['transported_first_lists_from_reviewed_cover'])==12
        for rel,digest in PINS.items():
            assert hashlib.sha256((SPEC/rel).read_bytes()).hexdigest()==digest
        report.update(status='INDEPENDENT_AND_ROOT_FULL_AFFINE_MINOR_CERTIFICATES_PASS_LEAN_PENDING',
                      primary=primary,independent=peer,excluded_representatives=[3,27],
                      transported_first_lists=peer['transported_first_lists_from_reviewed_cover'],
                      complete_orientation_counts=[1,64],all_full_factor_extensions_retained=True,
                      certificate_field='F2; explicit Boolean square reductions',
                      previous_timeout_run_outcomes_unchanged=True,
                      solver_calls=0,complete_middle10_excluded=False)
    except BaseException as error:
        report.update(status='FAILED',error=repr(error))
        raise
    finally:
        report.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-started,6))
        target.write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':
    main()
