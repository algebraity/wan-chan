"""Check live point-count LRAT streams through Lean, retaining audits only."""
import argparse,json,os,subprocess,tempfile,time
from pathlib import Path
from verify_subspace3_lean_ram import ROOT,utc,sha_stream

def main():
 p=argparse.ArgumentParser();p.add_argument('metadata');p.add_argument('--cpu',type=int,default=15);p.add_argument('--out');a=p.parse_args()
 m=json.loads(Path(a.metadata).read_text());step=m['step'];count=m['count'];assert m['status']=='UNSAT_VERIFIED'
 matched=next(r for r in json.loads((ROOT/'lean/sl3_F_2/multiset_floor_chain/point_cnf_comparison.json').read_text())['instances'] if r['step']==step)
 assert m['cover_masks']==matched['constraints'] and count==matched['count']
 assert all(m[k]==matched[k] for k in ('variables','clauses','cnf_sha256'))
 assert sha_stream(m['proof_path'])==(m['proof_bytes'],m['proof_sha256'])
 cs='['+','.join(f'({c["mask"]},{c["floor"]})' for c in m['cover_masks'])+']'
 report={'step':step,'started_utc':utc(),'cnf_sha256':m['cnf_sha256'],'proof_sha256':m['proof_sha256'],'proof_bytes':m['proof_bytes'],'proof_storage':'live anonymous memfd; transient Lean elaboration in tmpfs only'}
 source=f'''import sl3_F_2.multiset_floor_chain.PointCNF
import Sl3Rank.Sat.CentralizerCert
import Std.Tactic.BVDecide

namespace Sl3Rank.Sat.RamPoint_{step}
open Std.Tactic.BVDecide Sl3Rank.Bits

def constraints : List (ℕ × ℕ) := {cs}
def cnf := toCNF (Point.encode 6 {count} constraints)
def certificate : String := include_str "{m['proof_path']}"
#eval show IO Unit from do
  unless certificate.utf8ByteSize == {m['proof_bytes']} do
    throw <| IO.userError "Captured proof size changed"

theorem checked_masks : constraints.all (fun c => decide (0 < c.1 ∧ c.1 < 2 ^ 6)) = true := by
  decide +kernel

theorem verified : Reflect.verifyCert cnf certificate = true := by native_decide
theorem unsat : cnf.Unsat := Reflect.verifyCert_correct _ _ verified

theorem no_family (D : Decomp (Fin 6) (Fin 0) (Fin 0) {count})
    (hnz : ∀ t, D.a t ≠ 0)
    (hfloors : ∀ c ∈ constraints, c.2 ≤ D.wt1 (vec 6 c.1)) : False := by
  obtain ⟨σ, hσ⟩ := Point.encode_sat D hnz constraints (by
    intro c hc
    exact of_decide_eq_true (List.all_eq_true.1 checked_masks c hc)) hfloors
  have h := unsat σ
  change Std.Sat.CNF.eval σ (toCNF (Point.encode 6 {count} constraints)) = false at h
  rw [hσ] at h
  exact Bool.noConfusion h
#print axioms no_family
end Sl3Rank.Sat.RamPoint_{step}
'''
 start=time.monotonic()
 with tempfile.TemporaryDirectory(prefix=f'sl3-point-ram-{step}-',dir='/dev/shm') as ram:
  path=Path(ram)/f'RamPoint_{step}.lean';path.write_text(source)
  env=dict(os.environ,TMPDIR=ram)
  run=subprocess.run(['taskset','-c',str(a.cpu),'python',str(ROOT/'.work/agent3/run_lean.py'),'-R',ram,str(path)],cwd=ROOT,env=env,capture_output=True,text=True)
  report.update(exit_code=run.returncode,lean_output=run.stdout+run.stderr)
 assert sha_stream(m['proof_path'])==(m['proof_bytes'],m['proof_sha256'])
 report.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-start,3),status='LEAN_NATIVE_LRAT_AND_MULTISET_SEMANTICS_VERIFIED' if run.returncode==0 and 'sorryAx' not in report['lean_output'] else 'LEAN_VERIFICATION_FAILED')
 out=Path(a.out) if a.out else ROOT/'lean/sl3_F_2/multiset_floor_chain'/f'point{step:03}_verification.json'
 out.write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report),flush=True)
 if report['status']!='LEAN_NATIVE_LRAT_AND_MULTISET_SEMANTICS_VERIFIED':raise SystemExit(1)
if __name__=='__main__':main()
