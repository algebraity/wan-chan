"""Actual original-factor narrow upper8 guard and exact whole CNF, RAM only."""
import argparse,fcntl,hashlib,json,os,re,subprocess,sys,tempfile,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc

NAME='sem12_upper8_live12_fresh_capacity18'
REL=Path('lean/sl3_F_2')/NAME
PRE='Sl3Rank.Sat.Sem12UpperEightLive12FreshCapacity.'
MANIFEST_SHA='df596c0106f6fb96b5abbc0392ea17bf132628a891d4f708a608087a92c0d952'
PREFIX_CNF='8b1ad88603291b17f14b4ceb9826b10b7a3fb970d63cc52e08851573a7ca7de1'
OLD=Path('lean/sl3_F_2/sem12_point5_live12_fresh_capacity18/verification.json')
OLD_SHA='573bc4f4874b276f5a982fc12b5d8967c6a67d9c4bc740ec3ce0fce519687d0c'
ACTUAL=Path('lean/sl3_F_2/semisimple_minimal12_point_upper8_18/verification.json')
ACTUAL_SHA='9464b4a7780781993153366065a253760204b62b57d7acd48ced5f725d629720'

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--ram',type=Path,required=True)
 ap.add_argument('--output',type=Path,required=True);ap.add_argument('--result',type=Path,required=True)
 ap.add_argument('--cpu',type=int,default=48);ap.add_argument('--reuse',type=Path);ap.add_argument('--final-memory-mb',type=int,default=6000);ap.add_argument('--wait-headroom',action='store_true')
 a=ap.parse_args();output=ROOT/a.output;destination=ROOT/a.result
 assert not output.exists()and not destination.exists()
 assert a.final_memory_mb in [6000,12000]
 def headroom(required):
  while True:
   available=int(next(l.split()[1]for l in Path('/proc/meminfo').read_text().splitlines()if l.startswith('MemAvailable:')))/1024**2
   if available>=required:return available
   assert a.wait_headroom,available
   print('WAIT_DIRECT_HEADROOM',round(available,3),'required',required,flush=True)
   time.sleep(10)
 headroom(32 if a.final_memory_mb==12000 else 26)
 for proc in Path('/proc').iterdir():
  if not proc.name.isdigit():continue
  try:
   args=(proc/'cmdline').read_bytes().split(b'\0')
   assert not(args[0].endswith(b'/bin/lean')and os.sched_getaffinity(int(proc.name))=={a.cpu}),str(proc)
  except(FileNotFoundError,ProcessLookupError,PermissionError):pass
 manifest=ROOT/'.work/sl3_F_2/admitted_tau18.json';manifest_bytes=manifest.read_bytes()
 assert hashlib.sha256(manifest_bytes).hexdigest()==MANIFEST_SHA
 prefix=json.loads(manifest_bytes);assert len(prefix)==20 and prefix[-1]['name']=='sem12_point5_live12_fresh_capacity18'
 support={};objects={};prior={}
 def pin(p,h):
  if p in support:assert support[p]==h,p
  support[p]=h
 for path,digest in [(OLD,OLD_SHA),(ACTUAL,ACTUAL_SHA),(Path('lean/sl3_F_2/semisimple_minimal12_high_point_exception18/verification.json'),'60b675792ea65c70e39e8bc8468fdbf57b5c5b6bc3eb6d3c3d1e44faf62f9f28')]:
  assert sha(ROOT/path)==digest;prior[str(path)]=digest;d=json.loads((ROOT/path).read_text())
  assert d['status'].endswith('LEAN_PASS')and d['new_native_premises']==0
  for key,table in d.items():
   if key.endswith('hashes')and isinstance(table,dict):
    for p,h in table.items():
     if isinstance(h,str):pin(p,h)
  for key,item in d['rebuilt_objects_and_logs'].items():
   if key=='UnconditionalFinal':continue
   source=item.get('source',key);source=str(Path(source).relative_to(ROOT))if Path(source).is_absolute()else source
   op=item['olean_path'];op=str(Path(op).relative_to(ROOT))if Path(op).is_absolute()else op
   pin(op,item['olean_sha256']);pin(item['log_path'],item['log_sha256']);objects[source]=op
 old=json.loads((ROOT/OLD).read_text());actual=json.loads((ROOT/ACTUAL).read_text())
 allowed=set(old['qualified_axioms']);append_axioms=set(actual['qualified_axioms'])
 conditional=set(old['exact_public_axiom_gates']['Sl3Rank.Sat.Sem12PointFiveLive12FreshCapacity.encode_sat'])
 assert len(allowed)==127 and len(append_axioms)==74 and len(conditional)==76
 ram_pins={str(a.ram/f):sha(a.ram/f)for f in ['Final.olean','BlockedLiftsFinal.olean']}
 holders={}
 for name in ['flag_no5_live14_fresh_capacity18','sem12_point5_live12_fresh_capacity18']:
  path=ROOT/'results/sl3_F_2'/name/'packet_holder.json';holders[name]=json.loads(path.read_text());pin(str(path.relative_to(ROOT)),sha(path))
 def holders_ok():
  for holder in holders.values():
   stat=Path('/proc')/str(holder['holder_pid'])/'stat'
   assert int(stat.read_text().rsplit(') ',1)[1].split()[19])==holder['holder_start_ticks']
   fd=os.open(holder['packet_path'],os.O_RDONLY)
   try:assert fcntl.fcntl(fd,fcntl.F_GET_SEALS)==holder['memory_seals']==15
   finally:os.close(fd)
   assert sha(Path(holder['packet_path']))==holder['packet_sha256']
 holders_ok()
 for p,h in support.items():assert sha(ROOT/p)==h,p
 sources=[ROOT/REL/(s+'.lean')for s in ['CNF','Points','Semantics','Main']]
 pins=closure(sources[-1]);own={str(p.relative_to(ROOT))for p in sources};cache=ROOT/'lean/.lake/build/lib/lean'
 extra_final_sources=set();todo=[a.ram/'Final.lean',a.ram/'BlockedLiftsFinal.lean'];seen=set()
 while todo:
  path=todo.pop()
  if path in seen:continue
  seen.add(path);ram_pins[str(path)]=sha(path)
  obj=path.with_suffix('.olean')
  if obj.exists():ram_pins[str(obj)]=sha(obj)
  for module in re.findall(r'^import ([\w.]+)$',path.read_text(),re.M):
   rel=Path(*module.split('.')).with_suffix('.lean');rp=a.ram/rel;sp=ROOT/'lean'/rel
   if rp.is_file():todo.append(rp)
   elif sp.is_file():
    extra=closure(sp);extra_final_sources.update(extra);pins.update(extra)
 suffix_objects={}
 for p,h in support.items():
  if p.endswith('.olean')and'/sl3_F_2/'in p:
   source='lean/sl3_F_2/'+p.rsplit('/sl3_F_2/',1)[1][:-6]+'.lean';suffix_objects.setdefault(source,p)
 for source in pins:
  if source in own or not source.startswith('lean/sl3_F_2/'):continue
  assert source in extra_final_sources or(source in support and pins[source]==support[source]),source
  if source not in objects:
   if source in suffix_objects:objects[source]=suffix_objects[source]
   else:
    obj=ROOT/'.work/agent3/sem12_actual_upper8_fresh/lib'/Path(source).relative_to('lean').with_suffix('.olean')
    if obj.exists():
     obj=obj.resolve();known=str(obj.relative_to(ROOT));assert source in extra_final_sources or(known in support and sha(obj)==support[known]),source
    else:obj=cache/Path(source).relative_to('lean').with_suffix('.olean')
    assert obj.exists(),obj
    objects[source]=str(obj.relative_to(ROOT));pin(objects[source],sha(obj))
 output.mkdir(parents=True);lib=output/'lib';lib.mkdir()
 for source,obj in objects.items():
  p=lib/Path(source).relative_to('lean').with_suffix('.olean');p.parent.mkdir(parents=True,exist_ok=True);p.symlink_to(ROOT/obj)
 (lib/'sl3_F_2'/NAME).mkdir(parents=True,exist_ok=True)
 for p in(cache/'sl3_F_2').iterdir():
  q=lib/'sl3_F_2'/p.name
  if not q.exists():q.symlink_to(p)
 cached={}
 for source in pins:
  if source in own or source in objects:continue
  p=cache/Path(source).relative_to('lean').with_suffix('.olean');assert p.exists(),p;cached[str(p.relative_to(ROOT))]=sha(p)
 tools={str(p.relative_to(ROOT)):sha(p)for p in [Path(__file__),ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py',ROOT/'code/sl3_F_2/sem12_upper8_live12_fresh_capacity18.py',ROOT/'code/sl3_F_2/sem12_point5_live12_fresh_capacity18.py',ROOT/'code/sl3_F_2/pencil_capacity18.py',ROOT/'code/sl3_F_2/flag_six_common_lines_capacity18.py',ROOT/'code/sat/check_centralizer.py',ROOT/'code/verification/sl3.py']}
 paths=[a.ram,lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
 env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)));built={};parsed={};start,tick=utc(),time.monotonic()
 reused={}
 if a.reuse:
  reuse=json.loads((ROOT/a.reuse).read_text());prior[str(a.reuse)]=sha(ROOT/a.reuse)
  for name,item in reuse['rebuilt_objects_and_logs'].items():
   assert name in ['CNF','Points','Semantics','Main']
   assert sha(Path(item['source']))==item['source_sha256']
   assert sha(Path(item['olean_path']))==item['olean_sha256']and sha(ROOT/item['log_path'])==item['log_sha256']
   p=lib/REL.relative_to('lean')/(name+'.olean');p.symlink_to(Path(item['olean_path']))
   reused[name]=item
 def compile(source,target,name,wanted):
  if name in reused:
   item=reused[name];gates=reuse['exact_public_axiom_gates_by_source'][name]
   assert {n:set(v)for n,v in gates.items()}==wanted
   parsed.update({n:set(v)for n,v in gates.items()});built[name]=item;return
  before=time.monotonic();headroom(32 if not source.is_relative_to(ROOT)and a.final_memory_mb==12000 else 26);cmd=['taskset','-c',str(a.cpu),str(LEAN),'-j1','--memory='+str(a.final_memory_mb if not source.is_relative_to(ROOT)else 6000)]
  if not source.is_relative_to(ROOT):cmd+=['-R',str(source.parent)]
  cp=subprocess.run(cmd+['-o',str(target),str(source)],cwd=ROOT,env=env,capture_output=True,text=True)
  text=cp.stdout+cp.stderr;log=output/(name+'.log');log.write_text(text)
  gates={n:({x.strip()for x in raw.split(',')}if raw.strip()else set())for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
  assert cp.returncode==0 and'error:'not in text and'sorryAx'not in text,text[-16000:]
  assert gates==wanted,(name,gates,wanted)
  parsed.update(gates);built[name]=dict(source=str(source),source_sha256=sha(source),olean_path=str(target),olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log),elapsed_seconds=time.monotonic()-before)
  if source.is_relative_to(ROOT):
   progress=output/'accepted_source_progress.json';tables={}
   for n,item in built.items():
    logtext=(ROOT/item['log_path']).read_text();tables[n]={k:sorted({x.strip()for x in raw.split(',')}if raw.strip()else set())for k,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",logtext,re.S)}
   progress.write_text(json.dumps(dict(rebuilt_objects_and_logs=built,exact_public_axiom_gates_by_source=tables),indent=2)+'\n')
  print(name,'PASS',round(built[name]['elapsed_seconds'],6),flush=True)
 expected_by={'CNF':{},'Points':{PRE+n:STD for n in ['lowPoint_spec','pointCircuit_spec']},'Semantics':{PRE+n:append_axioms for n in ['actual_scoped_guard','append_spec']},'Main':{PRE+'encode_sat':conditional}}
 for source in sources:
  compile(source,lib/source.relative_to(ROOT/'lean').with_suffix('.olean'),source.stem,expected_by[source.stem])
 sys.path.insert(0,str(ROOT/'code/sl3_F_2'));import sem12_upper8_live12_fresh_capacity18 as suffix
 with tempfile.TemporaryDirectory(prefix='sl3-sem-upper8-live12-',dir='/dev/shm')as temporary:
  ram=Path(temporary);dump=ram/'full.cnf';source=ram/'SemUpperEightLive12Final.lean'
  source.write_text(f'''import Final
import BlockedLiftsFinal
import sl3_F_2.sem12_upper8_live12_fresh_capacity18.Main
namespace Sl3Rank.Sl3.RamSemUpperEightLive12
set_option pp.fullNames true
theorem model_unconditional (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau) :
    ∃ σ : ℕ → Bool,(Sat.toCNF Sat.Sem12UpperEightLive12FreshCapacity.encode).eval σ=true :=
  Sat.Sem12UpperEightLive12FreshCapacity.encode_sat RamAffineCap12.unsat
    RamBlockedLifts18.unsat RamRank18.rank_tau_ge_18 D hD
#print axioms model_unconditional
#eval show IO Unit from do
  let s := Sat.Sem12UpperEightLive12FreshCapacity.encode
  let header := "p cnf " ++ toString s.defs.size ++ " " ++ toString s.clauses.size ++ "\\n"
  let lines : List String := s.clauses.toList.map fun (c : List ℤ) =>
    String.intercalate " " (c.map fun (l : ℤ) => toString l) ++ " 0\\n"
  IO.FS.writeFile "{dump}" (header ++ String.join lines)
end Sl3Rank.Sl3.RamSemUpperEightLive12
''')
  compile(source,ram/'SemUpperEightLive12Final.olean','UnconditionalFinal',{'Sl3Rank.Sl3.RamSemUpperEightLive12.model_unconditional':allowed})
  sys.path.insert(0,str(ROOT/'code/sat'));sys.path.insert(0,str(ROOT/'code/verification'))
  import check_centralizer as cc
  from sl3 import TAU
  cc.TERMS=18;enc=cc.encode(TAU);assert(enc.n,len(enc.clauses))==(225133,667195)
  packet_pins={}
  for row in prefix:
   file=Path(row['clauses_file']);packet_pins[str(file)]=sha(file);assert packet_pins[str(file)]==row['clauses_sha256']
   packet=json.loads(file.read_bytes());assert packet['start_var']==enc.n
   enc.n=packet['variables'];enc.clauses.extend(packet['clauses'])
  assert(enc.n,len(enc.clauses))==(1235953,3401743)
  body=(f'p cnf {enc.n} {len(enc.clauses)}\n'+''.join(' '.join(map(str,c))+' 0\n'for c in enc.clauses)).encode();assert hashlib.sha256(body).hexdigest()==PREFIX_CNF;del body
  tail,counts,origins=suffix.build();assert(tail.n,len(tail.clauses))==(1282879,112188)
  enc.n=tail.n;enc.clauses.extend(tail.clauses)
  body=(f'p cnf {enc.n} {len(enc.clauses)}\n'+''.join(' '.join(map(str,c))+' 0\n'for c in enc.clauses)).encode()
  actual_bytes=dump.read_bytes();assert actual_bytes==body
  fullsha=hashlib.sha256(body).hexdigest();fullbytes=len(body);fullvars=enc.n;fullclauses=len(enc.clauses)
  tailsha=hashlib.sha256(''.join(' '.join(map(str,c))+' 0\n'for c in tail.clauses).encode()).hexdigest()
  assert tailsha=='d36a7d8ad2f77246c55baa0af15c6a57a39f186ff0c2eefbf64ad8e54f185993'
 for table in [pins,support,tools,cached,prior,ram_pins,packet_pins]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 holders_ok();assert manifest.read_bytes()==manifest_bytes
 result=dict(status='UNCONDITIONAL_RAW_ONLY_ACTUAL_SEM_UPPER8_LIVE12_MODEL_EXACT_FULL_CNF_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=4-len(reused),RAM_final_memory_cap_mb=a.final_memory_mb,reused_successful_source_objects=len(reused),formal_source_hashes=pins,reproducer_source_hashes=tools,authenticated_prior_receipt_hashes=prior,authenticated_prior_source_object_log_and_input_hashes=support,inherited_cached_dependency_olean_hashes=cached,rebuilt_objects_and_logs=built,exact_public_axiom_gates={n:sorted(v)for n,v in parsed.items()},qualified_actual_append_axioms=sorted(append_axioms),qualified_axioms=sorted(allowed),axiom_count=127,new_native_premises=0,existing_RAM_object_hashes=ram_pins,existing_sealed_prefix_holders=holders,admitted_packet_pins=packet_pins,admitted_prefix_packets=20,admitted_prefix_manifest_sha256=MANIFEST_SHA,prefix_CNF_sha256=PREFIX_CNF,counts=counts,full_variables=fullvars,full_clauses=fullclauses,full_CNF_bytes=fullbytes,full_CNF_sha256=fullsha,suffix_DIMACS_sha256=tailsha,lean_python_byte_identical=True,checked_actual_radical_bases=28,guard_count=84,scope='SEM original radical live12 implies same-mode own point weight at most8',raw_inputs_and_fresh_variables_only=True,original_factor_order_and_whole_mode_scope_preserved=True,all_CNF_bytes_tmpfs_only=True,owned_tmpfs_dump_removed=True,existing_RAM_sources_and_holders_unchanged=True,production_changed=False,production_admitted=False,solver_calls=0,intrinsic_SEM_rank13_claim=False,actual_whole_SEM12_completion_exclusion_proved=False,extension_field_formalization=False,global_rank_claim=None)
 destination.parent.mkdir(parents=True,exist_ok=True);destination.write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['rebuilt_objects_and_logs','exact_public_axiom_gates','qualified_axioms','qualified_actual_append_axioms','admitted_packet_pins','existing_sealed_prefix_holders']},indent=2))

if __name__=='__main__':main()
