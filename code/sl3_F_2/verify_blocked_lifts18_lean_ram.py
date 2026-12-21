"""Replay the two retained normalized-lift completeness histories in RAM."""
import argparse,hashlib,json,os,resource,subprocess,time,re
from pathlib import Path
from verify_rank18_lean_ram import ROOT,DEFAULT_LEAN,DEFAULT_MATHLIB
from ram_cdcl import utc
import triangle_free_min6_blocked_lifts18 as query


def main():
 p=argparse.ArgumentParser();p.add_argument('--ram',type=Path,required=True);p.add_argument('--cpu',type=int,default=15);p.add_argument('--kernel-timeout',type=int,default=30);a=p.parse_args()
 out=ROOT/'lean/sl3_F_2/triangle_free_min6_blocked_lifts18/verification.json'
 report=dict(status='RUNNING',started_utc=utc(),queries=[],classification_complete=False,actual_rank4_low_direction_complete=False,production_admitted=False)
 out.write_text(json.dumps(report,indent=2)+'\n');began=time.monotonic()
 try:
  paths=[a.ram,ROOT/'lean/.lake/build/lib/lean',DEFAULT_MATHLIB/'.lake/build/lib/lean']+sorted((DEFAULT_MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
  env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)),TMPDIR=str(a.ram))
  def limits():resource.setrlimit(resource.RLIMIT_AS,(12*1024**3,12*1024**3))
  modules=[]
  for k in range(2):
   m=json.loads((ROOT/f'results/sl3_F_2/triangle_free_min6_blocked_lifts18/run1/query{k}.json').read_text());assert m['status']=='UNSAT_VERIFIED'
   proof=Path(m['proof_path']);data=proof.read_bytes();assert len(data)==m['proof_bytes'] and hashlib.sha256(data).hexdigest()==m['proof_sha256']
   e,_,meta=query.build(k);expected=(f'p cnf {e.n} {len(e.clauses)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in e.clauses)).encode();assert hashlib.sha256(expected).hexdigest()==m['cnf_sha256']
   qr=dict(kind=k,certificate={v:m[v] for v in ('proof_path','proof_bytes','proof_sha256','cnf_sha256')},attempts=[]);report['queries'].append(qr)
   dump=a.ram/f'lifts-query{k}.cnf'
   for mode in ('kernel','native'):
    mod=f'BlockedLifts{mode.title()}{k}';src=a.ram/f'{mod}.lean';tactic='decide +kernel' if mode=='kernel' else 'native_decide'
    source=f'''import sl3_F_2.triangle_free_min6_blocked_lifts18.Main
import Sl3Rank.Sat.CentralizerCert
namespace Sl3Rank.RamBlockedLifts{k}
open Sl3Rank.Sat Std.Tactic.BVDecide
set_option maxRecDepth 1000000
set_option maxHeartbeats 1000000000
set_option pp.fullNames true
def cnf := toCNF (TriangleFreeLifts.encode (⟨{k},by decide⟩ : Fin 2))
def certificate : String := include_str "{proof}"
#eval show IO Unit from do
  let s := TriangleFreeLifts.encode (⟨{k},by decide⟩ : Fin 2)
  let header := "p cnf " ++ toString s.defs.size ++ " " ++ toString s.clauses.size ++ "\\n"
  let lines := s.clauses.toList.map fun (c : List ℤ) => String.intercalate " " (c.map toString) ++ " 0\\n"
  IO.FS.writeFile "{dump}" (header ++ String.join lines)
theorem verified : Reflect.verifyCert cnf certificate = true := by {tactic}
theorem unsat : cnf.Unsat := Reflect.verifyCert_correct _ _ verified
#print axioms unsat
end Sl3Rank.RamBlockedLifts{k}
'''
    src.write_text(source);t0=time.monotonic()
    try:
     r=subprocess.run(['taskset','-c',str(a.cpu),str(DEFAULT_LEAN/'lean'),'-j','1','-R',str(a.ram),'-o',str(src.with_suffix('.olean')),str(src)],cwd=ROOT,env=env,capture_output=True,text=True,timeout=a.kernel_timeout if mode=='kernel' else 180,preexec_fn=limits)
     att=dict(mode=mode,elapsed_s=round(time.monotonic()-t0,3),exit_code=r.returncode,lean_output=r.stdout+r.stderr,source_sha256=hashlib.sha256(source.encode()).hexdigest())
    except subprocess.TimeoutExpired as ex:att=dict(mode=mode,elapsed_s=round(time.monotonic()-t0,3),status='TIMEOUT',lean_output=(ex.stdout or b'').decode()+(ex.stderr or b'').decode())
    qr['attempts'].append(att);out.write_text(json.dumps(report,indent=2)+'\n')
    if att.get('exit_code')==0 and 'sorryAx' not in att['lean_output']:
     qr.update(replay_mode=mode,module=mod,ram_artifact=str(src.with_suffix('.olean')),lean_output=att['lean_output'],new_native_premises=int(mode=='native'));modules.append(mod);break
   else:raise RuntimeError(f'Both Lean replay attempts failed for kind{k}')
   assert dump.read_bytes()==expected and proof.read_bytes()==data
   qr.update(variables=e.n,clauses=len(e.clauses),lean_python_byte_identical=True)
  source='\n'.join('import '+s for s in modules)+'''\nimport AffineCap12Native
namespace Sl3Rank.RamBlockedLifts18
open Sl3Rank.Sat Sl3Rank.TriangleFreeLifts Matrix LowWeightDirections TriangleFreeResidual
set_option pp.fullNames true
theorem unsat : ∀ k : Fin 2,(toCNF (Sat.TriangleFreeLifts.encode k)).Unsat := by
  intro k
  fin_cases k
  · exact RamBlockedLifts0.unsat
  · exact RamBlockedLifts1.unsat
theorem listed (k : Fin 2) (q : Fin 5 → Fin 7 → F2) (hq : Valid k q) :
    ∃ r∈Sat.TriangleFreeLifts.listed k,q=Sat.TriangleFreeLifts.listedForms r :=
  Sat.TriangleFreeLifts.listed_of_unsat unsat k q hq

theorem normalized_lifts (f : Fin 18 → Fin 8 → F2) (hnz : ∀ t,f t≠0)
    (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x) (hno : NoSixTriple f) :
    ∃ F : Frame f,∃ p : Equiv.Perm (Fin 5),∃ r∈Sat.TriangleFreeLifts.listed F.kind,
      F.forms ∘ p=Sat.TriangleFreeLifts.listedForms r := by
  obtain ⟨F,p,hp⟩ := valid_parameters_exist_of_cap_unsat RamAffineCap12.unsat f hnz hmin hno
  obtain ⟨r,hr,he⟩ := listed F.kind (F.forms ∘ p) hp
  exact ⟨F,p,r,hr,he⟩
#print axioms normalized_lifts
end Sl3Rank.RamBlockedLifts18
'''
  src=a.ram/'BlockedLiftsFinal.lean';src.write_text(source)
  r=subprocess.run(['taskset','-c',str(a.cpu),str(DEFAULT_LEAN/'lean'),'-j','1','-R',str(a.ram),'-o',str(src.with_suffix('.olean')),str(src)],cwd=ROOT,env=env,capture_output=True,text=True);report.update(final_exit=r.returncode,final_output=r.stdout+r.stderr,ram_final_source_sha256=hashlib.sha256(source.encode()).hexdigest(),ram_final_artifact=str(src.with_suffix('.olean')))
  assert r.returncode==0 and 'sorryAx' not in report['final_output'],report['final_output']
  ax=re.search(r'depends on axioms: \[([^]]+)\]',report['final_output']);assert ax
  axioms=[v.strip() for v in ax.group(1).split(',')];expected={'propext','Classical.choice','Quot.sound','Sl3Rank.RamAffineCap12.verified._native.native_decide.ax_1_1'}
  for k,qr in enumerate(report['queries']):
   if qr['replay_mode']=='native':expected.add(f'Sl3Rank.RamBlockedLifts{k}.verified._native.native_decide.ax_1_1')
  assert set(axioms)==expected,axioms
  report.update(axioms=axioms,new_native_premises=sum(q['new_native_premises'] for q in report['queries']),total_classification_native_premises=len(axioms)-3,normalized_336_lift_cover_complete=True,
    status='NORMALIZED_336_LIFT_COVER_AND_EXACT_BLOCKED_CNFS_LEAN_VERIFIED_EQUIVALENCE_PENDING',
    formal_source_hashes={str(f.relative_to(ROOT)):hashlib.sha256(f.read_bytes()).hexdigest() for d in ('triangle_free_min6_blocked_lifts18','triangle_free_min6_lifts18') for f in sorted((ROOT/'lean/sl3_F_2'/d).glob('*.lean'))})
 except BaseException as ex:report.update(status='FAILED',error=str(ex));raise
 finally:
  report.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-began,3));out.write_text(json.dumps(report,indent=2)+'\n')
 print(report['status'],report['elapsed_s'],flush=True)


if __name__=='__main__':main()
