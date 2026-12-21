"""Append the fully verified cached-counter commuting FLAG trigger guards."""
import hashlib
import json
from pathlib import Path
from ram_cdcl import REPO, utc

BEFORE="d5c4eed34109fd35835a5e70da6407b605152fb282fddd849d2ae95282698c80"
AFTER_CNF="3308100dad911dfbd65e5a8049ad3f987f1e2d0e8b6d17935bc2ecd38564671e"
PACKET="2e2058756a27fd482a120ce7c0b5fc69e22c17639594af3d211ef2e9b86dbe3d"

def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def main():
 manifest_path=REPO/".work/sl3_F_2/admitted_tau18.json"
 original=manifest_path.read_bytes();assert hashlib.sha256(original).hexdigest()==BEFORE
 manifest=json.loads(original);assert len(manifest)==17
 assert manifest[-1]["name"]=="flag_near5_live16_capacity18"
 parent_path=REPO/"results/sl3_F_2/flag_commuting_no5_capacity18/parent_admission.json"
 parent=json.loads(parent_path.read_text())
 assert parent["status"]=="UNCONDITIONAL_FULL_MODEL_AND_EXACT_STAGE18_PARENT_AUDIT_PASS"
 assert parent["manifest_before_sha256"]==BEFORE and parent["axiom_count"]==127
 assert parent["lower18_baseline_axioms"]==124
 assert parent["new_native_premises_in_actual_and_CNF_bridges"]==0
 assert parent["byte_identical"] and parent["packet_uses_only_verified_cached_counter_variables"]
 assert parent["parent_auditor_sha256"]==sha(REPO/"code/sl3_F_2/verify_flag_commuting_no5_parent.py")
 preparation_path=REPO/"results/sl3_F_2/flag_commuting_no5_capacity18/parent_preparation_audit.json"
 preparation=json.loads(preparation_path.read_text())
 assert preparation["status"]=="INDEPENDENT_AND_ROOT_COMMUTING_NO5_CACHED_COUNTER_PACKET_PASS"
 assert preparation["parent_auditor_sha256"]==sha(REPO/"code/sl3_F_2/verify_flag_commuting_no5_preparation_parent.py")
 assert preparation["independent"]["packet_sha256"]==PACKET
 assert preparation["independent"]["audit_source_sha256"]==sha(REPO/"proofs/sl3_F_2/flag_commuting_no5_capacity18/independent_audit.py")
 formal_path=REPO/"lean/sl3_F_2/flag_commuting_no5_capacity18/verification.json"
 assert sha(formal_path)==parent["formal_verification_sha256"]
 formal=json.loads(formal_path.read_text())
 for name,pin in formal["formal_source_hashes"].items():assert sha(REPO/name)==pin
 packet_path=REPO/".work/sl3_F_2/flag_commuting_no5_packet18.json"
 assert sha(packet_path)==PACKET==parent["packet_sha256"]
 packet=json.loads(packet_path.read_text())
 assert packet["start_var"]==1143112 and packet["variables"]==1143112
 assert len(packet["clauses"])==378
 assert parent["full_cnf_sha256"]==AFTER_CNF and parent["clauses"]==3186367
 entry=dict(name="flag_commuting_no5_capacity18",admitted_by="Agent1",lean_verified=True,
  clauses_file=str(packet_path),clauses_sha256=PACKET,
  formalization="lean/sl3_F_2/flag_commuting_no5_capacity18/Main.lean",
  semantic_review="lean/sl3_F_2/flag_commuting_no5_capacity18/README.md",
  verification="lean/sl3_F_2/flag_commuting_no5_capacity18/verification.json",
  full_cnf_sha256=AFTER_CNF)
 for name in ("formalization","semantic_review","verification"):assert (REPO/entry[name]).is_file()
 snapshot=REPO/".work/sl3_F_2/admitted_tau18_before_flag_commuting_no5.json"
 if snapshot.exists():assert snapshot.read_bytes()==original
 else:snapshot.write_bytes(original)
 new=(json.dumps([*manifest,entry],indent=2)+"\n").encode()
 assert manifest_path.read_bytes()==original
 temporary=manifest_path.with_name("admitted_tau18_flag_commuting_no5.tmp")
 temporary.write_bytes(new)
 assert manifest_path.read_bytes()==original
 temporary.replace(manifest_path)
 record=dict(status="ADMITTED_AFTER_ACTUAL_LEAN_AND_EXACT_FULL_MODEL_PARENT_PASS",
  admitted_utc=utc(),epoch=18,entry=entry,variables=1143112,clauses=3186367,
  full_cnf_sha256=AFTER_CNF,manifest_before_sha256=BEFORE,
  manifest_after_sha256=hashlib.sha256(new).hexdigest(),parent_audit_sha256=sha(parent_path),
  parent_preparation_audit_sha256=sha(preparation_path),
  admission_script_sha256=sha(Path(__file__)),axiom_count=127,lower18_baseline_axioms=124,
  new_native_premises=0,append_to_same_running_solvers_expected=True,
  live_search_confirmation_pending=True,global_rank_claim=None)
 out=REPO/"results/sl3_F_2/flag_commuting_no5_capacity18/admission.json"
 out.write_text(json.dumps(record,indent=2)+"\n")
 print(json.dumps(record,indent=2))

if __name__=="__main__":main()
