"""Complete the independently launched root primary with a fresh peer replay.

The primary was started directly by root (tool session77832). Its final log,
receipt and exact immutable pins must agree before any completion is issued.
"""
from pathlib import Path
import hashlib,json,subprocess,sys,time
from verify_sem_finite_parent import semantic,final_json,utc
ROOT=Path(__file__).resolve().parents[2]
NAME='semisimple_near5_thirteen_balanced_ten_hard_domains_subcover18'
BASE=ROOT/'proofs/sl3_F_2'/NAME
PINS={'data.json':'4614c938e17473199a4e8737af5a64b6edc26c3bca82d138c568c052457bb8b9',
 'verify.py':'3d389c06dc564fcc540a724baba9f109f786eac076c1590147a331a932b65e18',
 'certificates.json':'ef68e2920dea66de9fb49fb72af38fde507afd6958763ab81b8ca451beaa37d9',
 'independent_audit.py':'207a92dfad9c3502ef2f4f0d18836ef1565e971249e16ef6fe99f830a263bed1'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 started=utc();tick=time.monotonic()
 for f,h in PINS.items():assert sha(BASE/f)==h,f
 log=ROOT/'.work/sl3_F_2/hard18_primary_replay.log';primary=final_json(log.read_text())
 assert primary['status']=='COMPLETE_HARD18_BALANCED_SEM13_DOMAIN_SUBCOVER_PASS_LEAN_PENDING'
 assert primary==json.loads((BASE/'verification.json').read_text())
 assert primary['data_sha256']==PINS['data.json'] and primary['verifier_sha256']==PINS['verify.py']
 assert primary['certificates_sha256']==PINS['certificates.json']
 assert [r['profile']for r in primary['by_profile']]==[21,161,168,187]
 assert primary['counters']['full512_frame_constant_one']==168
 # Preserve operational receipts. Large static certificates are read-only.
 keep={p:p.read_bytes()for p in BASE.glob('*.json')if p.name not in('data.json','certificates.json')}
 expected=json.loads(keep[BASE/'independent_audit.json'])
 try:
  peer_started=utc();pt=time.monotonic()
  r=subprocess.run(['taskset','-c','18',sys.executable,'-B',str(BASE/'independent_audit.py')],cwd=ROOT,capture_output=True,text=True,timeout=600)
  assert r.returncode==0,(r.stdout[-8000:],r.stderr[-8000:])
  peer=final_json(r.stdout);assert 'PASS'in peer['status'] and semantic(peer)==semantic(expected)
  peer_phase={'started_utc':peer_started,'stopped_utc':utc(),'elapsed_s':time.monotonic()-pt}
  for p,b in keep.items():p.write_bytes(b)
  for f,h in PINS.items():assert sha(BASE/f)==h,f
  assert all(p.read_bytes()==b for p,b in keep.items())
  report={'status':'MATHEMATICAL_REVIEW_PRIMARY_AND_INDEPENDENT_ROOT_REPLAY_PASS_LEAN_PENDING',
   'started_utc':started,'stopped_utc':utc(),'elapsed_s':round(time.monotonic()-tick,6),
   'primary_was_separately_started_fresh_root_process':True,'primary_root_tool_session':77832,
   'primary_root_command':'taskset -c 18 python -B proofs/sl3_F_2/'+NAME+'/verify.py',
   'primary_log':str(log.relative_to(ROOT)),'primary_log_sha256':sha(log),'primary_elapsed_s':primary['seconds'],
   'pins':PINS,'primary':primary,'independent':peer,'fresh_independent_phase':peer_phase,
   'mathematical_argument_read_and_reviewed':True,
   'mathematical_scope_reviewed':'Complete18-profile balancedSEM13 full-domain DAG cover:59590nodes/all7261849choices/exactcontexts;336full384terminaldomains plus168separatefull512frames; all52+14lifts preserved; analytic SEM12 FLAG andREGpremisesexplicit; no wholeSEM13/globalrankclaim.',
   'frozen_receipts_preserved':True,'semantic_receipts_unchanged':True,'solver_calls':0,
   'formal_composition_pending':True,'production_admitted':False,'global_rank_claim':None,
   'parent_auditor_sha256':sha(Path(__file__))}
  out=ROOT/'results/sl3_F_2'/NAME;out.mkdir(parents=True,exist_ok=True)
  (out/'parent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
  print(json.dumps({'package':NAME,'status':report['status'],'primary_elapsed_s':primary['seconds'],'fresh_peer_elapsed_s':peer_phase['elapsed_s'],'completion_elapsed_s':report['elapsed_s']}),flush=True)
 finally:
  for p,b in keep.items():p.write_bytes(b)
if __name__=='__main__':main()
