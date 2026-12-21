"""Check captured generic-TC LRAT certificates in transient RAM-only Lean modules.

Requires a live hold_subspace3_ram.py controller. No proof histories, generated
certificate-bearing source, or certificate-bearing OLeans are persisted.
"""
import argparse,hashlib,json,os,subprocess,tempfile,time
from pathlib import Path
from datetime import datetime,timezone
ROOT=Path(__file__).resolve().parents[2]

def utc():return datetime.now(timezone.utc).isoformat()
def sha_stream(path):
 h=hashlib.sha256();n=0
 with open(path,'rb') as f:
  while b:=f.read(1<<20):h.update(b);n+=len(b)
 return n,h.hexdigest()

def main():
 p=argparse.ArgumentParser();p.add_argument('metadata');p.add_argument('--cpu',type=int,default=12);p.add_argument('--out');a=p.parse_args()
 m=json.loads(Path(a.metadata).read_text());i=m['record'];assert m['status']=='UNSAT_VERIFIED'
 matched=json.loads((ROOT/'lean/sl3_F_2/subspace3_capacity17/cnf_comparison.json').read_text())['records'][i]
 assert all(m[k]==matched[k] for k in ('variables','clauses','cnf_sha256'))
 assert sha_stream(m['proof_path'])==(m['proof_bytes'],m['proof_sha256'])
 report={'record':i,'started_utc':utc(),'cnf_sha256':m['cnf_sha256'],'proof_sha256':m['proof_sha256'],'proof_bytes':m['proof_bytes'],'proof_storage':'live anonymous memfd; transient Lean elaboration in tmpfs only'}
 source=f'''import sl3_F_2.subspace3_capacity17.Main
import Sl3Rank.Sat.CentralizerCert
import Std.Tactic.BVDecide

namespace Sl3Rank.Sl3.RamSub3_{i}
open Sl3Rank.Sat Sl3Rank.Sat.TC Sl3Rank.PC Sl3Rank.Sl3 Std.Tactic.BVDecide

def rec : Sub3Rec := sub3Recs.getD {i} ([], 0, 0, [], [], 0)
theorem mem : rec ∈ sub3Recs := by decide +kernel
def cnf := toCNF (encode ⟨3, rec.2.2.1, rec.2.1 - 1⟩ rec.2.2.2.2.1)
def certificate : String := include_str "{m['proof_path']}"
#eval show IO Unit from do
  unless certificate.utf8ByteSize == {m['proof_bytes']} do
    throw <| IO.userError "Captured proof size changed"

theorem verified : Reflect.verifyCert cnf certificate = true := by native_decide
theorem unsat : cnf.Unsat := Reflect.verifyCert_correct _ _ verified
theorem restriction_bound : rec.2.1 ≤ tau.rrank
    (Submodule.span F2 (Set.range (rowsL 3 rec.1))) ⊤ ⊤ :=
  sub3_bound_of_unsat mem unsat
#print axioms restriction_bound
end Sl3Rank.Sl3.RamSub3_{i}
'''
 start=time.monotonic()
 with tempfile.TemporaryDirectory(prefix=f'sl3-lean-ram-{i}-',dir='/dev/shm') as ram:
  path=Path(ram)/f'RamSub3_{i}.lean';path.write_text(source)
  env=dict(os.environ,TMPDIR=ram)
  cmd=['taskset','-c',str(a.cpu),'python',str(ROOT/'.work/agent3/run_lean.py'),'-R',ram,str(path)]
  run=subprocess.run(cmd,cwd=ROOT,env=env,capture_output=True,text=True)
  report.update(exit_code=run.returncode,lean_output=run.stdout+run.stderr)
 assert sha_stream(m['proof_path'])==(m['proof_bytes'],m['proof_sha256'])
 report.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-start,3),status='LEAN_NATIVE_LRAT_AND_SEMANTICS_VERIFIED' if run.returncode==0 and 'sorryAx' not in report['lean_output'] else 'LEAN_VERIFICATION_FAILED')
 out=Path(a.out) if a.out else ROOT/'lean/sl3_F_2/subspace3_capacity17'/f'record{i:02}_verification.json'
 out.write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report),flush=True)
 if report['status']!='LEAN_NATIVE_LRAT_AND_SEMANTICS_VERIFIED':raise SystemExit(1)
if __name__=='__main__':main()
