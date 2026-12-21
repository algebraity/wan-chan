"""Read-only final Upper8 model/artifact and streamed whole-CNF review."""
from pathlib import Path
from collections import Counter
import ast,fcntl,hashlib,json,os,re,sys,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
PRIMARY='0ad39a626e722cfe9f6d94ba50f7b6859b3bddba995452aad3d9027a9781ce8b'
MANIFEST='df596c0106f6fb96b5abbc0392ea17bf132628a891d4f708a608087a92c0d952'
REPRO='a939e643bab4d2b416d96ab11901747327e872bdd9a49b894aa5e5202a1b44d3'
STD={'propext','Quot.sound','Classical.choice'};PRE='Sl3Rank.Sat.Sem12UpperEightLive12FreshCapacity.'
def sha(p):
 h=hashlib.sha256()
 with Path(p).open('rb')as f:
  for block in iter(lambda:f.read(1<<20),b''):h.update(block)
 return h.hexdigest()
def main():
 start=time.monotonic();own=sha(__file__);pins={}
 def canonical(p):
  q=Path(p)
  try:return str(q.relative_to(ROOT))if q.is_absolute()else str(q)
  except ValueError:return str(q)
 def pin(p,h):
  p=canonical(p)
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 pin(str((L/'verification.json').relative_to(ROOT)),PRIMARY);d=json.loads((L/'verification.json').read_text())
 assert d['status']=='UNCONDITIONAL_RAW_ONLY_ACTUAL_SEM_UPPER8_LIVE12_MODEL_EXACT_FULL_CNF_LEAN_PASS'and d['new_native_premises']==0 and d['fresh_sources_compiled']==0 and d['reused_successful_source_objects']==4
 for field,table in d.items():
  if isinstance(table,dict)and(field.endswith('hashes')or field=='admitted_packet_pins'):
   for p,h in table.items():
    if isinstance(h,str)and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
 manifest=ROOT/'.work/sl3_F_2/admitted_tau18.json';pin(str(manifest.relative_to(ROOT)),MANIFEST);before=manifest.read_bytes();admitted=json.loads(before);assert len(admitted)==20
 emitter=json.loads((H/'independent_audit.json').read_text());pin(str((H/'independent_audit.py').relative_to(ROOT)),'0854f526d08806813b6828add5ad601c175f012c8b478aac72dd10ed1a345c83');pin(str((H/'independent_audit.json').relative_to(ROOT)),'185ed40f774536d683c69e0caf6ff65b3e1d20b74405df4dd9ff9738729f9ea5')
 actual=json.loads((ROOT/'lean/sl3_F_2/semisimple_minimal12_point_upper8_18/verification.json').read_text());old=json.loads((ROOT/'lean/sl3_F_2/sem12_point5_live12_fresh_capacity18/verification.json').read_text())
 APPEND=STD|{f'Sl3Rank.PC.cert_{i}._native.native_decide.ax_1_1'for i in range(70)}|{'Sl3Rank.Sl3.verify_E12_t12._native.native_decide.ax_1_1'}
 CONDITIONAL=set(old['exact_public_axiom_gates']['Sl3Rank.Sat.Sem12PointFiveLive12FreshCapacity.encode_sat']);UNCONDITIONAL=set(old['qualified_axioms'])
 assert set(actual['qualified_axioms'])==APPEND and len(APPEND)==74 and len(CONDITIONAL)==76 and len(UNCONDITIONAL)==127
 expected={PRE+'lowPoint_spec':STD,PRE+'pointCircuit_spec':STD,PRE+'actual_scoped_guard':APPEND,PRE+'append_spec':APPEND,PRE+'encode_sat':CONDITIONAL,'Sl3Rank.Sl3.RamSemUpperEightLive12.model_unconditional':UNCONDITIONAL}
 assert {n:set(v)for n,v in d['exact_public_axiom_gates'].items()}==expected and set(d['qualified_actual_append_axioms'])==APPEND and set(d['qualified_axioms'])==UNCONDITIONAL
 printed={};census=Counter();persistent=0;ephemeral=0
 for name,r in d['rebuilt_objects_and_logs'].items():
  pin(r['log_path'],r['log_sha256']);log=(ROOT/r['log_path']).read_text();assert 'error:'not in log and 'sorryAx'not in log
  parsed={n:{x.strip()for x in aa.split(',')if x.strip()}for n,aa in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)}
  for n in re.findall(r"'([^']+)' does not depend on any axioms",log):parsed[n]=set()
  for n,aa in parsed.items():assert n not in printed and aa==expected[n];printed[n]=aa;census[len(aa)]+=1
  if name!='UnconditionalFinal':
   pin(r['source'],r['source_sha256']);pin(r['olean_path'],r['olean_sha256']);text=Path(r['source']).read_text();assert not re.search(r'\b(sorry|axiom|admit|native_decide)\b',text)
   assert set(parsed)==set(re.findall(r'#print axioms ([\w.]+)',text));persistent+=1
  else:assert not Path(r['source']).exists()and not Path(r['olean_path']).exists();ephemeral+=1
 assert printed==expected and persistent==4 and ephemeral==1
 progresspath=ROOT/'.work/agent3/sem12_upper8_live12_model_fresh2/accepted_source_progress.json';progress=json.loads(progresspath.read_text());assert set(progress['rebuilt_objects_and_logs'])=={'CNF','Points','Semantics','Main'}
 for n,r in progress['rebuilt_objects_and_logs'].items():assert r==d['rebuilt_objects_and_logs'][n]
 # Reconstruct the removed final source from its exact pinned producer AST.
 # This does not import or execute the reproducer or compile any source.
 producer=ROOT/'code/sl3_F_2/verify_sem12_upper8_live12_fresh_capacity18_lean_ram.py';assert sha(producer)==REPRO;tree=ast.parse(producer.read_text())
 nodes=[n.args[0]for n in ast.walk(tree)if isinstance(n,ast.Call)and isinstance(n.func,ast.Attribute)and n.func.attr=='write_text'and n.args and isinstance(n.args[0],ast.JoinedStr)]
 assert len(nodes)==1;final=d['rebuilt_objects_and_logs']['UnconditionalFinal'];parts=[]
 for node in nodes[0].values:
  if isinstance(node,ast.Constant):parts.append(node.value)
  else:assert isinstance(node,ast.FormattedValue)and ast.unparse(node.value)=='dump';parts.append(str(Path(final['source']).parent/'full.cnf'))
 reconstructed=''.join(parts);assert hashlib.sha256(reconstructed.encode()).hexdigest()==final['source_sha256']
 for token in ['import Final','import BlockedLiftsFinal','import sl3_F_2.sem12_upper8_live12_fresh_capacity18.Main','RamAffineCap12.unsat','RamBlockedLifts18.unsat','RamRank18.rank_tau_ge_18','theorem model_unconditional','s.defs.size','s.clauses.toList','IO.FS.writeFile']:assert token in reconstructed
 assert not re.search(r'\b(sorry|axiom|admit|native_decide)\b',reconstructed)
 # Read-only holder identity/seal checks and exact small packet hashes.
 holderchecks=0
 for holder in d['existing_sealed_prefix_holders'].values():
  stat=Path('/proc')/str(holder['holder_pid'])/'stat';assert int(stat.read_text().rsplit(') ',1)[1].split()[19])==holder['holder_start_ticks']and not Path(holder['release_file']).exists()
  fd=os.open(holder['packet_path'],os.O_RDONLY)
  try:assert fcntl.fcntl(fd,fcntl.F_GET_SEALS)==holder['memory_seals']==15
  finally:os.close(fd)
  assert sha(holder['packet_path'])==holder['packet_sha256'];holderchecks+=1
 assert holderchecks==2
 # Stream two exact Python encodings in RAM. No full CNF disk/tmpfs dump,
 # existing CNF holder, proof descriptor or solver log is opened here.
 sys.path.insert(0,str(ROOT/'code/sat'));sys.path.insert(0,str(ROOT/'code/verification'));sys.path.insert(0,str(ROOT/'code/sl3_F_2'))
 import check_centralizer as cc
 from sl3 import TAU
 import sem12_upper8_live12_fresh_capacity18 as suffix
 cc.TERMS=18;base=cc.encode(TAU);assert(base.n,len(base.clauses))==(225133,667195)
 prefixhash=hashlib.sha256(b'p cnf 1235953 3401743\n');fullhash=hashlib.sha256(b'p cnf 1282879 3513931\n');prefixbytes=len(b'p cnf 1235953 3401743\n');fullbytes=len(b'p cnf 1282879 3513931\n');clauses=0
 def emit(clause,both=True):
  nonlocal prefixbytes,fullbytes,clauses
  blob=(' '.join(map(str,clause))+' 0\n').encode();fullhash.update(blob);fullbytes+=len(blob)
  if both:prefixhash.update(blob);prefixbytes+=len(blob)
  clauses+=1
 for c in base.clauses:emit(c)
 n=base.n;del base
 for row in admitted:
  p=Path(row['clauses_file']);assert sha(p)==row['clauses_sha256'];packet=json.loads(p.read_bytes());assert packet['start_var']==n;n=packet['variables']
  for c in packet['clauses']:emit(c)
 assert(n,clauses)==(1235953,3401743)and prefixhash.hexdigest()==d['prefix_CNF_sha256']=='8b1ad88603291b17f14b4ceb9826b10b7a3fb970d63cc52e08851573a7ca7de1'
 tail,counts,origins=suffix.build();assert counts==d['counts']==emitter['counts']and len(origins)==84
 tailhash=hashlib.sha256()
 for c in tail.clauses:tailhash.update((' '.join(map(str,c))+' 0\n').encode());emit(c,False)
 assert tailhash.hexdigest()==d['suffix_DIMACS_sha256']==emitter['suffix_dimacs_body_sha256']
 assert tail.n==d['full_variables']==1282879 and clauses==d['full_clauses']==3513931 and fullbytes==d['full_CNF_bytes']==78040955
 assert fullhash.hexdigest()==d['full_CNF_sha256']=='a67c0f7b559a8f4e30a4fa6fde48cf2f0aef73e2681e7ae7bbc225da48bebc03'and d['lean_python_byte_identical']
 for token in ['counterRows neg 10','counterRows neg 7','counterRows l.1 13']:
  assert token in (L/'CNF.lean').read_text()
 sem=(L/'Semantics.lean').read_text();maintext=(L/'Main.lean').read_text()
 assert 'actual_sem_all_modes_live12_own_point_le_eight'in sem and 'subspaceLive D.a'in sem and 'subspaceLive D.b'in sem and 'subspaceLive D.c'in sem
 assert 'let E := D.reindex π'in maintext and 'Tuple.sort key'in maintext and 'hmin : 18≤tau.rank'in maintext
 assert d['all_CNF_bytes_tmpfs_only']and d['owned_tmpfs_dump_removed']and not d['production_admitted']and not d['production_changed']and not d['intrinsic_SEM_rank13_claim']and not d['actual_whole_SEM12_completion_exclusion_proved']
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 assert manifest.read_bytes()==before and sha(__file__)==own
 out=dict(status='SEPARATE_ACTUAL_SEM_LIVE12_UPPER8_MODEL_ARTIFACT_AND_WHOLE_BYTE_INTERFACE_REVIEW_PASS',audit_source_sha256=own,primary_receipt_sha256=PRIMARY,reproducer_source_sha256=REPRO,authenticated_unique_source_object_log_input_RAM_and_packet_pins=len(pins),accepted_persistent_new_sources=4,persistent_objects_reused_without_build=True,exact_public_axiom_gates=6,exact_axiom_count_census=dict(census),actual_append_axioms=74,conditional_prefix_axioms=76,unconditional_axioms=127,new_native_premises=0,
  removed_task_owned_final_source_reconstructed_from_pinned_producer_and_hash_matched=True,removed_ephemeral_final_object_not_falsely_claimed_reauthenticated=True,accepted_final_log_and_exact_axioms_authenticated=True,
  original_full_factors_same_mode_center_and_sorted_whole_term_model_extension_read=True,positive_only_counter_semantics_and_raw432_new_only_emitter_separate_PASS=True,all20_prefix_packets_and_unchanged_manifest_authenticated=True,read_only_existing_packet_holder_identity_and_seal_checks=holderchecks,
  independently_streamed_prefix_full_DIMACS_sha256=prefixhash.hexdigest(),independently_streamed_full_DIMACS_sha256=fullhash.hexdigest(),full_variables=tail.n,full_clauses=clauses,full_bytes=fullbytes,suffix_DIMACS_sha256=tailhash.hexdigest(),
  no_Lean_build_subject_reproducer_exporter_solver_or_admission_run=True,no_CNF_or_proof_history_written=True,no_existing_proof_or_search_stream_opened=True,all_frozen_bytes_and_production_manifest_preserved=True,actual_whole_SEM12_excluded=False,production_admitted=False,global_rank_claim=None,extension_field_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_model_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
