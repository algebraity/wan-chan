"""Replay all finite rank18 inputs and compose the unconditional theorem in tmpfs.

A live C3 holder and point holder are required. Certificate-bearing source,
OLeans, native compiler files, and imported proof strings exist only in RAM.
The persistent output is a verification report with source/proof hashes and
Lean's final axiom audit. No certificate history is written to disk.
"""
import argparse,concurrent.futures,hashlib,json,os,subprocess,tempfile,time
from pathlib import Path
from verify_subspace3_lean_ram import ROOT,utc,sha_stream
DEFAULT_LEAN=Path('/hdd/math/wan-chan-ranks/.work/agent3/lean-4.34.1-linux/bin')
DEFAULT_MATHLIB=Path('/tmp/sl3rank-mathlib-4.34.1')

def source_c3(i,m):
 return f'''import sl3_F_2.subspace3_capacity17.Main
import Sl3Rank.Sat.CentralizerCert
import Std.Tactic.BVDecide
namespace Sl3Rank.Sl3.RamRank18.C3_{i}
open Sl3Rank.Sat Sl3Rank.Sat.TC Sl3Rank.PC Std.Tactic.BVDecide
set_option maxRecDepth 100000
set_option maxHeartbeats 20000000
def rec : Sub3Rec := sub3Recs.getD {i} ([],0,0,[],[],0)
theorem mem : rec ∈ sub3Recs := by decide +kernel
def cnf := toCNF (encode ⟨3,rec.2.2.1,rec.2.1-1⟩ rec.2.2.2.2.1)
def certificate : String := include_str "{m['proof_path']}"
#eval show IO Unit from do
  unless certificate.utf8ByteSize == {m['proof_bytes']} do
    throw <| IO.userError "Captured proof size changed"
theorem verified : Reflect.verifyCert cnf certificate = true := by native_decide
theorem unsat : cnf.Unsat := Reflect.verifyCert_correct _ _ verified
theorem restriction_bound : rec.2.1 ≤ tau.rrank
    (Submodule.span F2 (Set.range (rowsL 3 rec.1))) ⊤ ⊤ := sub3_bound_of_unsat mem unsat
#print axioms restriction_bound
end Sl3Rank.Sl3.RamRank18.C3_{i}
'''

def source_point(i,m):
 return f'''import sl3_F_2.multiset_floor_chain.PointData
import Sl3Rank.Sat.CentralizerCert
import Std.Tactic.BVDecide
namespace Sl3Rank.Sl3.RamRank18.Point_{i}
open Sl3Rank.Sat Std.Tactic.BVDecide
set_option maxRecDepth 100000
set_option maxHeartbeats 20000000
def p := chainPointProjections.getD {i} ⟨0,0,0,0,[],[],[]⟩
def cnf := toCNF (Point.encode 6 p.slots p.constraints)
def certificate : String := include_str "{m['proof_path']}"
#eval show IO Unit from do
  unless certificate.utf8ByteSize == {m['proof_bytes']} do
    throw <| IO.userError "Captured proof size changed"
theorem verified : Reflect.verifyCert cnf certificate = true := by native_decide
theorem unsat : cnf.Unsat := Reflect.verifyCert_correct _ _ verified
#print axioms unsat
end Sl3Rank.Sl3.RamRank18.Point_{i}
'''

def source_final(records):
 s='import sl3_F_2.multiset_floor_chain.Main\n'
 for kind,i,_ in records:s+=f'import Sl3RankTransient.{kind}{i:02}\n'
 s+='''
namespace Sl3Rank.Sl3.RamRank18
set_option maxHeartbeats 20000000
set_option maxRecDepth 100000
theorem c3_bounds : C3Bounds := by
  intro i hi
  fin_cases i
'''
 for i in range(23):s+=('  · simp at hi\n' if i==13 else f'  · exact C3_{i}.restriction_bound\n')
 s+='''theorem point_unsats : ChainPointUnsats := by
  intro i
  fin_cases i
'''
 for i in range(26):s+=f'  · exact Point_{i}.unsat\n'
 s+='''
/-- Unconditional ordinary tensor-rank lower bound for the actual bracket. -/
theorem rank_T_ge_18 : 18 ≤ T.rank := rank_T_ge_18_of_inputs c3_bounds point_unsats
theorem rank_tau_ge_18 : 18 ≤ tau.rank := rank_tau_ge_18_of_inputs c3_bounds point_unsats
theorem bilinRank_ge_18 : 18 ≤ bilinRank bracket := bilinRank_ge_18_of_inputs c3_bounds point_unsats
theorem bracket_rank_mem : 18 ≤ bilinRank bracket ∧ bilinRank bracket ≤ 19 :=
  ⟨bilinRank_ge_18,bilinRank_le_19⟩
#check rank_T_ge_18
#check rank_tau_ge_18
#check bilinRank_ge_18
#print axioms rank_T_ge_18
#print axioms bilinRank_ge_18
#print axioms bracket_rank_mem
end Sl3Rank.Sl3.RamRank18
'''
 return s

def main():
 p=argparse.ArgumentParser();p.add_argument('--cpus',default='12,13,14,15');p.add_argument('--lean-bin',type=Path,default=DEFAULT_LEAN);p.add_argument('--mathlib',type=Path,default=DEFAULT_MATHLIB);p.add_argument('--wait-for-ready',type=Path);p.add_argument('--out',type=Path,default=ROOT/'lean/sl3_F_2/multiset_floor_chain/unconditional_verification.json');a=p.parse_args();cpus=list(map(int,a.cpus.split(',')))
 records=[]
 c3match=json.loads((ROOT/'lean/sl3_F_2/subspace3_capacity17/cnf_comparison.json').read_text())['records']
 pmatch=json.loads((ROOT/'lean/sl3_F_2/multiset_floor_chain/point_cnf_comparison.json').read_text())['instances']
 for i in range(23):
  if i==13:continue
  m=json.loads((ROOT/f'.work/sl3_F_2/subspace3_ram/record{i:02}.json').read_text());match=c3match[i]
  assert m['record']==i and m['status']=='UNSAT_VERIFIED'
  assert all(m[k]==match[k] for k in ('variables','clauses','cnf_sha256'))
  records.append(('C3',i,m))
 for i in range(26):
  m=json.loads((ROOT/f'.work/sl3_F_2/points_ram/record{i:02}.json').read_text());match=next(x for x in pmatch if x['step']==m['step'])
  assert m['record']==i and m['status']=='UNSAT_VERIFIED'
  assert all(m[k]==match[k] for k in ('variables','clauses','cnf_sha256')) and m['cover_masks']==match['constraints'] and m['count']==match['count']
  records.append(('Point',i,m))
 report={'started_utc':utc(),'status':'RUNNING','proof_storage':'live anonymous memfds and transient tmpfs source/OLeans/native compiler files only','instances':[]}
 a.out.write_text(json.dumps(report,indent=2)+'\n')
 start=time.monotonic()
 with tempfile.TemporaryDirectory(prefix='sl3rank18-unconditional-',dir='/dev/shm') as ramstr:
  ram=Path(ramstr);moddir=ram/'Sl3RankTransient';moddir.mkdir()
  paths=[ram,ROOT/'lean/.lake/build/lib/lean',a.mathlib/'.lake/build/lib/lean']+sorted((a.mathlib/'.lake/packages').glob('*/.lake/build/lib/lean'))
  env=dict(os.environ,PATH=str(a.lean_bin)+':'+os.environ['PATH'],LEAN_PATH=':'.join(map(str,paths)),TMPDIR=ramstr)
  def run_record(item):
   kind,i,m=item;t0=time.monotonic();assert sha_stream(m['proof_path'])==(m['proof_bytes'],m['proof_sha256'])
   source=source_c3(i,m) if kind=='C3' else source_point(i,m)
   f=moddir/f'{kind}{i:02}.lean';f.write_text(source)
   run=subprocess.run(['taskset','-c',str(cpus[(i+(0 if kind=='C3' else 23))%len(cpus)]),str(a.lean_bin/'lean'),'-R',ramstr,'-o',str(f.with_suffix('.olean')),str(f)],cwd=ROOT,env=env,capture_output=True,text=True)
   assert sha_stream(m['proof_path'])==(m['proof_bytes'],m['proof_sha256'])
   audit={'kind':kind,'record':i,'step':m.get('step'),'proof_bytes':m['proof_bytes'],'proof_sha256':m['proof_sha256'],'cnf_sha256':m['cnf_sha256'],'source_sha256':hashlib.sha256(source.encode()).hexdigest(),'elapsed_s':round(time.monotonic()-t0,3),'exit_code':run.returncode,'lean_output':run.stdout+run.stderr}
   assert run.returncode==0 and 'sorryAx' not in audit['lean_output'],audit
   print('RAM_INPUT_VERIFIED',kind,i,audit['elapsed_s'],flush=True)
   return audit
  try:
   with concurrent.futures.ThreadPoolExecutor(len(cpus)) as pool:
    for audit in pool.map(run_record,records):
     report['instances'].append(audit);a.out.write_text(json.dumps(report,indent=2)+'\n')
   if a.wait_for_ready:
    print('ALL48_RAM_INPUTS_COMPILED; waiting for semantic composition ready marker',flush=True)
    while not a.wait_for_ready.exists():time.sleep(1)
   s=source_final(records);f=ram/'Final.lean';f.write_text(s)
   run=subprocess.run(['taskset','-c',str(cpus[0]),str(a.lean_bin/'lean'),'-R',ramstr,str(f)],cwd=ROOT,env=env,capture_output=True,text=True)
   report.update(final_exit_code=run.returncode,final_lean_output=run.stdout+run.stderr,final_source_sha256=hashlib.sha256(s.encode()).hexdigest())
   assert run.returncode==0 and 'sorryAx' not in report['final_lean_output'],report['final_lean_output']
   for _,_,m in records:assert sha_stream(m['proof_path'])==(m['proof_bytes'],m['proof_sha256'])
   report['formal_source_hashes']={str(f.relative_to(ROOT)):hashlib.sha256(f.read_bytes()).hexdigest() for f in sorted((ROOT/'lean/sl3_F_2/multiset_floor_chain').glob('*.lean'))}
   report['status']='UNCONDITIONAL_ORDINARY_BRACKET_RANK_GE_18_LEAN_VERIFIED'
  except BaseException as e:
   report.update(status='FAILED',error=str(e));raise
  finally:
   report.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-start,3));a.out.write_text(json.dumps(report,indent=2)+'\n')
 print('UNCONDITIONAL_ORDINARY_BRACKET_RANK_GE_18_LEAN_VERIFIED',report['elapsed_s'],flush=True)
 print(report['final_lean_output'],flush=True)
if __name__=='__main__':main()
