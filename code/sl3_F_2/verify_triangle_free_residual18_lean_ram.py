"""Compose the complete generic two-residual-type reduction from the retained cap leaf."""
import argparse,hashlib,json,os,re,subprocess,time
from pathlib import Path
from verify_rank18_lean_ram import ROOT,DEFAULT_LEAN,DEFAULT_MATHLIB
from ram_cdcl import utc


def main():
    p=argparse.ArgumentParser()
    p.add_argument('--ram',type=Path,required=True)
    p.add_argument('--cpu',type=int,default=15)
    a=p.parse_args()
    out=ROOT/'lean/sl3_F_2/triangle_free_min6_residual18/verification.json'
    report=dict(status='RUNNING',started_utc=utc(),classification_complete=False,actual_rank4_low_direction_complete=False)
    out.write_text(json.dumps(report,indent=2)+'\n')
    began=time.monotonic()
    try:
        leaf=json.loads((ROOT/'lean/sl3_F_2/affine_cap12_query/verification.json').read_text())
        assert leaf['status']=='AFFINE_CAP12_CLASSIFICATION_LEAF_AND_EXACT_CNF_LEAN_VERIFIED'
        assert leaf['replay_mode']=='native' and leaf['new_native_premises']==1
        paths=[a.ram,ROOT/'lean/.lake/build/lib/lean',DEFAULT_MATHLIB/'.lake/build/lib/lean']+sorted((DEFAULT_MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
        env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
        source='''import AffineCap12Native
import sl3_F_2.triangle_free_min6_residual18.Main
namespace Sl3Rank.RamTriangleFreeResidual18
open Matrix LowWeightDirections TriangleFreeResidual
set_option pp.fullNames true
theorem residual_two_types (f : Fin 18 → Fin 8 → F2) (hnz : ∀ t,f t≠0)
    (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x) (hno : NoSixTriple f) :
    ∃ (c : Fin 8 → F2) (e : Fin 12 ≃ {t : Fin 18 // f t ⬝ᵥ c=0})
      (k : Fin 2) (p : Equiv.Perm (Fin 12)),weight f c=6 ∧
      LinearMap.range ((coordinateEquiv p).toLinearMap.comp (canonicalResidual f c e))=
        LinearMap.range (Canonical.generatorMap k) :=
  residual_two_types_of_cap_unsat RamAffineCap12.unsat f hnz hmin hno
#print axioms residual_two_types
end Sl3Rank.RamTriangleFreeResidual18
'''
        src=a.ram/'TriangleFreeResidualFinal.lean'
        src.write_text(source)
        r=subprocess.run(['taskset','-c',str(a.cpu),str(DEFAULT_LEAN/'lean'),'-j','1','-R',str(a.ram),'-o',str(src.with_suffix('.olean')),str(src)],cwd=ROOT,env=env,capture_output=True,text=True)
        report.update(exit_code=r.returncode,lean_output=r.stdout+r.stderr,ram_source_sha256=hashlib.sha256(source.encode()).hexdigest(),ram_artifact=str(src.with_suffix('.olean')))
        assert r.returncode==0 and 'sorryAx' not in report['lean_output'],report['lean_output']
        match=re.search(r'depends on axioms: \[([^]]+)\]',report['lean_output']);assert match
        axioms=[v.strip() for v in match.group(1).split(',')]
        assert set(axioms)=={'propext','Classical.choice','Quot.sound','Sl3Rank.RamAffineCap12.verified._native.native_decide.ax_1_1'},axioms
        d=ROOT/'lean/sl3_F_2/triangle_free_min6_residual18'
        report.update(axioms=axioms,new_native_premises=1,residual_type_reduction_complete=True,
          formal_source_hashes={str(f.relative_to(ROOT)):hashlib.sha256(f.read_bytes()).hexdigest() for f in sorted(d.glob('*.lean'))},
          analytic_data_sha256=hashlib.sha256((ROOT/'proofs/sl3_F_2/triangle_free_min6_residual18/data.json').read_bytes()).hexdigest(),
          status='TRIANGLE_FREE_MIN6_TWO_RESIDUAL_TYPES_LEAN_VERIFIED_CLASSIFICATION_PENDING')
    except BaseException as e:
        report.update(status='FAILED',error=str(e));raise
    finally:
        report.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-began,3))
        out.write_text(json.dumps(report,indent=2)+'\n')
    print(report['status'],report['elapsed_s'],flush=True)


if __name__=='__main__':main()
