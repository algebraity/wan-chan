"""Root full-domain static replays for the last four middle-ten representatives."""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import time
from ram_cdcl import REPO, utc

SPECS = {
 "final": {
  "directory": "flag_middle_ten_final_near_lines18",
  "pins": {
   "data.json": "abd9b77a585e086ff384444b4488c3f16319ee3fc56207d6a9e12f067f3f3fbf",
   "verify.py": "0f6cee431142cd20161b2c1ac735c7558679d2ad5e9b834721f29dfffb73ebae",
   "independent_audit.py": "ef1ccfc54849bf9bc591c21a5408e0b6f2d10b7257ca5950738d0e6d74148306"},
  "representatives": [0, 10], "orientations": [64, 64],
  "linear_pairs": [896, 128], "product_leaves": [32, 0],
  "all_pairs": [928, 128], "separator_checks": 84960,
  "first_lists": [0,6,10,11,24,29,34,40,41,46,51,52]},
 "static": {
  "directory": "flag_middle_ten_static_ram_replacements18",
  "pins": {
   "data.json": "668ef6a86dcc755cf425c54b6b0fc5e6fe2b37335ed2a4316ea952b4ec08ace9",
   "verify.py": "095bb9be57d634f5a5ff97301347bc81930da7de803d3f21506d89a61b2898a2",
   "independent_audit.py": "929b5a92e2ca9dd634cccc6ec8cd00fd4dd991577b7c48fa0ec823d8ac2b4f6f"},
  "representatives": [4, 14], "orientations": [64, 1],
  "linear_pairs": [32, 192], "product_leaves": [0, 64],
  "all_pairs": [32, 256], "separator_checks": 24428,
  "first_lists": [4,14,17,19,22,28,30,31,38,42,47,48,49,59,60,61]}}

def main():
 parser=argparse.ArgumentParser()
 parser.add_argument("package", choices=SPECS)
 parser.add_argument("--cpu", type=int, default=18)
 args=parser.parse_args();spec=SPECS[args.package]
 base=REPO/"proofs/sl3_F_2"/spec["directory"]
 out=REPO/"results/sl3_F_2"/spec["directory"]/"parent_audit.json"
 out.parent.mkdir(parents=True,exist_ok=True)
 def check_pins():
  for name,pin in spec["pins"].items():
   assert hashlib.sha256((base/name).read_bytes()).hexdigest()==pin, name
 check_pins()
 report=dict(status="RUNNING",started_utc=utc(),pins=spec["pins"],
  mathematical_argument_read_and_reviewed=True, formal_composition_pending=True,
  production_admitted=False, global_rank_claim=None,
  parent_auditor_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest())
 preserved_receipts={name:(base/name).read_bytes() for name in ("verification.json","independent_audit.json")}
 started=time.monotonic()
 try:
  results={}
  for script in ("verify.py", "independent_audit.py"):
   report["phase"]=script;out.write_text(json.dumps(report,indent=2)+"\n")
   run=subprocess.run(["taskset","-c",str(args.cpu),sys.executable,"-B",str(base/script)],
    cwd=REPO,capture_output=True,text=True,timeout=240)
   assert run.returncode==0,run.stdout+run.stderr
   value=json.loads(run.stdout);assert "PASS" in value["status"];results[script]=value
  primary,peer=results["verify.py"],results["independent_audit.py"]
  for result in (primary,peer):
   assert [c["index"] for c in result["cases"]]==spec["representatives"]
   assert [c["complete_near_orientations"] for c in result["cases"]]==spec["orientations"]
   assert [c["linear_negative_pairs"] for c in result["cases"]]==spec["linear_pairs"]
   assert [c.get("product_leaves",0) for c in result["cases"]]==spec["product_leaves"]
   assert result["solver_calls"]==0
  assert [c["ordered_pair_leaves"] for c in peer["cases"]]==spec["all_pairs"]
  assert sum(c["separator_generator_checks"] for c in primary["cases"])==spec["separator_checks"]
  assert sum(c["separator_generator_pairings"] for c in peer["cases"])==spec["separator_checks"]
  assert sum(c.get("minor_xor_identities",0) for c in primary["cases"])==sum(spec["product_leaves"])
  assert sum(c["minor_xors"] for c in peer["cases"])==sum(spec["product_leaves"])
  assert peer["complete_actual_first_lists"]==spec["first_lists"]
  for name in ("full_covector_extensions_and_affine_preimages_retained",
    "all_common_outside_lines_retained", "no_internal_pair_symmetry_reduction_used",
    "separate_boolean_monomial_representation"):
   assert peer[name] is True
  assert peer["primary_verifier_imported"] is False
  assert peer["formal_pending"] is True and peer["global_rank19_claim"] is False
  assert peer["field_scope"]=="F2 only; Boolean squares explicit"
  check_pins()
  report.update(status="INDEPENDENT_AND_ROOT_COMPLETE_NEAR_LINE_STATIC_CERTIFICATES_PASS_LEAN_PENDING",
   primary=primary,independent=peer,excluded_representatives=spec["representatives"],
   transported_first_lists=spec["first_lists"],solver_calls=0,
   previous_solver_outcomes_unchanged=True,retained_RAM_histories_untouched=True,
   all_full_factor_extensions_retained=True,complete_middle10_excluded=False)
 except BaseException as error:
  report.update(status="FAILED",error=repr(error));raise
 finally:
  for name,data in preserved_receipts.items():
   (base/name).write_bytes(data)
  report["frozen_receipts_preserved"]=all((base/name).read_bytes()==data for name,data in preserved_receipts.items())
  report.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-started,6))
  out.write_text(json.dumps(report,indent=2)+"\n")
 print(json.dumps({k:report[k] for k in ("status","started_utc","stopped_utc","elapsed_s","excluded_representatives")}))

if __name__=="__main__":
 main()
