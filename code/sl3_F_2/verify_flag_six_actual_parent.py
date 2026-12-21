"""Root actual theorem, exact inherited axiom set and radical-basis audit."""
import ast
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import time
from ram_cdcl import REPO, utc
from verify_rank18_lean_ram import DEFAULT_LEAN, DEFAULT_MATHLIB


def sha(path):
 return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def main():
 formal_path=REPO/'lean/sl3_F_2/flag_slack_lines18/verification.json'
 formal=json.loads(formal_path.read_text())
 assert formal['status']=='ACTUAL_FLAG_SIX_COMMON_LINES_SUPPORT_AND_PARITY_LEAN_VERIFIED'
 assert len(formal['formal_source_hashes'])==6
 for rel,pin in formal['formal_source_hashes'].items():assert sha(REPO/rel)==pin
 data_path=REPO/'proofs/sl3_F_2/flag_slack_lines18/data.json'
 assert sha(data_path)==formal['data_sha256']=='7a84c28af4a3175eedd43e7726a033eb34b8b25355233931f0f612aebb9a6a29'
 ram=Path('/dev/shm/sl3rank18-unconditional-iu39_n4t');dump=ram/'parent-flag-six-records.txt'
 source=ram/'ParentFlagSixActualLines.lean'
 source.write_text('''import sl3_F_2.flag_slack_lines18.Main
set_option pp.fullNames true
set_option autoImplicit false
namespace Sl3Rank.Sl3.ParentFlagSixActualLines
open Matrix Finset Bits MinimalLive FlagSlack
theorem actual_masks {r : ℕ} (hr : r≤18) (p : FlagRec) (hp : p∈flagRecords)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) (hw : D.wt1 (vec 8 p.x)=6) :
    ∃ u v : ℕ,0<u ∧ u<16 ∧ 0<v ∧ v<16 ∧
      (∀ t∈active D (vec 8 p.x),rows p*ᵥ D.b t=0 ∨ rows p*ᵥ D.b t=vec 4 u) ∧
      (∀ t∈active D (vec 8 p.x),rows p*ᵥ D.c t=0 ∨ rows p*ᵥ D.c t=vec 4 v) ∧
      2≤(activeLive (rows p) D.b (active D (vec 8 p.x))).card ∧
      2≤(activeLive (rows p) D.c (active D (vec 8 p.x))).card ∧
      ∑ t∈active D (vec 8 p.x),scalar (rows p) D.b t*scalar (rows p) D.c t=0 :=
  six_line_masks hr p hp D hD hw
#print axioms actual_masks
end Sl3Rank.Sl3.ParentFlagSixActualLines
#eval IO.FS.writeFile "'''+str(dump)+'''" (toString (Sl3Rank.Sl3.MinimalLive.flagRecords.map fun p => (p.x,p.rows)))
''')
 paths=[ram,REPO/'lean/.lake/build/lib/lean',DEFAULT_MATHLIB/'.lake/build/lib/lean']
 paths+=sorted((DEFAULT_MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
 env=dict(os.environ,PATH=str(DEFAULT_LEAN)+':'+os.environ['PATH'],LEAN_PATH=':'.join(map(str,paths)),TMPDIR=str(ram),PYTHONDONTWRITEBYTECODE='1')
 target=REPO/'results/sl3_F_2/flag_slack_lines18/parent_audit.json';target.parent.mkdir(parents=True,exist_ok=True)
 report=dict(status='RUNNING',started_utc=utc(),global_rank_claim=None,formal_verification_sha256=sha(formal_path),parent_auditor_sha256=sha(Path(__file__)),parent_source_sha256=sha(source))
 started=time.monotonic()
 try:
  run=subprocess.run(['taskset','-c','12',str(DEFAULT_LEAN/'lean'),'-j','1','-R',str(ram),str(source)],cwd=REPO,env=env,capture_output=True,text=True,timeout=120)
  output=run.stdout+run.stderr;assert run.returncode==0 and 'sorryAx' not in output,output
  groups=re.findall(r'depends on axioms: \[([^]]+)\]',output)
  expected={'propext','Classical.choice','Quot.sound','Sl3Rank.Sl3.verify_E12_t12._native.native_decide.ax_1_1'}
  assert len(groups)==1 and {a.strip() for a in groups[0].split(',')}==expected,output
  records=ast.literal_eval(dump.read_text());data=json.loads(data_path.read_text())
  assert records==[(r['x'],r['radical_basis']) for r in data['flag_directions']]
  assert len(records)==21 and sha(formal_path)==report['formal_verification_sha256']
  for rel,pin in formal['formal_source_hashes'].items():assert sha(REPO/rel)==pin
  report.update(status='ACTUAL_FLAG_SIX_LINES_SUPPORT_PARITY_AND_BASES_EXACT4_PARENT_PASS',Lean_exit_code=0,Lean_output=output,qualified_axioms=sorted(expected),axiom_count=4,new_native_premises=0,source_files_checked=6,all21_ordered_radical_bases_match_packet=True,arbitrary_r_le18_actual_decomposition=True,zero_and_repeated_factors_allowed=True,lines_may_coincide=True,full_active_rank5_claim=False,CNF_bridge_pending=True,production_admitted=False)
 except BaseException as error:
  report.update(status='FAILED',error=repr(error));raise
 finally:
  report.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-started,6));target.write_text(json.dumps(report,indent=2)+'\n')
 print(json.dumps(report,indent=2))


if __name__=='__main__':
 main()
