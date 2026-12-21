"""Compose the exact336-to-two witnesses with the retained finite classification leaves."""
import argparse,hashlib,json,os,re,subprocess,time
from pathlib import Path
from verify_rank18_lean_ram import ROOT,DEFAULT_LEAN,DEFAULT_MATHLIB
from ram_cdcl import utc

def main():
 p=argparse.ArgumentParser();p.add_argument('--ram',type=Path,required=True);p.add_argument('--cpu',type=int,default=15);a=p.parse_args()
 out=ROOT/'lean/sl3_F_2/triangle_free_min6_equivalence18/verification.json'
 report=dict(status='RUNNING',started_utc=utc(),actual_rank4_low_direction_complete=False,production_admitted=False);out.write_text(json.dumps(report,indent=2)+'\n');began=time.monotonic()
 try:
  leaf=json.loads((ROOT/'lean/sl3_F_2/triangle_free_min6_blocked_lifts18/verification.json').read_text());assert leaf['normalized_336_lift_cover_complete']
  checks=json.loads((ROOT/'.work/agent3/lift_equiv_checks.json').read_text());assert len(checks)==17 and all(r['clean'] for r in checks)
  paths=[a.ram,ROOT/'lean/.lake/build/lib/lean',DEFAULT_MATHLIB/'.lake/build/lib/lean']+sorted((DEFAULT_MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
  env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
  source='''import BlockedLiftsFinal
import sl3_F_2.triangle_free_min6_equivalence18.Main
namespace Sl3Rank.RamTriangleFreeEquivalence18
open Matrix LowWeightDirections TriangleFreeResidual TriangleFreeEquivalence
set_option pp.fullNames true
theorem normalize (f : Fin 18 → Fin 8 → F2) (hnz : ∀ t,f t≠0)
    (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x) (hno : NoSixTriple f) :
    ∃ (k : Fin 2) (P Q : Matrix (Fin 8) (Fin 8) F2) (e : Equiv.Perm (Fin 18)),
      P*Q=1 ∧ Q*P=1 ∧ ∀ t,P*ᵥf (e t)=canonicalColumns k t :=
  normalize_of_unsat RamAffineCap12.unsat RamBlockedLifts18.unsat f hnz hmin hno

theorem impossible {τ : Tensor3 (Fin 8) (Fin 8) (Fin 8)} (hS : τ.IsSymm)
    (hAlt : ∀ x z,τ.form x x z=0) (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=τ)
    (hFloor : ∀ x : Fin 8 → F2,x≠0 → 4≤(τ.contract1 x).rank)
    (hLow : ∀ x,D.wt1 x=6 → 6≤(τ.contract1 x).rank) (hnz : ∀ t,D.a t≠0)
    (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight D.a x) (hno : NoSixTriple D.a) : False :=
  impossible_of_unsat RamAffineCap12.unsat RamBlockedLifts18.unsat hS hAlt D hD hFloor hLow hnz hmin hno
#print axioms normalize
#print axioms impossible
end Sl3Rank.RamTriangleFreeEquivalence18
'''
  src=a.ram/'TriangleFreeEquivalenceFinal.lean';src.write_text(source)
  r=subprocess.run(['taskset','-c',str(a.cpu),str(DEFAULT_LEAN/'lean'),'-j','1','-R',str(a.ram),'-o',str(src.with_suffix('.olean')),str(src)],cwd=ROOT,env=env,capture_output=True,text=True);report.update(exit_code=r.returncode,lean_output=r.stdout+r.stderr,ram_source_sha256=hashlib.sha256(source.encode()).hexdigest(),ram_artifact=str(src.with_suffix('.olean')));assert r.returncode==0 and 'sorryAx' not in report['lean_output'],report['lean_output']
  lists=re.findall(r'depends on axioms: \[([^]]+)\]',report['lean_output']);assert len(lists)==2
  axioms=[[v.strip() for v in row.split(',')] for row in lists];assert all(set(row)==set(leaf['axioms']) for row in axioms),axioms
  report.update(qualified_axioms=axioms[0],classification_complete=True,normalized_336_lift_cover_complete=True,coordinate_equivalence_classes=2,additional_native_premises=0,total_classification_native_premises=leaf['total_classification_native_premises'],
    chunk_verification=checks,analytic_source_sha256=hashlib.sha256((ROOT/'proofs/sl3_F_2/triangle_free_min6_equivalence18/data.json').read_bytes()).hexdigest(),formal_source_hashes={str(f.relative_to(ROOT)):hashlib.sha256(f.read_bytes()).hexdigest() for f in sorted((ROOT/'lean/sl3_F_2/triangle_free_min6_equivalence18').glob('*.lean'))},status='COMPLETE_TRIANGLE_FREE_MIN6_TWO_CODE_CLASSIFICATION_AND_INTRINSIC_EXCLUSION_LEAN_VERIFIED_ACTUAL_PREMISES_PENDING')
 except BaseException as ex:report.update(status='FAILED',error=str(ex));raise
 finally:
  report.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-began,3));out.write_text(json.dumps(report,indent=2)+'\n')
 print(report['status'],report['elapsed_s'],flush=True)
if __name__=='__main__':main()
