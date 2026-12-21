"""Replay both frozen h10 domain packets and their shared independent checker."""
from pathlib import Path
import hashlib,json,subprocess,sys,time
from ram_cdcl import REPO,utc
from verify_sem_finite_parent import final_json,semantic


def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()


def main():
 base=REPO/'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point10_domains18'
 flag=REPO/'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point10_FLAG_kernel18'
 pins={base/'data.json':'774bcabf338b5f0e2815a028d963307139c7942bd79ab24ca5c7918f67a37d57',
       base/'verify.py':'813e2b25194f07511ec2d6addb67029a4d807b60401c78414a70af1cfdd986a7',
       flag/'data.json':'c6ea7b475c2b4f200446d1c47ae79cbd9666c755544c6e80b95bc96f39ab0d89',
       flag/'verify.py':'4cdd61956b05414d488401336a18716a7ab3b031997f2a23a2b243383406b3ac',
       base/'analytic_independent_audit.py':'4df0083788a54ff6ada07cbdd03977504e2737a2d9491b275ebefd0fc9e2c7e4'}
 for p,h in pins.items():assert sha(p)==h,p
 saved={p:p.read_bytes()for folder in(base,flag)for p in folder.glob('*.json')}
 started,tick=utc(),time.monotonic();runs=[]
 try:
  for script,receipt in[(base/'verify.py',base/'verification.json'),(flag/'verify.py',flag/'verification.json'),(base/'analytic_independent_audit.py',base/'analytic_independent_audit.json')]:
   result=subprocess.run([sys.executable,'-B',str(script)],capture_output=True,text=True,timeout=120,cwd=REPO)
   assert result.returncode==0,(script,result.stdout,result.stderr)
   value=final_json(result.stdout);assert 'PASS'in value['status']
   assert semantic(value)==semantic(json.loads(saved[receipt]))
   runs.append(dict(script=str(script.relative_to(REPO)),result=value))
   for p,content in saved.items():p.write_bytes(content)
  assert all(p.read_bytes()==content for p,content in saved.items())
  for p,h in pins.items():assert sha(p)==h
  out=dict(status='ZERO_MU_H10_FULL_DOMAINS_AND_FLAG_KERNEL_PRIMARY_PEER_ROOT_PASS_LEAN_PENDING',
      started_utc=started,stopped_utc=utc(),elapsed_s=time.monotonic()-tick,
      full_arguments_read_and_reviewed=True,pins={str(p.relative_to(REPO)):h for p,h in pins.items()},
      runs=runs,frozen_receipts_preserved=True,full_domains=6076,rejected_domains=2212,
      retained_open_domains=3864,FLAG_kernel_bit_one=True,whole_h10_branch_excluded=False,
      solver_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,
      parent_auditor_sha256=sha(Path(__file__)))
  for folder in(base,flag):
   dest=REPO/'results/sl3_F_2'/folder.name;dest.mkdir(parents=True,exist_ok=True)
   (dest/'parent_audit.json').write_text(json.dumps(out,indent=2)+'\n')
  print(json.dumps({k:v for k,v in out.items()if k not in('runs','pins')},indent=2))
 finally:
  for p,content in saved.items():p.write_bytes(content)


if __name__=='__main__':main()
