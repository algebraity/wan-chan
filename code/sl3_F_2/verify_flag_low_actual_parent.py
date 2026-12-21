"""Root explicit actual-D aliases for the four completed FLAG low-profile theorems."""
import hashlib,json,os,re,subprocess,time
from pathlib import Path
from ram_cdcl import REPO,utc
from verify_rank18_lean_ram import DEFAULT_LEAN,DEFAULT_MATHLIB
PACKAGES=[("flag_near5_tight_four_obstruction18",4,"FlagFour"),
 ("flag_near5_six_double_quotient18",6,"FlagSix"),
 ("flag_near5_line_block18",7,"FlagLine"),
 ("flag_near5_eight_obstruction18",8,"FlagEight")]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 inventories={};sources={}
 def check_inventory(p):
  rel=str(p.relative_to(REPO))
  if rel in inventories:return
  d=json.loads(p.read_text());inventories[rel]=sha(p)
  pins=d.get("formal_source_hashes",d.get("source_hashes",{}));assert pins,rel
  for name,pin in pins.items():assert sha(REPO/name)==pin,name;sources[name]=pin
  for key in ("inherited_frozen_verifications","inherited_verifications"):
   for name in d.get(key,[]):check_inventory(REPO/name)
 for name,k,ns in PACKAGES:check_inventory(REPO/"lean/sl3_F_2"/name/"verification.json")
 ram=Path("/dev/shm/sl3rank18-unconditional-iu39_n4t");assert ram.is_dir()
 source=ram/"ParentLowActual.lean"
 text="\n".join("import sl3_F_2."+name+".Main" for name,k,ns in PACKAGES)
 text+="\nimport sl3_F_2.flag_near5_tight_four_obstruction18.Consequences\nset_option pp.fullNames true\nset_option autoImplicit false\nnamespace Sl3Rank.ParentLowActual\nopen Matrix Finset Bits Sl3Rank.Sl3 PC\n"
 for name,k,ns in PACKAGES:
  text+=f"""theorem actual_{k} {{r : ℕ}} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5)
    (hb : D.wt2 (vec 8 x)={k}) (hc : D.wt3 (vec 8 x)=5) : False :=
  {ns}.flag_impossible hr D hD x hx ha hb hc
#print axioms actual_{k}
"""
 text+="""theorem all_live {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (hw : D.wt1 (vec 8 x)=4) :
    14≤subspaceLive D.a (radical tau (vec 8 x)) ∧
    14≤subspaceLive D.b (radical tau (vec 8 x)) ∧
    14≤subspaceLive D.c (radical tau (vec 8 x)) :=
  FlagFour.tight_four_all_live hr D hD x hx hw
#print axioms all_live
theorem opposite_weights {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (hw : D.wt1 (vec 8 x)=4) :
    6≤D.wt2 (vec 8 x) ∧ 6≤D.wt3 (vec 8 x) :=
  FlagFour.tight_four_opposite_weights hr D hD x hx hw
#print axioms opposite_weights
end Sl3Rank.ParentLowActual
"""
 source.write_text(text)
 paths=[ram,REPO/"lean/.lake/build/lib/lean",DEFAULT_MATHLIB/".lake/build/lib/lean"]
 paths+=sorted((DEFAULT_MATHLIB/".lake/packages").glob("*/.lake/build/lib/lean"))
 env=dict(os.environ,PATH=str(DEFAULT_LEAN)+":"+os.environ["PATH"],LEAN_PATH=":".join(map(str,paths)),TMPDIR=str(ram))
 out=REPO/"results/sl3_F_2/flag_low_profiles18/parent_audit.json";out.parent.mkdir(parents=True,exist_ok=True)
 report=dict(status="RUNNING",started_utc=utc(),parent_auditor_sha256=sha(Path(__file__)),parent_source_sha256=sha(source),
  formal_inventories=inventories,source_files_checked=len(sources),global_rank_claim=None,production_admitted=False)
 began=time.monotonic()
 try:
  result=subprocess.run(["taskset","-c","12",str(DEFAULT_LEAN/"lean"),"-j","1","-R",str(ram),str(source)],
   cwd=REPO,env=env,capture_output=True,text=True,timeout=120)
  output=result.stdout+result.stderr;assert result.returncode==0 and "sorryAx" not in output,output
  axiom_sets=[set(v.strip() for v in g.split(",")) for g in re.findall(r"depends on axioms: \[([^]]+)\]",output)]
  expected={"propext","Classical.choice","Quot.sound","Sl3Rank.Sl3.verify_E12_t12._native.native_decide.ax_1_1"}
  assert len(axiom_sets)==6 and all(s==expected for s in axiom_sets),output
  for name,pin in inventories.items():assert sha(REPO/name)==pin
  for name,pin in sources.items():assert sha(REPO/name)==pin
  report.update(status="ACTUAL_FLAG_LOW_PROFILES_4_6_7_8_AND_TIGHT4_CONSEQUENCES_EXACT4_PARENT_PASS",Lean_exit_code=0,
   Lean_output=output,qualified_axioms=sorted(expected),new_native_premises=0,
   actual_ordinary_r_le18=True,all21_FLAG_inputs=True,zero_and_repeated_factors_allowed=True,
   excluded_profiles=[[5,k,5] for _,k,_ in PACKAGES],weight4_forces_all3_radical_live14=True,
   weight4_forces_both_opposite_point_weights_ge6=True,remaining_weight9_and_final_no5_formal_pending=True)
 except BaseException as error:report.update(status="FAILED",error=repr(error));raise
 finally:
  report.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-began,6));out.write_text(json.dumps(report,indent=2)+"\n")
 print(json.dumps({k:v for k,v in report.items() if k not in ("Lean_output","formal_inventories")},indent=2))
if __name__=="__main__":main()
