"""Compile one already-complete prepared metadata chunk; never rebuild its leaves."""
import argparse,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
NAME='semisimple_minimal12_point6_multi_round_direct_stage_targets18'
SNAP=Path('.work/agent3/sem12_genuine2240_four_worker_continue/eight_worker_continuation_snapshot.json')
SNAP_SHA='4bfb84b4aec53bed27ad8701a848de4bbdb0a70e605b986ee8319b544852570f'

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--chunk',type=int,required=True);ap.add_argument('--output',type=Path,required=True);ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpu',type=int,default=52);a=ap.parse_args()
 output,destination=ROOT/a.output,ROOT/a.result;assert not output.exists()and not destination.exists()
 available=int(next(l.split()[1]for l in Path('/proc/meminfo').read_text().splitlines()if l.startswith('MemAvailable:')))/1024**2
 assert available>=26,available
 for p in Path('/proc').iterdir():
  if not p.name.isdigit():continue
  try:
   args=(p/'cmdline').read_bytes().split(b'\0')
   assert not(args[0].endswith(b'/bin/lean')and os.sched_getaffinity(int(p.name))=={a.cpu}),str(p)
  except(FileNotFoundError,PermissionError,ProcessLookupError):pass
 assert sha(ROOT/SNAP)==SNAP_SHA;snapshot=json.loads((ROOT/SNAP).read_text())
 accepted=dict(snapshot['completed_objects_and_logs']);evidence={str(SNAP):SNAP_SHA}
 for p in sorted((ROOT/'.work/agent3/sem12_genuine2240_eight_worker_continue').glob('worker*_progress.json')):
  d=json.loads(p.read_text());accepted.update(d['completed'])
 for p in sorted((ROOT/'results/sl3_F_2'/NAME).glob('retry_*_12gb.json')):
  r=json.loads(p.read_text());assert r['status'].endswith('LEAN_PASS')and r['new_native_premises']==0
  evidence[str(p.relative_to(ROOT))]=sha(p);accepted.update(r['rebuilt_objects_and_logs'])
 rel=Path('lean/sl3_F_2')/NAME/f'CollectionChunk{a.chunk:02d}.lean'
 assert sha(ROOT/rel)==snapshot['prepared_source_hashes'][str(rel)]
 imports=re.findall(r'^import (sl3_F_2\.'+NAME+r'\.MultiRoundMinor\S+)$',(ROOT/rel).read_text(),re.M)
 assert imports and len(imports)<=64
 for module in imports:
  source='lean/'+module.replace('.','/')+'.lean';assert source in accepted,source
  item=accepted[source];text=(ROOT/item['log_path']).read_text()
  assert 'error:'not in text and'sorryAx'not in text
  assert sha(ROOT/item['log_path'])==item['log_sha256']
  if 'olean_sha256'in item:assert sha(ROOT/item['olean_path'])==item['olean_sha256']
  assert sha(ROOT/source)==snapshot['prepared_source_hashes'][source]
  evidence[source]=sha(ROOT/source);evidence[item['olean_path']]=sha(ROOT/item['olean_path']);evidence[item['log_path']]=item['log_sha256']
 pins=closure(ROOT/rel);library=ROOT/'.work/agent3/sem12_genuine2240_eight_worker_continue/lib';cache=ROOT/'lean/.lake/build/lib/lean'
 lib=output/'lib';lib.mkdir(parents=True);objects={}
 for source in pins:
  if source==str(rel):continue
  path=Path(source).relative_to('lean').with_suffix('.olean');obj=ROOT/accepted[source]['olean_path']if source in accepted else library/path
  if not obj.is_file():obj=cache/path
  assert obj.is_file(),obj;objects[str(obj.relative_to(ROOT))]=sha(obj)
  if source.startswith('lean/sl3_F_2/'):
   target=lib/path;target.parent.mkdir(parents=True,exist_ok=True);target.symlink_to(obj)
 for p in(library/'sl3_F_2').iterdir():
  target=lib/'sl3_F_2'/p.name
  if not target.exists():target.symlink_to(p)
 paths=[lib,library,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
 target=lib/rel.relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
 tools={str(Path(__file__).relative_to(ROOT)):sha(Path(__file__)),'code/sl3_F_2/verify_cartan_graph_lean.py':sha(ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py')}
 start,tick=utc(),time.monotonic();cp=subprocess.run(['taskset','-c',str(a.cpu),str(LEAN),'-j1','--memory=6000','-o',str(target),str(ROOT/rel)],cwd=ROOT,env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths))),capture_output=True,text=True)
 text=cp.stdout+cp.stderr;log=output/'CollectionChunk.log';log.write_text(text)
 gates={n:({x.strip()for x in raw.split(',')}if raw.strip()else set())for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
 assert cp.returncode==0 and'error:'not in text and'sorryAx'not in text,text[-12000:]
 expected=f'Sl3Rank.Sl3.Sem12ProfileCounts.multi_round_direct_chunk{a.chunk:02d}_length'
 assert set(gates)=={expected}and gates[expected]<=STD,gates
 for table in[pins,evidence,objects,tools]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 result=dict(status='ONE_PREPARED_COMPLETE_GENUINE_ACTUAL_METADATA_CHUNK_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=1,chunk_index=a.chunk,literal_case_count=len(imports),formal_source_hashes=pins,reproducer_source_hashes=tools,authenticated_prior_source_object_log_and_receipt_hashes=evidence,inherited_dependency_olean_hashes=objects,rebuilt_objects_and_logs={str(rel):dict(olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log),returncode=0)},exact_public_axiom_gates={n:sorted(v)for n,v in gates.items()},new_native_premises=0,no_completed_leaf_rebuilt=True,remaining_metadata_chunks_and_whole2240_collection_pending=True,production_changed=False,solver_calls=0,global_rank_claim=None)
 destination.parent.mkdir(parents=True,exist_ok=True);destination.write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['rebuilt_objects_and_logs','exact_public_axiom_gates']},indent=2))

if __name__=='__main__':main()
