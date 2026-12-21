"""Fresh root replay for two covers sharing one argument-taking peer checker.

Both subjects' operational JSON receipts are preserved after every phase.
"""
from pathlib import Path
import datetime,hashlib,json,subprocess,sys,time
from verify_sem_finite_parent import semantic,final_json
ROOT=Path(__file__).resolve().parents[2]
SPECS={
 '22':('semisimple_near5_thirteen_balanced_ten_profile22_SEM_six18','e669fed53e7842e0bb94f0bfaa3a03ce1da3af6591cf87c36cf612c8cfdb80f2','a15d33a2cb72e7a24bd77fd6bc2bf483f0ab6a1bb042a0c00f59e6d1cd1ba284'),
 '63':('semisimple_near5_thirteen_balanced_ten_SEM_six_subcover18','0cba4bc3f16dfd17f220bd4ae9f30b1289b53f9e638831b42a73e0f852c1e69e','035fea46cdfb5ac1ce1160cab9f451e3983cd976776697fca4c30835cfef707d')}
PEER='proofs/sl3_F_2/semisimple_near5_thirteen_balanced_ten_SEM_six_subcover18/analytic_independent_audit.py'
PEER_SHA='6d79f1893d91a790d8846e08bd837a8a7369fbcd95535a17676e5a0fb969eabf'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def utc():return datetime.datetime.now(datetime.timezone.utc).isoformat()
def main():
 start=utc();tick=time.monotonic();bases={k:ROOT/'proofs/sl3_F_2'/v[0]for k,v in SPECS.items()}
 pins={PEER:PEER_SHA}
 for k,(name,dh,vh)in SPECS.items():
  pins[f'proofs/sl3_F_2/{name}/data.json']=dh;pins[f'proofs/sl3_F_2/{name}/verify.py']=vh
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 preserved={p:p.read_bytes()for b in bases.values()for p in b.glob('*.json')if p.name!='data.json'}
 def restore():
  for p,v in preserved.items():p.write_bytes(v)
 receipts={k:{}for k in SPECS};phases=[]
 try:
  for k in('22','63'):
   base=bases[k]
   for label,command,path in [('primary',[str(base/'verify.py')],base/'verification.json'),('independent',[str(ROOT/PEER),k],base/'analytic_independent_audit.json')]:
    original=json.loads(preserved[path]);begin=utc();t=time.monotonic()
    cp=subprocess.run(['taskset','-c','18',sys.executable,'-B',*command],cwd=ROOT,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=120)
    assert cp.returncode==0,(k,label,cp.stdout[-6000:]);value=final_json(cp.stdout)
    assert 'PASS'in value['status']and semantic(value)==semantic(original),(k,label,'semantic receipt changed')
    receipts[k][label]=value;phases.append({'subject':k,'phase':label,'started_utc':begin,'stopped_utc':utc(),'elapsed_s':time.monotonic()-t})
    restore();print(json.dumps(phases[-1]),flush=True)
  for p,h in pins.items():assert sha(ROOT/p)==h,p
  assert all(p.read_bytes()==v for p,v in preserved.items())
  a=json.loads((bases['22']/'data.json').read_text())['excluded_profiles6'];b=json.loads((bases['63']/'data.json').read_text())['excluded_profiles63']
  assert len(set(a))==6 and len(set(b))==63 and not(set(a)&set(b))
  final=utc();elapsed=time.monotonic()-tick
  for k,(name,dh,vh)in SPECS.items():
   report={'status':'MATHEMATICAL_REVIEW_PRIMARY_AND_INDEPENDENT_ROOT_REPLAY_PASS_LEAN_PENDING','started_utc':start,'stopped_utc':final,'shared_parent_elapsed_s':elapsed,
    'mathematical_argument_read_and_reviewed':True,'scope':'Complete SEM-six full-line cover; analytic SEM12 premise explicit and acyclic, full lifts and all168outsideframes retained; two disjoint packets add69profiles to192, total261open48.',
    'pins':pins,'primary':receipts[k]['primary'],'independent':receipts[k]['independent'],'shared_sequential_phases':phases,
    'additional_profiles':6 if k=='22' else 63,'combined_profiles_excluded':261,'remaining_profiles_open':48,
    'all_both_subject_frozen_JSON_receipts_preserved':True,'solver_calls':0,'formal_composition_pending':True,'production_admitted':False,'global_rank_claim':None,'parent_auditor_sha256':sha(Path(__file__))}
   out=ROOT/'results/sl3_F_2'/name;out.mkdir(exist_ok=True);(out/'parent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
  print(json.dumps({'status':'BOTH_SEM_SIX_COVERS_FRESH_ROOT_PASS','elapsed_s':elapsed,'profiles_excluded':261,'profiles_open':48}),flush=True)
 finally:restore()
if __name__=='__main__':main()
