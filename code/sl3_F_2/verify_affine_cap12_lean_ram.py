"""Replay the retained affine-cap classification leaf; proof-bearing files stay in RAM."""
import argparse,hashlib,json,os,resource,subprocess,time
from pathlib import Path
from verify_rank18_lean_ram import ROOT,DEFAULT_LEAN,DEFAULT_MATHLIB
from ram_cdcl import utc
import affine_cap12_query as query


def main():
    p=argparse.ArgumentParser()
    p.add_argument('--ram',type=Path,required=True)
    p.add_argument('--cpu',type=int,default=15)
    p.add_argument('--kernel-timeout',type=int,default=90)
    a=p.parse_args()
    out=ROOT/'lean/sl3_F_2/affine_cap12_query/verification.json'
    report=dict(status='RUNNING',started_utc=utc(),proof_storage='live memfd and retained tmpfs source/artifact only',attempts=[])
    out.write_text(json.dumps(report,indent=2)+'\n')
    began=time.monotonic()
    try:
        m=json.loads((ROOT/'results/sl3_F_2/affine_cap12_query/run1/query.json').read_text())
        assert m['status']=='UNSAT_VERIFIED'
        proof=Path(m['proof_path'])
        data=proof.read_bytes()
        assert len(data)==m['proof_bytes'] and hashlib.sha256(data).hexdigest()==m['proof_sha256']
        enc,_=query.build()
        assert hashlib.sha256(query.cnf_bytes(enc)).hexdigest()==m['cnf_sha256']
        report['certificate']={k:m[k] for k in ('proof_path','proof_bytes','proof_sha256','cnf_sha256')}
        paths=[a.ram,ROOT/'lean/.lake/build/lib/lean',DEFAULT_MATHLIB/'.lake/build/lib/lean']+sorted((DEFAULT_MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
        env=dict(os.environ,PATH=str(DEFAULT_LEAN)+':'+os.environ['PATH'],LEAN_PATH=':'.join(map(str,paths)),TMPDIR=str(a.ram))
        dump=a.ram/'affine-cap12.cnf'
        def source(mode):
            tactic='decide +kernel' if mode=='kernel' else 'native_decide'
            return f'''import sl3_F_2.affine_cap12_query.Cap
import Sl3Rank.Sat.CentralizerCert
namespace Sl3Rank.RamAffineCap12
open Sl3Rank.Sat Std.Tactic.BVDecide
set_option maxRecDepth 1000000
set_option maxHeartbeats 1000000000
def cnf := toCNF AffineCap12.encode
def certificate : String := include_str "{proof}"
#eval show IO Unit from do
  let s := AffineCap12.encode
  let header := "p cnf " ++ toString s.defs.size ++ " " ++ toString s.clauses.size ++ "\\n"
  let lines := s.clauses.toList.map fun (c : List ℤ) => String.intercalate " " (c.map toString) ++ " 0\\n"
  IO.FS.writeFile "{dump}" (header ++ String.join lines)
theorem verified : Reflect.verifyCert cnf certificate = true := by {tactic}
theorem unsat : cnf.Unsat := Reflect.verifyCert_correct _ _ verified
theorem affine_cap (S : Finset (Fin 5 → F2)) (hzero : 0∉S) (hcount : 12≤S.card)
    (hfree : AffineCap12.SumFree S) : ∃ a : Fin 5 → F2,a≠0 ∧ ∀ x∈S,dotProduct a x=1 :=
  AffineCap12.affine_of_unsat unsat S hzero hcount hfree
#print axioms affine_cap
end Sl3Rank.RamAffineCap12
'''
        def limits():
            resource.setrlimit(resource.RLIMIT_AS,(12*1024**3,12*1024**3))
        for mode in ('kernel','native'):
            src=a.ram/f'AffineCap12{mode.title()}.lean'
            code=source(mode)
            src.write_text(code)
            t0=time.monotonic()
            try:
                r=subprocess.run(['taskset','-c',str(a.cpu),str(DEFAULT_LEAN/'lean'),'-j','1','-R',str(a.ram),'-o',str(src.with_suffix('.olean')),str(src)],cwd=ROOT,env=env,capture_output=True,text=True,timeout=a.kernel_timeout if mode=='kernel' else 180,preexec_fn=limits)
                attempt=dict(mode=mode,elapsed_s=round(time.monotonic()-t0,3),exit_code=r.returncode,lean_output=r.stdout+r.stderr,source_sha256=hashlib.sha256(code.encode()).hexdigest())
            except subprocess.TimeoutExpired as e:
                attempt=dict(mode=mode,elapsed_s=round(time.monotonic()-t0,3),status='TIMEOUT',lean_output=(e.stdout or b'').decode()+(e.stderr or b'').decode())
            report['attempts'].append(attempt)
            out.write_text(json.dumps(report,indent=2)+'\n')
            if attempt.get('exit_code')==0 and 'sorryAx' not in attempt['lean_output']:
                report.update(replay_mode=mode,lean_output=attempt['lean_output'],artifact=str(src.with_suffix('.olean')))
                break
        else:
            raise RuntimeError('Both replay attempts failed')
        audit_src=a.ram/'AffineCap12Audit.lean'
        audit_src.write_text('import '+Path(report['artifact']).stem+'\nset_option pp.fullNames true\n#print axioms Sl3Rank.RamAffineCap12.affine_cap\n')
        audit=subprocess.run(['taskset','-c',str(a.cpu),str(DEFAULT_LEAN/'lean'),'-j','1','-R',str(a.ram),str(audit_src)],cwd=ROOT,env=env,capture_output=True,text=True)
        assert audit.returncode==0,audit.stdout+audit.stderr
        report['qualified_axiom_output']=audit.stdout+audit.stderr
        assert dump.read_bytes()==query.cnf_bytes(enc)
        assert proof.read_bytes()==data
        report.update(variables=enc.n,clauses=len(enc.clauses),lean_python_byte_identical=True,
                      new_native_premises=0 if report['replay_mode']=='kernel' else 1,
                      formal_source_hashes={str(f.relative_to(ROOT)):hashlib.sha256(f.read_bytes()).hexdigest() for f in sorted((ROOT/'lean/sl3_F_2/affine_cap12_query').glob('*.lean'))},
                      status='AFFINE_CAP12_CLASSIFICATION_LEAF_AND_EXACT_CNF_LEAN_VERIFIED')
    except BaseException as e:
        report.update(status='FAILED',error=str(e))
        raise
    finally:
        report.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-began,3))
        out.write_text(json.dumps(report,indent=2)+'\n')
    print(report['status'],report['replay_mode'],report['elapsed_s'],flush=True)


if __name__=='__main__':main()
