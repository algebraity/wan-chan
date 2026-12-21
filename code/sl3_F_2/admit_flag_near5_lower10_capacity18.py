"""Append the independently/root-verified FLAG lower-ten packet to the production manifest."""
import hashlib
import json
from pathlib import Path
from ram_cdcl import REPO, utc

BEFORE="31a155274e4d82d0e9347baf627962c0bfaab6e7035a741b19cd87bf603810b7"
AFTER_CNF="adb4009196fddf4f14ebe0a275eb858001ff20d5a875ae86b41fadffb52859bb"
PACKET="2fb8f64ae681c23e801d2d428edc087306ba0cab115551c917cb6580cea0520a"

def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def main():
 manifest_path=REPO/".work/sl3_F_2/admitted_tau18.json"
 original=manifest_path.read_bytes();assert hashlib.sha256(original).hexdigest()==BEFORE
 manifest=json.loads(original);assert len(manifest)==15
 assert manifest[-1]["name"]=="flag_six_common_lines_capacity18"
 parent_path=REPO/"results/sl3_F_2/flag_near5_lower10_capacity18/parent_admission.json"
 parent=json.loads(parent_path.read_text())
 assert parent["status"]=="UNCONDITIONAL_FULL_MODEL_AND_EXACT_STAGE16_PARENT_AUDIT_PASS"
 assert parent["manifest_before_sha256"]==BEFORE and parent["axiom_count"]==127
 assert parent["lower18_baseline_axioms"]==124
 assert parent["new_native_premises_in_actual_and_CNF_bridges"]==0
 assert parent["byte_identical"] and parent["packet_uses_only_raw_and_fresh_variables"]
 assert parent["parent_auditor_sha256"]==sha(REPO/"code/sl3_F_2/verify_flag_lower10_parent.py")
 formal_path=REPO/"lean/sl3_F_2/flag_near5_lower10_capacity18/verification.json"
 assert sha(formal_path)==parent["formal_verification_sha256"]
 formal=json.loads(formal_path.read_text())
 for name,pin in formal["formal_source_hashes"].items():assert sha(REPO/name)==pin
 packet_path=REPO/".work/sl3_F_2/flag_near5_lower10_packet18.json"
 assert sha(packet_path)==PACKET==parent["packet_sha256"]
 packet=json.loads(packet_path.read_text())
 assert packet["start_var"]==1085998 and packet["variables"]==1106752
 assert len(packet["clauses"])==43515
 assert parent["full_cnf_sha256"]==AFTER_CNF and parent["clauses"]==3100462
 entry=dict(name="flag_near5_lower10_capacity18",admitted_by="Agent1",lean_verified=True,
  clauses_file=str(packet_path),clauses_sha256=PACKET,
  formalization="lean/sl3_F_2/flag_near5_lower10_capacity18/Main.lean",
  semantic_review="lean/sl3_F_2/flag_near5_lower10_capacity18/README.md",
  verification="lean/sl3_F_2/flag_near5_lower10_capacity18/verification.json",
  full_cnf_sha256=AFTER_CNF)
 for name in ("formalization","semantic_review","verification"):assert (REPO/entry[name]).is_file()
 snapshot=REPO/".work/sl3_F_2/admitted_tau18_before_flag_near5_lower10.json"
 if snapshot.exists():assert snapshot.read_bytes()==original
 else:snapshot.write_bytes(original)
 new=(json.dumps([*manifest,entry],indent=2)+"\n").encode()
 assert manifest_path.read_bytes()==original
 temporary=manifest_path.with_name("admitted_tau18_flag_near5_lower10.tmp")
 temporary.write_bytes(new)
 assert manifest_path.read_bytes()==original
 temporary.replace(manifest_path)
 record=dict(status="ADMITTED_AFTER_ACTUAL_LEAN_AND_EXACT_FULL_MODEL_PARENT_PASS",
  admitted_utc=utc(),epoch=16,entry=entry,variables=1106752,clauses=3100462,
  full_cnf_sha256=AFTER_CNF,manifest_before_sha256=BEFORE,
  manifest_after_sha256=hashlib.sha256(new).hexdigest(),parent_audit_sha256=sha(parent_path),
  admission_script_sha256=sha(Path(__file__)),axiom_count=127,lower18_baseline_axioms=124,
  new_native_premises=0,append_to_same_running_solvers_expected=True,
  live_search_confirmation_pending=True,global_rank_claim=None)
 out=REPO/"results/sl3_F_2/flag_near5_lower10_capacity18/admission.json"
 out.write_text(json.dumps(record,indent=2)+"\n")
 print(json.dumps(record,indent=2))

if __name__=="__main__":main()
