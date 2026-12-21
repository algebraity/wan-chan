"""Root complete finite cover for SEM12 with selected point weight four."""
import hashlib,json,subprocess,sys,time
from pathlib import Path
from ram_cdcl import REPO,utc
BASE=REPO/"proofs/sl3_F_2/semisimple_minimal12_tight4_restriction_cover18"
PINS={"data.json":"f174cf3f3ec2fcb7e0904041cbe704e936bf9652ceed0c9b0748496c887d06bd",
 "verify.py":"d93b0423701f147cf83d58b54813d73c08f39269fec28364aa92e13d47a3c895",
 "independent_audit.py":"1d3c229b9c8f59418d6c0a1f8ca63b496a1c033193056ad19b976f3b8f679476"}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 for n,h in PINS.items():assert sha(BASE/n)==h
 preserved={n:(BASE/n).read_bytes() for n in ("verification.json","independent_audit.json")}
 began=time.monotonic();started=utc();results={}
 try:
  for script,receipt in [("verify.py","verification.json"),("independent_audit.py","independent_audit.json")]:
   run=subprocess.run(["taskset","-c","18",sys.executable,"-B",str(BASE/script)],cwd=REPO,capture_output=True,text=True,timeout=120)
   assert run.returncode==0,run.stdout+run.stderr
   v=json.loads(run.stdout);assert "PASS" in v["status"] and v["solver_calls"]==0;results[script]=v
   (BASE/receipt).write_bytes(preserved[receipt])
  a,b=results["verify.py"],results["independent_audit.py"]
  assert a["frame_pencils"]==b["all_frame_pencils"]==241664
  assert a["rank4_minor_certificates"]==b["static_rank4_minor_certificates"]==241625
  assert a["lowrank_pencils"]==b["remaining_pencils"]==39
  assert a["patterns"]==b["independently_complete_projected_patterns"]==4284
  assert a["exact_local_algorithms"]==b["exact_unique_full_lifts"]==18
  assert a["six_outside_pencil_exclusions"]==b["six_outside_pencil_failures"]==12
  assert a["remaining_genuine_local_cores"]==len(b["remaining_genuine_local_core_indices"])==6
  assert a["selected_J_extension_bits_free"]==48 and b["all48_selected_full_extension_bits_free"]
  assert b["all6_outside_full_factors_retained"] and b["projected_zero_factors_retained"]
  assert not b["global_min6_used"] and not b["noFLAG5_used"] and not b["full_branch_excluded"]
  for n,h in PINS.items():assert sha(BASE/n)==h
  out=REPO/"results/sl3_F_2/semisimple_minimal12_tight4_restriction_cover18/parent_audit.json";out.parent.mkdir(parents=True,exist_ok=True)
  r=dict(status="ANALYTIC_COMPLETE_SIX_CORE_COVER_INDEPENDENT_AND_ROOT_PASS_LEAN_PENDING",
   started_utc=started,stopped_utc=utc(),elapsed_s=round(time.monotonic()-began,6),pins=PINS,
   primary=a,independent=b,mathematical_necessity_and_completeness_read_and_reviewed=True,
   parent_auditor_sha256=sha(Path(__file__)),all48_selected_extension_bits_retained=True,
   all_six_outside_full_factors_retained=True,original_frozen_receipts_preserved=True,
   formal_composition_pending=True,full_branch_exclusion=False,production_admitted=False,global_rank_claim=None)
  out.write_text(json.dumps(r,indent=2)+"\n");print(r["status"],r["elapsed_s"])
 finally:
  for n,data in preserved.items():(BASE/n).write_bytes(data)
if __name__=="__main__":main()
