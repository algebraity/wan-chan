"""Admit packet9 only after the completed full-model independent parent audit."""
import hashlib
import json
import os
from pathlib import Path
from ram_cdcl import REPO, utc

NAMES=['plane65_capacity18','minimal_factors18','pencil_capacity18',
       'fresh_capacity18','plane13_capacity18','two_eights_capacity18',
       'flag_live14_capacity18','regular_tight_live_capacity18']
PACKET_SHA='09bff844f930393136263923d2c9c73cb40fc4ee5b10fb79032cc790496f8f12'
FULL_SHA='272c207d5690d63b40e5720420cdb4c3377f7e7a414e1c71ed612763b3d60fbf'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    audit_path=REPO/'.work/sl3_F_2/radical_live_pairs_parent_pre_admission.json'
    audit=json.loads(audit_path.read_text())
    assert audit['status']=='PARENT_RADICAL_LIVE_PAIRS_UNCONDITIONAL_MODEL_AND_EXACT_BYTES_VERIFIED'
    assert audit['axiom_count']==124 and audit['axioms_equal_lower18_exactly']
    assert audit['Lean_python_bytes_identical'] and audit['parent_Lean_exit_code']==0
    assert (audit['variables'],audit['clauses'])==(966289,2760202)
    assert audit['packet_sha256']==PACKET_SHA and audit['full_cnf_sha256']==FULL_SHA
    manifest_path=REPO/'.work/sl3_F_2/admitted_tau18.json'
    original=manifest_path.read_bytes();manifest=json.loads(original)
    assert [e['name'] for e in manifest]==NAMES
    assert hashlib.sha256(original).hexdigest()==audit['manifest_before_sha256']
    formal_path=REPO/'lean/sl3_F_2/radical_live_pairs_capacity18/verification.json'
    formal=json.loads(formal_path.read_text())
    assert formal['status']=='UNCONDITIONAL_RADICAL_LIVE_PAIRS_MODEL_AND_EXACT_FULL_CNF_LEAN_VERIFIED'
    assert sha(formal_path)==audit['formal_verification_sha256']
    assert sha(REPO/'code/sl3_F_2/verify_radical_live_pairs_parent.py')==audit['parent_auditor_sha256']
    for rel,digest in audit['formal_source_hashes'].items():
        assert sha(REPO/rel)==digest,rel
    packet_path=REPO/'.work/sl3_F_2/radical_live_pairs_packet18.json'
    assert sha(packet_path)==PACKET_SHA
    packet=json.loads(packet_path.read_text())
    assert packet['start_var']==831046 and packet['variables']==966289
    assert len(packet['clauses'])==362208
    for rel,digest in packet['source_sha256'].items():
        assert sha(REPO/rel)==digest,rel
    baseline=json.loads((REPO/'results/sl3_F_2/regular_tight_live_capacity18/parent_admission.json').read_text())
    assert audit['fully_qualified_axioms']==baseline['fully_qualified_axioms']
    entry=dict(name='radical_live_pairs_capacity18',admitted_by='Agent1',lean_verified=True,
               clauses_file=str(packet_path),clauses_sha256=PACKET_SHA,
               formalization='lean/sl3_F_2/radical_live_pairs_capacity18/Main.lean',
               semantic_review='lean/sl3_F_2/radical_live_pairs_capacity18/README.md',
               verification='lean/sl3_F_2/radical_live_pairs_capacity18/verification.json',
               full_cnf_sha256=FULL_SHA)
    candidate=(json.dumps(manifest+[entry],indent=2)+'\n').encode()
    record=dict(audit,status='RADICAL_LIVE_PAIRS_PACKET_ADMITTED_AFTER_PARENT_AUDIT',
                admitted_utc=utc(),admission=entry,
                manifest_after_sha256=hashlib.sha256(candidate).hexdigest(),
                admission_script_sha256=sha(Path(__file__)),global_rank_claim=None)
    result_dir=REPO/'results/sl3_F_2/radical_live_pairs_capacity18';result_dir.mkdir(parents=True,exist_ok=True)
    temp_manifest=manifest_path.with_name('admitted_tau18.radical-pairs-next.json')
    temp_audit=result_dir/'parent_admission.next.json'
    temp_manifest.write_bytes(candidate);temp_audit.write_text(json.dumps(record,indent=2)+'\n')
    assert manifest_path.read_bytes()==original
    os.replace(temp_manifest,manifest_path)
    os.replace(temp_audit,result_dir/'parent_admission.json')
    print(json.dumps({k:record[k] for k in ('status','admitted_utc','variables','clauses','axiom_count','full_cnf_sha256')}))


if __name__=='__main__':
    main()
