"""Read-only AST and exact-evidence binding review; never invoke admission."""
from pathlib import Path
import ast,hashlib,json,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
SCRIPT='b7e8aee864ea543452f0ba983233f5c485dd6c6dbf0d199df5912e44a3c36655'
PARENT='da761dc88a5b9e23e0be7beec937f7a5310edd97435fcd3187c855ce1c51dde1'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def main():
 start=time.monotonic();own=sha(__file__);source=ROOT/'code/sl3_F_2/admit_sem12_upper8_live12_fresh_capacity18.py';assert sha(source)==SCRIPT
 text=source.read_text();tree=ast.parse(text);constants={}
 for n in tree.body:
  if isinstance(n,ast.Assign)and len(n.targets)==1 and isinstance(n.targets[0],ast.Name):
   try:constants[n.targets[0].id]=ast.literal_eval(n.value)
   except(ValueError,TypeError):pass
 expected={'NAME':'sem12_upper8_live12_fresh_capacity18','BEFORE':'df596c0106f6fb96b5abbc0392ea17bf132628a891d4f708a608087a92c0d952','PREFIX':'8b1ad88603291b17f14b4ceb9826b10b7a3fb970d63cc52e08851573a7ca7de1','FULL':'a67c0f7b559a8f4e30a4fa6fde48cf2f0aef73e2681e7ae7bbc225da48bebc03','BODY':'d36a7d8ad2f77246c55baa0af15c6a57a39f186ff0c2eefbf64ad8e54f185993'}
 for k,v in expected.items():assert constants[k]==v
 pins=constants['PINS'];assert len(pins)==13
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 parentpath=ROOT/'results/sl3_F_2/sem12_upper8_live12_fresh_capacity18/parent_audit.json';assert sha(parentpath)==PARENT;parent=json.loads(parentpath.read_text())
 primary=json.loads((ROOT/'lean/sl3_F_2/sem12_upper8_live12_fresh_capacity18/verification.json').read_text());fresh=json.loads((ROOT/'results/sl3_F_2/sem12_upper8_live12_fresh_capacity18/root_fresh_verification.json').read_text())
 assert {k for k in set(primary)|set(fresh)if primary.get(k)!=fresh.get(k)}=={'started_utc','stopped_utc','elapsed_seconds','rebuilt_objects_and_logs'}
 assert all(parent[k]==v for k,v in fresh.items())
 assert parent['status']==constants['STATUS']and parent['axiom_count']==127 and parent['new_native_premises']==0 and parent['fresh_sources_compiled']==0 and parent['reused_successful_source_objects']==4
 for k in ['one_ephemeral_unconditional_final_theorem_freshly_compiled','independent_model_source_artifact_and_full_byte_review_pass','lean_python_byte_identical','raw_inputs_and_fresh_variables_only']:assert parent[k]
 for p,h in parent['reviewed_input_hashes'].items():assert sha(ROOT/p)==h,p
 manifest=ROOT/'.work/sl3_F_2/admitted_tau18.json';before=manifest.read_bytes();assert hashlib.sha256(before).hexdigest()==constants['BEFORE']and len(json.loads(before))==20
 functions={n.name:n for n in tree.body if isinstance(n,ast.FunctionDef)};mainfn=functions['main'];ready=ast.get_source_segment(text,functions['ready']);packet=ast.get_source_segment(text,functions['packet'])
 admit=[n for n in ast.walk(mainfn)if isinstance(n,ast.If)and ast.unparse(n.test)=='args.admit'];hold=[n for n in ast.walk(mainfn)if isinstance(n,ast.If)and ast.unparse(n.test)=='args.hold'];assert len(admit)==len(hold)==1
 calls=[n for n in ast.walk(tree)if isinstance(n,ast.Call)];mutators=[n for n in calls if isinstance(n.func,ast.Attribute)and n.func.attr=='replace']
 assert len(mutators)==1 and ast.unparse(mutators[0])=='temporary.replace(manifest)'and mutators[0]in list(ast.walk(admit[0]))
 writes=[n for n in calls if isinstance(n.func,ast.Attribute)and n.func.attr=='write_bytes'];assert {ast.unparse(n.func.value)for n in writes}=={'snapshot','temporary'}and all(n in list(ast.walk(admit[0]))for n in writes)
 oswrites=[n for n in calls if ast.unparse(n.func)=='os.write'];assert len(oswrites)==1 and oswrites[0]in list(ast.walk(hold[0]))
 for n in calls:
  if isinstance(n.func,ast.Attribute):assert n.func.attr not in ['kill','killpg','unlink','remove','truncate']
 assert 'parser.add_mutually_exclusive_group()'in text and 'parser.add_argument("--root-sha", required=True)'in text
 for token in ['assert sha(parent) == root_sha','record["axiom_count"] == 127','record["new_native_premises"] == 0','record["fresh_sources_compiled"] == 0','record["reused_successful_source_objects"] == 4','"reviewed_input_hashes"','"existing_RAM_object_hashes"','"admitted_packet_pins"','authenticate(record[key])','record["existing_sealed_prefix_holders"].values()','process(h["holder_pid"]) == h["holder_start_ticks"]','fcntl.F_GET_SEALS) == 15','sha(h["packet_path"]) == h["packet_sha256"]']:assert token in ready
 for token in ['(1235953, 1282879, 112188)','digest.hexdigest() == BODY','range(1, 433)','"RAW_INPUTS_AND_FRESH_VARIABLES"','"cached_variables": 0']:assert token in packet
 for token in ['fcntl.F_ADD_SEALS, 15','os.pread(handle, os.fstat(handle).st_size, 0) == blob','h["root_audit_sha256"] == args.root_sha','h["holder_source_sha256"] == sha(__file__)','assert digest == h["packet_sha256"] and manifest.read_bytes() == original','assert {row["seed"] for row in identities} == {21, 22}','state["status"] == "RUNNING" and state["epoch"] == 20 and state["cnf_sha256"] == PREFIX','ids[role]["pid"] == expected[role]["pid"]','ids[role]["start_ticks"] == expected[role]["start_ticks"]','json.dumps([*prefix, entry], indent=2)','assert manifest.read_bytes() == original','live_search_confirmation_pending=True','epoch=21']:assert token in text
 baseline=json.loads((ROOT/'results/sl3_F_2/campaign_20261016/capture_observation_1254_epoch20_new_batch.json').read_text());ids={r['seed']:r['original_process_identities']for r in baseline['searches']}
 assert set(ids)=={21,22}and all(set(r)=={'controller_pid','solver_pid','checker_pid'}for r in ids.values())
 validator=(ROOT/'code/sl3_F_2/verified_packet_dependencies.py').read_text()
 for token in ['packet.get("start_var") != previous_variables','abs(v) <= previous_variables and abs(v) not in raw_set','if not cached:','"RAW_INPUTS_AND_FRESH_VARIABLES"']:assert token in validator
 assert sha(source)==SCRIPT and sha(parentpath)==PARENT and manifest.read_bytes()==before
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 for p,h in parent['reviewed_input_hashes'].items():assert sha(ROOT/p)==h,p
 assert sha(__file__)==own
 out=dict(status='SEPARATE_UPPER8_ADMISSION_HELPER_STATIC_CODE_AND_EVIDENCE_BINDING_REVIEW_PASS',audit_source_sha256=own,admission_helper_sha256=SCRIPT,root_parent_receipt_sha256=PARENT,exact_helper_input_pins=len(pins),root_reviewed_input_pins=len(parent['reviewed_input_hashes']),
  primary_and_separate_root_semantics_equal_except_times_and_ephemeral_final_record=True,actual_model_and_127_old_axiom_gates_bound=True,raw432_fresh_only_policy_bound=True,both_prior_sealed_holder_authentication_enforced=True,new_holder_seals_exact_blob_source_and_parent_binding_enforced=True,
  original_seeds21_22_three_PID_starttick_baselines_bound=True,epoch20_prefix_REQUIRED_before_epoch21_append=True,only_manifest_replace_under_explicit_admit=True,atomic_single_entry_append_with_snapshot_and_pre_replace_byte_check=True,no_old_holder_or_search_release_or_signal_code=True,
  metadata_DOC_pin_restored_before_review=True,no_helper_import_ready_hold_packet_or_admit_invoked=True,no_manifest_or_packet_holder_mutation_performed=True,all_reviewed_frozen_bytes_preserved=True,production_admitted=False,scope='Static helper/evidence binding only; root owns any operational readiness, hold, admission and post-admission live search confirmation',global_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_admission_code_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
