"""Lean replay of the retained negative driver control, with exact CNF bytes.

The tested control has one term and no appended packets. Its native replay
premise is recorded explicitly and is never added to production rank18 trust.
Proof-bearing source and compiled artifact stay in tmpfs, not the repository.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import time

from verify_rank18_lean_ram import ROOT, DEFAULT_LEAN, DEFAULT_MATHLIB
from ram_cdcl import utc


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--ram',type=Path,required=True)
    parser.add_argument('--cpu',type=int,default=18)
    parser.add_argument('--control-dir',type=Path,
        default=ROOT/'results/sl3_F_2/live_proof_ram/negative_driver_control')
    args = parser.parse_args()
    control = args.control_dir
    state = json.loads((control/'status.json').read_text())
    evidence = state['retained_proof']
    assert state['rank']==1 and state['epoch']==0 and state['proof_holder_alive']
    assert state['status']=='UNSAT_CNF_STRICT_REPLAY_VERIFIED_PENDING_LEAN_AND_RANK_AUDIT'
    proof, cnf = Path(evidence['normalized_lrat_path']), Path(evidence['final_cnf_path'])
    assert sha(proof)==evidence['normalized_lrat_sha256']
    assert sha(cnf)==evidence['final_cnf_sha256']==state['cnf_sha256']
    args.ram.mkdir(parents=True,exist_ok=True)
    dump=args.ram/'live-control-final.cnf'
    source=args.ram/'LiveProofControl.lean'
    text=f'''import sl3_F_2.tensor_cnf_tau.Main
import Sl3Rank.Sat.CentralizerCert
set_option pp.fullNames true
namespace Sl3Rank.RamLiveProofControl
open Sat Std.Tactic.BVDecide
set_option maxRecDepth 1000000
set_option maxHeartbeats 1000000000
def encoder := TC.encode (Sl3.tauShape 1) Sl3.tauTable
def cnf := Sat.toCNF encoder
def certificate : String := include_str "{proof}"
#eval show IO Unit from do
  let s := encoder
  let header := "p cnf " ++ toString s.defs.size ++ " " ++ toString s.clauses.size ++ "\\n"
  let lines := s.clauses.toList.map fun (c : List ℤ) =>
    String.intercalate " " (c.map toString) ++ " 0\\n"
  IO.FS.writeFile "{dump}" (header ++ String.join lines)
theorem verified : Reflect.verifyCert cnf certificate=true := by native_decide
theorem unsat : cnf.Unsat := Reflect.verifyCert_correct _ _ verified
#print axioms unsat
end Sl3Rank.RamLiveProofControl
'''
    source.write_text(text)
    paths=[args.ram,ROOT/'lean/.lake/build/lib/lean',DEFAULT_MATHLIB/'.lake/build/lib/lean']
    paths+=sorted((DEFAULT_MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    env=dict(os.environ,PATH=str(DEFAULT_LEAN)+':'+os.environ['PATH'],
             LEAN_PATH=':'.join(map(str,paths)),TMPDIR=str(args.ram))
    report=dict(status='RUNNING',started_utc=utc(),scope='one-term negative driver control only',
                production_admission=False,global_rank_claim=None,
                ram_source_sha256=sha(source),certificate=evidence)
    out=control/'lean_verification.json';out.write_text(json.dumps(report,indent=2)+'\n')
    began=time.monotonic()
    try:
        run=subprocess.run(['taskset','-c',str(args.cpu),str(DEFAULT_LEAN/'lean'),
            '-j','1','-R',str(args.ram),'-o',str(source.with_suffix('.olean')),str(source)],
            cwd=ROOT,env=env,capture_output=True,text=True,timeout=60)
        report.update(exit_code=run.returncode,lean_output=run.stdout+run.stderr)
        assert run.returncode==0 and 'sorryAx' not in report['lean_output'],report['lean_output']
        match=re.search(r'depends on axioms: \[([^]]+)\]',report['lean_output']);assert match
        axioms=[v.strip() for v in match.group(1).split(',')]
        expected={'propext','Classical.choice','Quot.sound',
                  'Sl3Rank.RamLiveProofControl.verified._native.native_decide.ax_1_1'}
        assert set(axioms)==expected,axioms
        assert dump.read_bytes()==cnf.read_bytes()
        assert sha(proof)==evidence['normalized_lrat_sha256']
        report.update(status='RETAINED_DRIVER_CONTROL_AND_EXACT_CNF_LEAN_VERIFIED',
                      axioms=axioms,new_native_control_premises=1,
                      production_baseline124_unchanged=True,
                      exact_final_cnf_bytes_verified=True,
                      artifact=str(source.with_suffix('.olean')),
                      artifact_sha256=sha(source.with_suffix('.olean')))
    except BaseException as error:
        report.update(status='FAILED',error=repr(error))
        raise
    finally:
        report.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-began,6))
        out.write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':
    main()
