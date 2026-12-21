"""Bind the completed primary exhaustive controls to Agent4's separate mixed audit."""
from pathlib import Path
import json,hashlib,time
HERE=Path(__file__).resolve().parent
MANIFEST='ad60c548771ff957e08412c269a511eaed8479b98c9e6e84cb1c290bf2923148'
AUDIT='a963a131c95c09d793b73f142ff333399bc14f4942ed5e6e7c846d87748a4f6f'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 st=time.monotonic();assert sha(HERE/'instance_manifest.json')==MANIFEST and sha(HERE/'independent_audit.py')==AUDIT
 p=json.loads((HERE/'instance_manifest.json').read_text());v=json.loads((HERE/'verification.json').read_text());a=json.loads((HERE/'independent_audit.json').read_text())
 for k in ('input_sha256','query_source_sha256'):assert p[k]==v[k]==a[k]
 assert p['verifier_source_sha256']==v['verifier_source_sha256']==a['primary_verifier_sha256']
 assert v['instance_manifest_sha256']==MANIFEST and a['audit_source_sha256']==AUDIT
 assert a['status']=='INDEPENDENT_FULL512_SEM12_POINT6_ENCODER_PASS'
 rows=p['all29160_actual_instances'];assert len(rows)==29160 and [r['case_id']for r in rows]==list(range(29160))
 assert len({(r['rep'],r['source_A_choice_index'],r['source_C_choice_index'])for r in rows})==29160
 for i,r in enumerate(rows):
  rep,rem=divmod(i,729);ai,ci=divmod(rem,27)
  assert (r['rep'],r['source_A_choice_index'],r['source_C_choice_index'])==(rep,ai,ci)
  assert len(r['cnf_sha256'])==64 and len(r['synthetic_target_sha256_zero_one'])==2
 for r in a['sample_actual_instance_hashes']:
  i=729*r['rep']+27*r['A']+r['C'];assert rows[i]['cnf_sha256']==r['cnf_sha256']
 assert len(a['sample_actual_instance_hashes'])==729
 models=clauses=0
 for i in range(4):
  z=json.loads((HERE/f'controls_shard{i}.json').read_text())
  assert z['status']=='FULL_BRANCH_CONTROL_SHARD_PASS'and z['shard']==i and z['shards']==4
  assert z['input_sha256']==p['input_sha256']and z['query_source_sha256']==p['query_source_sha256']and z['verifier_source_sha256']==p['verifier_source_sha256']
  assert z['cases']==rows[i::4]
  assert z['synthetic_full512_models_checked']==2*len(z['cases'])
  assert z['CNF_clauses_checked']==2*sum(r['clauses']for r in z['cases'])
  models+=z['synthetic_full512_models_checked'];clauses+=z['CNF_clauses_checked']
 assert models==v['synthetic_full512_models_checked']==58320
 assert clauses==v['CNF_clauses_checked']==1458740752
 assert v['complete_cases']==29160 and v['solver_calls']==0 and v['formal_coverage_pending']is True
 out={'status':'INDEPENDENT_COMPLETE_CONTROL_MANIFEST_BINDING_PASS','manifest_sha256':MANIFEST,'primary_verification_sha256':sha(HERE/'verification.json'),'independent_audit_source_sha256':AUDIT,'independent_audit_receipt_sha256':sha(HERE/'independent_audit.json'),'manifest_audit_source_sha256':sha(Path(__file__)),'complete_disjoint_case_set':29160,'exact_independent_sample_hash_matches':729,'primary_full_CNf_synthetic_models':models,'primary_full_CNF_clause_checks':clauses,'independent_mixed_control_replay_imported':False,'solver_calls':0,'formal_coverage_pending':True,'seconds':time.monotonic()-st}
 (HERE/'independent_manifest_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
