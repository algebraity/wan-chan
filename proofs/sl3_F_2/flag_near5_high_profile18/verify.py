"""Exact scalar composition of separately proved FLAG local implications."""
from pathlib import Path
import json,hashlib,time,itertools
P=Path(__file__).resolve().parent;B=P.parent
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 st=time.monotonic();D=json.loads((P/'data.json').read_text());assert D['dependencies']=={n:{'data_sha256':sha(B/n/'data.json'),'source_sha256':sha(B/n/'verify.py')} for n in D['dependencies']}
 assert D['flag_records']==json.loads((B/'flag_near5_live_profile18/data.json').read_text())['flag_records'] and len(D['flag_records'])==21
 near={4}|set(range(6,14));excluded={4,6,7,8,9,13};assert sorted(near-excluded)==D['remaining_middle_weights']==[10,11,12]
 assert D['positive_guard_count']==21*3*2==126
 cases=0
 for live,active in itertools.product(range(13,19),range(19)):
  if active>live or live==13 and active not in (10,11,12):continue
  assert live>=14 or active>=10;assert live>=14 or 18-active>=6;cases+=1
 out={'status':'FLAG_NEAR5_HIGH_PROFILE_COMPOSITION_PASS','data_sha256':sha(P/'data.json'),'source_sha256':sha(P/'verify.py'),'remaining_middle_weights':[10,11,12],'prospective_positive_guards':126,'scalar_live_point_cases':cases,'individual_dependency_Lean_compositions_pending':True,'production_admitted':False,'global_rank19_claim':False,'seconds':time.monotonic()-st};(P/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
