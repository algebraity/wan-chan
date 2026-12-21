"""Root isolated fresh-source replay of actual lower-ten and exact-ten implications."""
import hashlib,json,subprocess,sys,time
from pathlib import Path
from ram_cdcl import REPO,utc

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 script=REPO/"code/sl3_F_2/verify_flag_high_profile18_lean.py"
 assert sha(script)=="3347c4bb15e46161983e1cef2d40b44ca642b301e737be51c9421ed1b145c74a"
 formal_path=REPO/"lean/sl3_F_2/flag_near5_high_profile18/verification.json";before=formal_path.read_bytes();formal=json.loads(before)
 assert formal["status"]=="ACTUAL_FLAG_TWO_FIVES_EXACT_MIDDLE_TEN_LEAN_VERIFIED"
 for p,h in formal["formal_source_hashes"].items():assert sha(REPO/p)==h
 started=utc();began=time.monotonic()
 run=subprocess.run(["taskset","-c","12",sys.executable,"-B",str(script),"--output",".work/root_flag_exact10_actual_replay"],
  cwd=REPO,capture_output=True,text=True,timeout=90)
 assert run.returncode==0,run.stdout+run.stderr
 receipt=REPO/".work/root_flag_exact10_actual_replay/replay.json";value=json.loads(receipt.read_text())
 assert value["status"]=="FRESH_SOURCE_ACTUAL_FLAG_EXACT_MIDDLE_TEN_REPLAY_PASS"
 assert set(value["qualified_actual_axioms"])=={"propext","Classical.choice","Quot.sound","Sl3Rank.Sl3.verify_E12_t12._native.native_decide.ax_1_1"}
 assert formal_path.read_bytes()==before
 for p,h in formal["formal_source_hashes"].items():assert sha(REPO/p)==h
 out=REPO/"results/sl3_F_2/flag_near5_high_profile18/actual_parent_audit.json";out.parent.mkdir(parents=True,exist_ok=True)
 report=dict(status="ACTUAL_ALL_FLAG_TWO_FIVES_LOWER_AND_EXACT_TEN_FRESH_SOURCE_EXACT4_PARENT_PASS",
  started_utc=started,stopped_utc=utc(),elapsed_s=round(time.monotonic()-began,6),
  formal_verification_sha256=hashlib.sha256(before).hexdigest(),fresh_replay=value,
  fresh_replay_sha256=sha(receipt),parent_auditor_sha256=sha(Path(__file__)),
  all21_FLAG_inputs=True,actual_ordinary_length_at_most18=True,all_three_mode_lower10=True,
  zero_and_repeated_terms_allowed=True,qualified_axioms=value["qualified_actual_axioms"],new_native_premises=0,
  final_noFLAG5_Lean_pending=True,full_CNF_bridge_pending=True,production_admitted=False,global_rank_claim=None)
 out.write_text(json.dumps(report,indent=2)+"\n");print(report["status"],report["elapsed_s"])
if __name__=="__main__":main()
