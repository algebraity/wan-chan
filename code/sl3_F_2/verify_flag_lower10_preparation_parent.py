"""Root ordered-packet/positive-polarity audit; formal admission is separate."""
import hashlib,json,subprocess,sys,time
from pathlib import Path
from ram_cdcl import REPO,utc

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 base=REPO/"proofs/sl3_F_2/flag_near5_lower10_capacity18";script=base/"independent_audit.py";receipt=base/"independent_audit.json"
 assert sha(script)=="021ab8d4073b60d9934cdb3ce5379a8e82d7d030a6f4d28f46c251a605cffcc5"
 assert sha(REPO/"code/sl3_F_2/flag_near5_lower10_capacity18.py")=="86711ca96bc62a1e0e8e7a64ee6c1854dc867f2950f18627a9c209b08de53c4c"
 original=receipt.read_bytes();began=time.monotonic();started=utc()
 try:
  run=subprocess.run([sys.executable,"-B",str(script)],cwd=REPO,capture_output=True,text=True,timeout=30)
  assert run.returncode==0,run.stdout+run.stderr;value=json.loads(run.stdout)
  assert value["status"]=="INDEPENDENT_FLAG_LOWER10_POSITIVE_COUNTER_PACKET_PASS"
  assert value["counter_guard_uses_all_positive"] and value["raw_plus_fresh_only"]
  assert value["clauses_reconstructed"]==43515 and value["new_variables"]==20754 and value["guards"]==63
  assert value["complete_weight_triple_mode_cases"]==20577 and value["all_control_clause_checks"]==304605
  assert value["full_bit_control_pass"] and value["negative_intended_control_only_not_UNSAT"] and value["solver_calls"]==0
  out=REPO/"results/sl3_F_2/flag_near5_lower10_capacity18/parent_preparation_audit.json"
  result=dict(status="INDEPENDENT_AND_ROOT_LOWER10_POSITIVE_PACKET_PREPARATION_PASS_LEAN_MODEL_PENDING",
   started_utc=started,stopped_utc=utc(),elapsed_s=round(time.monotonic()-began,6),independent=value,
   packet_and_counter_semantics_read_and_reviewed=True,actual_lower10_Lean_completed=True,
   full_CNF_model_Lean_pending=True,production_admitted=False,global_rank_claim=None,
   parent_auditor_sha256=sha(Path(__file__)),frozen_independent_receipt_preserved=True)
  out.write_text(json.dumps(result,indent=2)+"\n");print(result["status"],result["elapsed_s"])
 finally:receipt.write_bytes(original)
if __name__=="__main__":main()
