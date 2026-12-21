"""Root independent replay of the prepared common-line packet; no admission."""
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import time
from ram_cdcl import REPO, utc


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def main():
    spec=REPO/'proofs/sl3_F_2/flag_six_common_lines_capacity18'
    source=REPO/'code/sl3_F_2/flag_six_common_lines_capacity18.py'
    packet=REPO/'.work/sl3_F_2/flag_six_common_lines_packet18.json'
    assert sha(source)=='0eb0800a723adb581bd2d5de234ee551ab02fb66a86de143ba1e6ba0ebc53c7d'
    assert sha(packet)=='89193e090ee613b226e1b964a942b436016c27128d7a1c2c9ecd0e03e59b59a4'
    assert sha(spec/'independent_audit.py')=='b2a4c44b074dc782313f4b6c62e983cdb1d7b8ae9735fc58faabbcebb8324b7d'
    manifest=REPO/'.work/sl3_F_2/admitted_tau18.json'
    manifest_bytes=manifest.read_bytes()
    assert len(json.loads(manifest_bytes))==14
    assert hashlib.sha256(manifest_bytes).hexdigest()=='1d5289582d049b2b32fbc1f3e128193f9f21ea8c2871aebfbe37e21d982c004a'
    prepared=REPO/'results/sl3_F_2/flag_six_common_lines_capacity18/prepared_formula.json'
    formula=json.loads(prepared.read_text())
    assert formula['status']=='PREPARED_FULL_CNF_RECONSTRUCTION_PASS_NOT_ADMITTED'
    assert formula['manifest_sha256']==hashlib.sha256(manifest_bytes).hexdigest()
    assert (formula['variables'],formula['clauses'])==(1085998,3056947)
    assert formula['cnf_sha256']=='5b4c6e695e6678cfd7e66009dcedace3cc8e335f7b0f9f3b019529f4ab129123'
    assert sha(formula['ram_formula'])==formula['cnf_sha256']
    report=dict(status='RUNNING',started_utc=utc(),global_rank_claim=None,
                mathematical_argument_read_and_reviewed=True,
                parent_auditor_sha256=sha(Path(__file__)),
                prepared_formula_metadata_sha256=sha(prepared),
                manifest_sha256=hashlib.sha256(manifest_bytes).hexdigest())
    started=time.monotonic()
    target=REPO/'results/sl3_F_2/flag_six_common_lines_capacity18/parent_preparation_audit.json'
    try:
        run=subprocess.run([sys.executable,'-B',str(spec/'independent_audit.py')],cwd=REPO,
                           capture_output=True,text=True,timeout=120)
        assert run.returncode==0,run.stdout+run.stderr
        peer=json.loads(run.stdout)
        assert peer['status']=='INDEPENDENT_WEIGHT6_FREE_LINES_POSITIVE_COUNTER_AND_PACKET_PASS'
        assert peer['new_variables']==34470 and peer['clauses_reconstructed']==104679
        assert peer['all_counter_guard_uses_positive'] is True
        assert peer['full_existential_lines_and_markers_retained'] is True
        assert peer['nontrigger_intended_bypass_available'] is True
        assert peer['odd_intersection_negative_control_rejected'] is True
        assert manifest.read_bytes()==manifest_bytes
        report.update(status='INDEPENDENT_AND_ROOT_PREPARED_COMMON_LINE_PACKET_PASS_LEAN_PENDING',
                      independent=peer,prospective_full_formula=formula,
                      packet_sha256=sha(packet),source_sha256=sha(source),
                      new_variables=34470,new_clauses=104679,guard_clauses=27531,
                      production_stages=14,production_admitted=False,
                      actual_Lean_bridge_pending=True,exact_full_CNF_Lean_bridge_pending=True)
    except BaseException as error:
        report.update(status='FAILED',error=repr(error))
        raise
    finally:
        report.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-started,6))
        target.write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':
    main()
