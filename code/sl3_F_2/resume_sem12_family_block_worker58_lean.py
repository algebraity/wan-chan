"""Resume only the failed worker's69 three-row blocks with a bounded12GB cap.

The two other original workers continue disjoint tasks. No completed proof is
recompiled. This receipt is partial; complete family composition remains separate.
"""
import argparse,importlib.util,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
NAME='semisimple_minimal12_point6_family_cover_blocks18';REL=Path('lean/sl3_F_2')/NAME
OLD=ROOT/'.work/agent3/sem12_block_family_cover_fresh';PREFIX='Sl3Rank.Sl3.Sem12FamilyCover.'
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpu',type=int,default=58);ap.add_argument('--memory-mb',type=int,default=12000);a=ap.parse_args()
 out,result=ROOT/a.output,ROOT/a.result;lib=out/'lib';assert not lib.exists()and not result.exists();out.mkdir(parents=True,exist_ok=True)
 failed=OLD/'RowBlock17_1.log';assert failed.is_file()and'memory_exception'in failed.read_text();assert not(OLD/'worker1_progress.json').exists()
 items=[(i,b)for i in range(17,40)for b in range(9)][1::3];assert len(items)==69 and all(b in[1,4,7]for i,b in items)
 assert not list((OLD/'lib'/REL.relative_to('lean')).glob('RowBlock*_1.olean'))and not list((OLD/'lib'/REL.relative_to('lean')).glob('RowBlock*_4.olean'))and not list((OLD/'lib'/REL.relative_to('lean')).glob('RowBlock*_7.olean'))
 exporter=ROOT/'code/sl3_F_2/generate_sem12_obstruction_block_family_cover_lean.py';spec=importlib.util.spec_from_file_location('original_block_export',exporter);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);exports=m.export();pins={};objects={}
 for i,b in items:
  source=ROOT/REL/f'RowBlock{i:02d}_{b}.lean';assert source.read_bytes()==exports[source.name].encode();pins.update(closure(source))
 for source in pins:
  obj=OLD/'lib'/Path(source).relative_to('lean').with_suffix('.olean')
  if Path(source).name.startswith('RowBlock'):continue
  if not obj.is_file():obj=ROOT/'lean/.lake/build/lib/lean'/Path(source).relative_to('lean').with_suffix('.olean')
  assert obj.is_file(),obj
  actual=obj.resolve();objects[str(actual)]=sha(actual)
 core=OLD/'lib'/REL.relative_to('lean')/'Core.olean';core_log=OLD/'Core.log';assert core.is_file()and core_log.is_file()
 text=core_log.read_text();gates={n:({x.strip()for x in z.split(',')}if z.strip()else set())for n,z in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)};assert set(gates)=={PREFIX+'original_profile_of_three_row_blocks'}and all(v<=STD for v in gates.values())and'error:'not in text and'sorryAx'not in text
 tools={str(p.relative_to(ROOT)):sha(p)for p in[Path(__file__),exporter,ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']};inputs={str(failed.relative_to(ROOT)):sha(failed),str(core_log.relative_to(ROOT)):sha(core_log)}
 (lib/'sl3_F_2').mkdir(parents=True)
 for p in(OLD/'lib'/'sl3_F_2').iterdir():
  target=lib/'sl3_F_2'/p.name
  if p.name==NAME:
   target.mkdir();(target/'Core.olean').symlink_to(core)
  else:target.symlink_to(p)
 cache=ROOT/'lean/.lake/build/lib/lean';paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'));env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)));start,tick=utc(),time.monotonic();built={};bad={}
 for i,b in items:
  source=ROOT/REL/f'RowBlock{i:02d}_{b}.lean';target=lib/source.relative_to(ROOT/'lean').with_suffix('.olean');t0=time.monotonic();cp=subprocess.run(['taskset','-c',str(a.cpu),str(LEAN),'--memory='+str(a.memory_mb),'-o',str(target),str(source)],cwd=ROOT,env=env,text=True,capture_output=True);txt=cp.stdout+cp.stderr;log=out/(source.stem+'.log');log.write_text(txt)
  gs={n:({x.strip()for x in z.split(',')}if z.strip()else set())for n,z in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",txt,re.S)};ok=cp.returncode==0 and'error:'not in txt and'sorryAx'not in txt and set(gs)=={PREFIX+f'family_dispatch_block_{i:02d}_{b}'}and all(v<=STD for v in gs.values())
  record=dict(source_sha256=sha(source),olean_path=str(target.relative_to(ROOT)),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log),elapsed_seconds=time.monotonic()-t0,returncode=cp.returncode,exact_public_axiom_gates={n:sorted(v)for n,v in gs.items()})
  if ok:record['olean_sha256']=sha(target)
  else:record['failure_excerpt']=txt[-10000:]
  (built if ok else bad)[str(source.relative_to(ROOT))]=record
  (out/'progress.json').write_text(json.dumps(dict(cpu=a.cpu,completed=built,failed=bad),indent=2)+'\n');print('Recovered row block',i,b,'PASS'if ok else'FAILED',len(built),len(bad),'/69',flush=True)
 for table in[pins,tools,inputs]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 for p,h in objects.items():assert sha(Path(p))==h,p
 assert not bad,bad
 result.parent.mkdir(parents=True,exist_ok=True);result.write_text(json.dumps(dict(status='PARTIAL_FAILED_WORKER69_ROW_BLOCK_RECOVERY_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=69,formal_source_hashes=pins,reproducer_source_hashes=tools,reviewed_input_hashes=inputs,inherited_absolute_dependency_olean_hashes=objects,rebuilt_objects_and_logs=built,qualified_axioms=sorted(STD),new_native_premises=0,completed_or_parallel_old_proofs_rebuilt=False,other_original_workers_tasks_disjoint=True,whole8964_family_cover_proved=False,actual_whole_SEM12_point6_exclusion_proved=False,production_changed=False),indent=2)+'\n')
if __name__=='__main__':main()
