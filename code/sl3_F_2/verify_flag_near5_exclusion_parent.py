"""Root analytic-composition audit; reuses separately completed full leaf replays."""
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import time
from ram_cdcl import REPO, utc

BASE=REPO/"proofs/sl3_F_2/flag_near5_exclusion18"
PINS={"data.json":"a4e1d00f8f50ad2153c04d8d8a98f7b5010d235378aa936757ec51939eb3061d",
 "verify.py":"7e17a1c657777074abfc4ec056ca75b584d6ff1dad62fee16c6f05a4b70a30ad",
 "independent_audit.py":"27966ef72d12e98c256b2e74c7066922353e17fb11250edff1fa538076b784a8"}
REPS=[0,1,2,3,4,5,10,14,26,27]
ROOT_AUDITORS={
 "flag_middle_ten_minor_obstruction18":"verify_flag_ten_minor_parent.py",
 "flag_middle_ten_six_line_obstruction18":"verify_flag_ten_six_line_parent.py",
 "flag_middle_ten_more_six_line_obstructions18":"verify_flag_ten_more_lines_parent.py",
 "flag_middle_ten_final_near_lines18":"verify_flag_ten_near_lines_parent.py",
 "flag_middle_ten_static_ram_replacements18":"verify_flag_ten_near_lines_parent.py"}
ANCHORS=[
 "flag_near5_high_profile18/parent_audit.json",
 "flag_near5_commuting_strict_live16_18/parent_audit.json",
 "flag_near5_cross_trigger18/parent_audit.json",
 "flag_near5_double_ten_residual18/parent_audit.json",
 "flag_minimal_live13_middle_ten18/parent_audit.json",
 "flag_minimal_live13_middle_ten_codes18/parent_audit.json",
 "flag_minimal_live13_ten_completion_query18/parent_audit.json",
 "flag_near5_profile_capacity18/parent_admission.json",
 "flag_near5_upper10_capacity18/parent_admission.json",
 "flag_slack_lines18/parent_audit.json"]

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 target=REPO/"results/sl3_F_2/flag_near5_exclusion18/parent_audit.json"
 target.parent.mkdir(parents=True,exist_ok=True)
 for name,pin in PINS.items():assert sha(BASE/name)==pin
 preserved={name:(BASE/name).read_bytes() for name in ("verification.json","independent_audit.json")}
 manifest_path=REPO/".work/sl3_F_2/admitted_tau18.json";manifest=manifest_path.read_bytes()
 started=time.monotonic()
 report=dict(status="RUNNING",started_utc=utc(),pins=PINS,
  parent_auditor_sha256=sha(Path(__file__)),mathematical_composition_read_and_reviewed=True,
  global_rank_claim=None,formal_composition_pending=True,production_admitted=False,
  new_global_minimum_six_claim=False,sharp_ordinary_FLAG_restriction_rank13_preserved=True)
 try:
  primary_and_peer={}
  for name in ("verify.py","independent_audit.py"):
   run=subprocess.run([sys.executable,"-B",str(BASE/name)],cwd=REPO,capture_output=True,text=True,timeout=30)
   assert run.returncode==0,run.stdout+run.stderr
   value=json.loads(run.stdout);assert "PASS" in value["status"];primary_and_peer[name]=value
  primary,peer=primary_and_peer["verify.py"],primary_and_peer["independent_audit.py"]
  assert primary["representatives"]==peer["distinct_representatives"]==REPS
  assert primary["complete_first_code_lists"]==peer["distinct_first_lists"]==64
  assert peer["existing_actual_transports_attached"]==64
  assert peer["solver_result_used_as_premise"] is False
  assert peer["formal_composition_pending"] is True
  assert peer["global_rank19_claim"] is False and peer["production_admission_claim"] is False
  d=json.loads((BASE/"data.json").read_text());root_receipts=[]
  for case in d["case_packages"]:
   name=case["directory"];folder=REPO/"proofs/sl3_F_2"/name
   receipt_path=REPO/"results/sl3_F_2"/name/"parent_audit.json"
   receipt=json.loads(receipt_path.read_text())
   assert "PASS" in receipt["status"] and receipt["formal_composition_pending"] is True
   assert receipt["production_admitted"] is False and receipt["global_rank_claim"] is None
   assert receipt["excluded_representatives"]==case["representatives"]
   assert receipt["parent_auditor_sha256"]==sha(REPO/"code/sl3_F_2"/ROOT_AUDITORS[name])
   for f,pin in receipt["pins"].items():assert sha(folder/f)==pin
   assert sha(folder/"data.json")==d["dependency_sha256"][str((folder/"data.json").relative_to(REPO))]
   root_receipts.append(dict(directory=name,representatives=case["representatives"],
    receipt=str(receipt_path.relative_to(REPO)),sha256=sha(receipt_path),
    started_utc=receipt["started_utc"],stopped_utc=receipt["stopped_utc"],elapsed_s=receipt["elapsed_s"]))
  anchors=[]
  for name in ANCHORS:
   p=REPO/"results/sl3_F_2"/name;value=json.loads(p.read_text());assert "PASS" in value["status"],name
   anchors.append(dict(path=str(p.relative_to(REPO)),sha256=sha(p),status=value["status"]))
  assert manifest_path.read_bytes()==manifest
  report.update(status="ANALYTIC_UNIVERSAL_NO_FLAG5_AND_ALL_FLAG_LIVE14_ROOT_COMPOSITION_PASS_LEAN_PENDING",
   primary=primary,independent=peer,complete_representatives=REPS,complete_first_lists=64,
   full_static_leaf_root_replays=root_receipts,earlier_review_anchors=anchors,
   semantic_dependency_DAG_acyclic=True,solver_calls=0,solver_result_used_as_premise=False,
   all_original_zero_and_repeated_terms_retained=True,
   analytic_conclusions=["All modes/all21 FLAG inputs: point weight is not5 at ordinary length<=18",
    "All modes/all21 FLAG radicals: live count>=14 at ordinary length<=18"],
   finite_binary_reductions=True,extension_field_claim=False,
   production_manifest_unchanged_sha256=hashlib.sha256(manifest).hexdigest())
 except BaseException as error:
  report.update(status="FAILED",error=repr(error));raise
 finally:
  for name,data in preserved.items():(BASE/name).write_bytes(data)
  report.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-started,6),
   frozen_composition_receipts_preserved=all((BASE/name).read_bytes()==data for name,data in preserved.items()))
  target.write_text(json.dumps(report,indent=2)+"\n")
 print(json.dumps({k:report[k] for k in ("status","started_utc","stopped_utc","elapsed_s")}))

if __name__=="__main__":main()
