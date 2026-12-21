"""Root mathematical-review and full primary/peer replay of ten completed SEM packages."""
import hashlib,json,subprocess,sys,time
from pathlib import Path
from ram_cdcl import REPO,utc
SPECS = [('semisimple_minimal12_inside_full_rank18', '8c2b165ff12350246ab333b3cb2c398db565e22e167471d8b7ad375fd8f1e938', '1d4eb7eaa0e68fa669903b8b69a333fece67ba1c1c58814a8b090511f9bd8934', 'independent_audit.py', '772eda390b598fd7e9291d42b8307e03f2c6031e326578ce65a012a35960e6ba'), ('semisimple_minimal12_tight4_fullspan18', '16b4a134a713f2e940ef9fa3ee5b550e827adacb4365fe0ac459fdf192891f55', '13cee6756e79253200d1496c92b012f6758085d763453c68525393fa6be646e3', 'analytic_independent_audit.py', 'b223da013c8ff6ea0c49e982831d3bfe2a86c169eaae062042a5e1b0482246e2'), ('semisimple_minimal12_point_upper8_18', '82f19b45ae054c4ecdcf19a4c33f3502ff558fde6b8c7c8a4225b2403c0b9edd', '554ebadbf79894fb7cbe8451049034552e83c652fb70890edb3507aa9227e125', 'independent_audit.py', 'a3aa4088f04bf6c17ff8c46439061df25dba28588a18950e5b7f50ff7edac46e'), ('semisimple_centralizer_rank12_witness', '4b105ed58784178136d74902167fbc4b146da1c88e1c09816d47db0dc238f9db', '165949ea64216bcc273f0204d19efe1a876626dc0fb247abba88fe4fd45c1b86', 'independent_audit.py', '1c1555c19dff2e60139b338c4c5ba2afe0297ddc510b030e31273386736f612d'), ('sem12_three_FLAG4_obstruction18', 'b90ba01d83affa4da417c405e0685d4d407cffd90316c3100efabec59cadb6aa', '11d69cf009b0e3a8d007707d9ac12673e6c865bf25cfc4a481ec0cc9b02215c9', 'independent_audit.py', '12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'), ('semisimple_minimal12_active_lines18', 'd1e80a4b309e20ca38d98a9478d75cd8a6681ad509bb7b26f9cf40ac1835c851', '8c2dd0ebb9cc705168992b932b3f743181725668af39882f58107519c6cce20f', 'independent_audit.py', '3b526e9a8016fb8445b0c36817c294081a4161729ac236b58b75a28a3f27c8c6'), ('semisimple_minimal12_outside_rankone18', 'e89d273485d171a2f3389c311ba0a640c6fbe7ccf116fe62508db3d52f2bf914', '4e5636eb261192f288601b8d89e29174bf7b41b844b8acdb213ba7e141f1c57d', 'analytic_independent_audit.py', '5cd2a00ca0330160e2c829eddc24042d7a004bc6d9a77b728e3f720bc1b15516'), ('semisimple_minimal12_tight4_remainder_ranks18', '85ad5396b4434e4ba87387be1649667f2186c780270654b20d6375a502ac9b61', '8fefae15dbc1a00c77a769a32d6f4397b479d209753f1c95cc6bf79d37e5f41b', 'analytic_independent_audit.py', 'b22a77ddcb57d065521f5edd2b753dde4219ec9b90c1a582add533a1b1699d9a'), ('semisimple_near5_outside_double_restriction18', '35be5648e66f3b8a7e049b432c697d1c09cb2931bbeb752eec9964b6fa12ac08', '6641048a0fd79fcd6bef02c9b86ee99ddb6da23c0ae4c93b72ea8017ad41a8b1', 'analytic_independent_audit.py', '1fa7fac762befb5e4c21fd24a18edab474f932865f3c9b5ea3cbd3db9a2cf1ce'), ('semisimple_three_FLAG_tight_supports18', '0d1d28e3d4dfcfcf79f1fdb989abc5d56ce4f535f3c4eae404ae4cfe573fb0c1', '89c24c8aaac0526062148b57623afdeef945c1ec9dabf093a7141ca84f49a5a8', 'analytic_independent_audit.py', 'e9eaf03196305fdefca26a3fca289695c903a56929d51840b625839a530281ff')]

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def semantic(value):
 if isinstance(value,dict):return {k:semantic(v) for k,v in value.items() if k not in {"seconds","elapsed_s"}}
 if isinstance(value,list):return [semantic(v) for v in value]
 return value

def main():
 root=REPO/"proofs/sl3_F_2"
 for name,data,primary,peer,peerpin in SPECS:
  for f,pin in [("data.json",data),("verify.py",primary),(peer,peerpin)]:assert sha(root/name/f)==pin
 preserved={p:p.read_bytes() for name,*_ in SPECS for p in (root/name).glob("*.json") if p.name!="data.json"}
 all_reports=[];began=time.monotonic()
 try:
  for name,data,primary,peer,peerpin in SPECS:
   base=root/name;started=utc();st=time.monotonic();values={}
   for script,receipt in [("verify.py","verification.json"),(peer,peer.replace(".py",".json"))]:
    old=json.loads(preserved[base/receipt])
    run=subprocess.run(["taskset","-c","18",sys.executable,"-B",str(base/script)],cwd=REPO,
     capture_output=True,text=True,timeout=90)
    assert run.returncode==0,(name,script,run.stdout,run.stderr)
    value=json.loads(run.stdout);assert "PASS" in value["status"]
    assert semantic(value)==semantic(old),(name,script,"semantic receipt changed")
    assert value.get("solver_calls",0)==0
    values[script]=value
    # Restore each historical receipt before any dependent module is replayed.
    (base/receipt).write_bytes(preserved[base/receipt])
   for f,pin in [("data.json",data),("verify.py",primary),(peer,peerpin)]:assert sha(base/f)==pin
   report=dict(status="ANALYTIC_INDEPENDENT_AND_ROOT_FULL_REPLAY_PASS_LEAN_PENDING",started_utc=started,
    stopped_utc=utc(),elapsed_s=round(time.monotonic()-st,6),pins={"data.json":data,"verify.py":primary,peer:peerpin},
    primary=values["verify.py"],independent=values[peer],mathematical_argument_read_and_reviewed=True,
    semantic_receipts_unchanged=True,original_frozen_receipts_preserved=True,solver_calls=0,
    formal_composition_pending=True,production_admitted=False,global_rank_claim=None,
    parent_auditor_sha256=sha(Path(__file__)))
   out=REPO/"results/sl3_F_2"/name/"parent_audit.json";out.parent.mkdir(parents=True,exist_ok=True)
   out.write_text(json.dumps(report,indent=2)+"\n");all_reports.append({"directory":name,"parent_audit_sha256":sha(out),"elapsed_s":report["elapsed_s"]})
   print(json.dumps({"package":name,"status":report["status"],"elapsed_s":report["elapsed_s"]}),flush=True)
  assert all(p.read_bytes()==b for p,b in preserved.items())
  out=REPO/"results/sl3_F_2/campaign_20261015/SEM_completed_replay.json"
  out.write_text(json.dumps(dict(status="TEN_SEM_PACKAGES_ROOT_FULL_REPLAY_PASS_LEAN_PENDING",packages=all_reports,
   elapsed_s=round(time.monotonic()-began,6),stopped_utc=utc(),frozen_receipts_preserved=True,
   global_rank_claim=None,SEM12_full_exclusion=False,production_admitted=False),indent=2)+"\n")
 finally:
  for p,b in preserved.items():p.write_bytes(b)
if __name__=="__main__":main()
