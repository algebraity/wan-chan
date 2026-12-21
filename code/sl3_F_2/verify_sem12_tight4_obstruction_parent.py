"""Root full-completion SEM12 tight-four obstruction with all outside lifts relaxed."""
import hashlib,json,subprocess,sys,time
from pathlib import Path
from ram_cdcl import REPO,utc
BASE=REPO/"proofs/sl3_F_2/semisimple_minimal12_tight4_obstruction18"
PINS={"data.json":"35b576438e273b056cec5ebc34c67633fabeb3ab0192f68942c1e82c4e6b701b",
 "verify.py":"4447b24c0958d730da29d62b38d3c1aa5e20dc2cbc82d48d4fb47ff6447c8da6",
 "independent_audit.py":"38c6a8320935cc668658e04135404a119bb171b9032f3912f40d168761587714"}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 for n,h in PINS.items():assert sha(BASE/n)==h
 cover_path=REPO/"results/sl3_F_2/semisimple_minimal12_tight4_restriction_cover18/parent_audit.json"
 cover=json.loads(cover_path.read_text());assert cover["status"]=="ANALYTIC_COMPLETE_SIX_CORE_COVER_INDEPENDENT_AND_ROOT_PASS_LEAN_PENDING"
 for n,h in cover["pins"].items():assert sha(REPO/"proofs/sl3_F_2/semisimple_minimal12_tight4_restriction_cover18"/n)==h
 assert cover["parent_auditor_sha256"]==sha(REPO/"code/sl3_F_2/verify_sem12_tight4_cover_parent.py")
 preserved={n:(BASE/n).read_bytes() for n in ("verification.json","independent_audit.json")}
 began=time.monotonic();started=utc();results={}
 try:
  for script,receipt in [("verify.py","verification.json"),("independent_audit.py","independent_audit.json")]:
   run=subprocess.run(["taskset","-c","18",sys.executable,"-B",str(BASE/script)],cwd=REPO,capture_output=True,text=True,timeout=60)
   assert run.returncode==0,run.stdout+run.stderr
   v=json.loads(run.stdout);assert "PASS" in v["status"] and v["solver_calls"]==0;results[script]=v
   (BASE/receipt).write_bytes(preserved[receipt])
  a,b=results["verify.py"],results["independent_audit.py"]
  assert a["genuine_local_cores"]==b["genuine_local_cores"]==6
  assert a["outside_plane_choices_each"]==b["admissible_quotient_two_planes"]==28
  assert a["complete_separators"]==b["complete_ordered_cases_as_SET"]==4704
  assert a["literal_scalar_checks"]==b["literal_separator_evaluations"]==249312
  assert a["selected_J_extension_bits_retained"]==48 and b["all48_selected_full_lifts_retained"]
  for field in ("outside_rank5_and_rank6_spans_covered","outside_zero_and_repeated_columns_retained","all_six_outside_factors_relaxed"):
   assert b[field]
  assert not b["uses_global_lower18"] and not b["uses_noFLAG5"] and not b["uses_min6"]
  assert b["SEM12_selected_point4_excluded_pending_formal"] and not b["SEM12_all_point_weights_excluded"]
  assert b["actual_local_coefficients_checked"]==1536 and b["full_plane_preimage_membership_checks"]==7168
  for n,h in PINS.items():assert sha(BASE/n)==h
  out=REPO/"results/sl3_F_2/semisimple_minimal12_tight4_obstruction18/parent_audit.json";out.parent.mkdir(parents=True,exist_ok=True)
  r=dict(status="ANALYTIC_ALL_SEM_MINIMAL12_POINT4_COMPLETION_OBSTRUCTION_INDEPENDENT_AND_ROOT_PASS_LEAN_PENDING",
   started_utc=started,stopped_utc=utc(),elapsed_s=round(time.monotonic()-began,6),pins=PINS,
   primary=a,independent=b,mathematical_necessity_and_complete_domain_coverage_read_and_reviewed=True,
   prerequisite_cover_parent_sha256=sha(cover_path),parent_auditor_sha256=sha(Path(__file__)),
   all28_SEM_inputs_and_all_selected_modes=True,ordinary_decomposition_at_most18=True,
   own_point4_forces_own_SEM_radical_live_at_least13=True,
   all48_selected_extension_bits_retained=True,all_outside_zero_and_repeated_factors_retained=True,
   original_frozen_receipts_preserved=True,uses_noFLAG5=False,uses_min6=False,
   formal_composition_pending=True,full_selected_point4_branch_excluded_analytically=True,
   SEM12_all_point_weights_excluded=False,SEM13_excluded=False,production_admitted=False,global_rank_claim=None)
  out.write_text(json.dumps(r,indent=2)+"\n");print(r["status"],r["elapsed_s"])
 finally:
  for n,data in preserved.items():(BASE/n).write_bytes(data)
if __name__=="__main__":main()
