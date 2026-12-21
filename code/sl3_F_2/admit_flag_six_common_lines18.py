"""Append the independently/root-verified FLAG-six packet to the production manifest."""
import hashlib
import json
from pathlib import Path
from ram_cdcl import REPO, utc

BEFORE="1d5289582d049b2b32fbc1f3e128193f9f21ea8c2871aebfbe37e21d982c004a"
AFTER_CNF="5b4c6e695e6678cfd7e66009dcedace3cc8e335f7b0f9f3b019529f4ab129123"
PACKET="89193e090ee613b226e1b964a942b436016c27128d7a1c2c9ecd0e03e59b59a4"

def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def main():
 manifest_path=REPO/".work/sl3_F_2/admitted_tau18.json"
 original=manifest_path.read_bytes();assert hashlib.sha256(original).hexdigest()==BEFORE
 manifest=json.loads(original);assert len(manifest)==14
 assert manifest[-1]["name"]=="flag_near5_upper10_capacity18"
 parent_path=REPO/"results/sl3_F_2/flag_six_common_lines_capacity18/parent_admission.json"
 parent=json.loads(parent_path.read_text())
 assert parent["status"]=="UNCONDITIONAL_FULL_MODEL_AND_EXACT_STAGE15_PARENT_AUDIT_PASS"
 assert parent["manifest_before_sha256"]==BEFORE and parent["axiom_count"]==127
 assert parent["lower18_baseline_axioms"]==124
 assert parent["new_native_premises_in_actual_and_CNF_bridges"]==0
 assert parent["byte_identical"] and parent["packet_uses_only_raw_and_fresh_variables"]
 assert parent["parent_auditor_sha256"]==sha(REPO/"code/sl3_F_2/verify_flag_six_lines_parent.py")
 formal_path=REPO/"lean/sl3_F_2/flag_six_common_lines_capacity18/verification.json"
 assert sha(formal_path)==parent["formal_verification_sha256"]
 formal=json.loads(formal_path.read_text())
 for name,pin in formal["formal_source_hashes"].items():assert sha(REPO/name)==pin
 packet_path=REPO/".work/sl3_F_2/flag_six_common_lines_packet18.json"
 assert sha(packet_path)==PACKET==parent["packet_sha256"]
 packet=json.loads(packet_path.read_text())
 assert packet["start_var"]==1051528 and packet["variables"]==1085998
 assert len(packet["clauses"])==104679
 assert parent["full_cnf_sha256"]==AFTER_CNF and parent["clauses"]==3056947
 entry=dict(name="flag_six_common_lines_capacity18",admitted_by="Agent1",lean_verified=True,
  clauses_file=str(packet_path),clauses_sha256=PACKET,
  formalization="lean/sl3_F_2/flag_six_common_lines_capacity18/Main.lean",
  semantic_review="lean/sl3_F_2/flag_six_common_lines_capacity18/README.md",
  verification="lean/sl3_F_2/flag_six_common_lines_capacity18/verification.json",
  full_cnf_sha256=AFTER_CNF)
 for name in ("formalization","semantic_review","verification"):assert (REPO/entry[name]).is_file()
 snapshot=REPO/".work/sl3_F_2/admitted_tau18_before_flag_six_common_lines.json"
 if snapshot.exists():assert snapshot.read_bytes()==original
 else:snapshot.write_bytes(original)
 new=(json.dumps([*manifest,entry],indent=2)+"\n").encode()
 assert manifest_path.read_bytes()==original
 temporary=manifest_path.with_name("admitted_tau18_flag_six_common_lines.tmp")
 temporary.write_bytes(new)
 assert manifest_path.read_bytes()==original
 temporary.replace(manifest_path)
 record=dict(status="ADMITTED_AFTER_ACTUAL_LEAN_AND_EXACT_FULL_MODEL_PARENT_PASS",
  admitted_utc=utc(),epoch=15,entry=entry,variables=1085998,clauses=3056947,
  full_cnf_sha256=AFTER_CNF,manifest_before_sha256=BEFORE,
  manifest_after_sha256=hashlib.sha256(new).hexdigest(),parent_audit_sha256=sha(parent_path),
  admission_script_sha256=sha(Path(__file__)),axiom_count=127,lower18_baseline_axioms=124,
  new_native_premises=0,existing_running_solvers_modified=False,
  live_search_confirmation_pending=True,global_rank_claim=None)
 out=REPO/"results/sl3_F_2/flag_six_common_lines_capacity18/admission.json"
 out.write_text(json.dumps(record,indent=2)+"\n")
 print(json.dumps(record,indent=2))

if __name__=="__main__":main()
