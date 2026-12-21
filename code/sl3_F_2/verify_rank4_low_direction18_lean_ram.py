"""Compose the actual ordinary low-direction theorem from retained RAM inputs."""
import argparse,hashlib,json,os,re,subprocess,time
from pathlib import Path
from verify_rank18_lean_ram import ROOT,DEFAULT_LEAN,DEFAULT_MATHLIB
from ram_cdcl import utc

def main():
 p=argparse.ArgumentParser();p.add_argument('--ram',type=Path,required=True);p.add_argument('--cpu',type=int,default=15);a=p.parse_args()
 out=ROOT/'lean/sl3_F_2/rank4_low_direction18/verification.json'
 report=dict(status='RUNNING',started_utc=utc(),production_admitted=False,cnf_model_complete=False);out.write_text(json.dumps(report,indent=2)+'\n');began=time.monotonic()
 try:
  leaf=json.loads((ROOT/'lean/sl3_F_2/triangle_free_min6_equivalence18/verification.json').read_text());assert leaf['classification_complete']
  checks=json.loads((ROOT/'.work/agent3/low_direction_geometry_checks.json').read_text());assert len(checks)==75 and all(r['clean'] for r in checks)
  paths=[a.ram,ROOT/'lean/.lake/build/lib/lean',DEFAULT_MATHLIB/'.lake/build/lib/lean']+sorted((DEFAULT_MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
  env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
  source='''import Final
import BlockedLiftsFinal
import sl3_F_2.rank4_low_direction18.Main
namespace Sl3Rank.Sl3.RamRank4LowDirection18
open Bits Sat.SharedCounters
set_option pp.fullNames true
theorem every_mode_low (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau) (m : Fin 3) :
    ∃ z∈rank4,rawWeight D m z≤6 :=
  Rank4LowDirection.every_mode_low RamAffineCap12.unsat RamBlockedLifts18.unsat RamRank18.rank_tau_ge_18 D hD m

theorem every_mode_low_le18 {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r)
    (hD : D.eval=tau) (m : Fin 3) : ∃ z∈rank4,rawWeight D m z≤6 :=
  Rank4LowDirection.every_mode_low_le18 RamAffineCap12.unsat RamBlockedLifts18.unsat RamRank18.rank_tau_ge_18 hr D hD m
#print axioms every_mode_low
#print axioms every_mode_low_le18
end Sl3Rank.Sl3.RamRank4LowDirection18
'''
  src=a.ram/'Rank4LowDirectionFinal.lean';src.write_text(source)
  r=subprocess.run(['taskset','-c',str(a.cpu),str(DEFAULT_LEAN/'lean'),'-j','1','-R',str(a.ram),'-o',str(src.with_suffix('.olean')),str(src)],cwd=ROOT,env=env,capture_output=True,text=True);report.update(exit_code=r.returncode,lean_output=r.stdout+r.stderr,ram_source_sha256=hashlib.sha256(source.encode()).hexdigest(),ram_artifact=str(src.with_suffix('.olean')));assert r.returncode==0 and 'sorryAx' not in report['lean_output'],report['lean_output']
  lists=re.findall(r'depends on axioms: \[([^]]+)\]',report['lean_output']);assert len(lists)==2
  axioms=[[v.strip() for v in row.split(',')] for row in lists]
  prior=json.loads((ROOT/'results/sl3_F_2/radical_live_pairs_capacity18/parent_admission.json').read_text())
  additions=set(leaf['qualified_axioms'])-{'propext','Classical.choice','Quot.sound'}
  expected=set(prior['fully_qualified_axioms'])|additions;assert len(expected)==127
  assert all(set(row)==expected for row in axioms),axioms
  report.update(qualified_axioms=axioms[0],axiom_count=127,lower18_baseline_axioms=124,new_classification_native_premises=sorted(additions),new_native_premises_in_actual_bridge=0,
    actual_rank4_low_direction_complete=True,at_most18_all_modes_complete=True,geometry_kernel_chunks=checks,
    formal_source_hashes={str(f.relative_to(ROOT)):hashlib.sha256(f.read_bytes()).hexdigest() for f in sorted((ROOT/'lean/sl3_F_2/rank4_low_direction18').glob('*.lean'))},
    analytic_data_sha256=hashlib.sha256((ROOT/'proofs/sl3_F_2/rank4_low_direction18/data.json').read_bytes()).hexdigest(),
    status='UNCONDITIONAL_ACTUAL_RANK4_LOW_DIRECTION_EVERY_MODE_LEAN_VERIFIED_CNF_PENDING')
 except BaseException as ex:report.update(status='FAILED',error=str(ex));raise
 finally:
  report.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-began,3));out.write_text(json.dumps(report,indent=2)+'\n')
 print(report['status'],report['elapsed_s'],flush=True)
if __name__=='__main__':main()
