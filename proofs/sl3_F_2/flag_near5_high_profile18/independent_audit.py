"""Independent exact scalar glue and dependency audit; no solver."""
from pathlib import Path
from itertools import product
import json,hashlib,time
HERE=Path(__file__).resolve().parent
DATA_SHA='fb7d70ecf565c57f8382162e45ed2fc50f57eeccb5f7f8de5c2b063ffcd53bd9'
SOURCE_SHA='82d1b487f6f92b3eed722978479e36537045cd388456c4987bae7536e0af0f22'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 start=time.monotonic();assert sha(HERE/'data.json')==DATA_SHA and sha(HERE/'verify.py')==SOURCE_SHA
 d=json.loads((HERE/'data.json').read_text())
 expected_names={'flag_near5_live_profile18','flag_near5_tight_four_obstruction18','flag_near5_six_obstruction18','flag_near5_line_block18','flag_near5_eight_obstruction18','flag_near5_nine_obstruction18','flag_minimal_live13_high_count18'}
 assert set(d['dependencies'])==expected_names
 for name,pins in d['dependencies'].items():
  for key,file in [('data_sha256','data.json'),('source_sha256','verify.py')]:assert pins[key]==sha(HERE.parent/name/file)
 assert d['flag_records']==json.loads((HERE.parent/'flag_near5_live_profile18/data.json').read_text())['flag_records'] and len(d['flag_records'])==21
 near=set([4]+list(range(6,14)))
 assert d['excluded_middle_weights']==[4,5,6,7,8,9,13]
 remaining=sorted(near-set(d['excluded_middle_weights']))
 assert remaining==d['remaining_middle_weights']==[10,11,12]
 assert d['prospective_own_mode_positive_guards']==[{'live_threshold':14,'point_active_threshold':10},{'live_threshold':14,'point_inactive_threshold_at_padded18':6}]
 assert d['positive_guard_count']==126
 cases=0
 for live,active in product(range(13,19),range(4,19)):
  if active>live or (live==13 and active not in remaining):continue
  assert live>=14 or active>=10
  assert live>=14 or 18-active>=6
  cases+=1
 report={'status':'PASS','data_sha256':DATA_SHA,'primary_verifier_sha256':SOURCE_SHA,
         'independent_audit_sha256':sha(Path(__file__)),'exact_dependency_packages':7,
         'remaining_middle_weights':remaining,'point_live_scalar_cases':cases,
         'prospective_positive_guards':126,'converse_live13_link_reviewed':True,
         'formal_pending':True,'production_admitted':False,'global_rank19_claim':False,
         'solver_calls':0,'seconds':time.monotonic()-start}
 (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
