"""Retry one rejected original direct-stage leaf under an explicit bounded cap.

Source bytes and all original terms/conditions are unchanged. This is an
ordinary certificate gate only; actual collection composition remains separate.
"""
import argparse,importlib.util,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
PRE='Sl3Rank.Sl3.Sem12SlotMinors.'
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--case',required=True);ap.add_argument('--library',type=Path,required=True);ap.add_argument('--output',type=Path,required=True);ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpu',type=int,required=True);ap.add_argument('--memory-mb',type=int,required=True);a=ap.parse_args()
 case=tuple(map(int,a.case.split(',')));assert len(case)==3 and all(x>=0 for x in case)
 output,result_path=ROOT/a.output,ROOT/a.result;assert not output.exists()and not result_path.exists()
 available=int(next(x.split()[1]for x in Path('/proc/meminfo').read_text().splitlines()if x.startswith('MemAvailable:')))/1024**2
 assert available>=20+a.memory_mb/1024,available
 name='semisimple_minimal12_point6_augmented_direct_stage_targets18';label='_'.join(map(str,case));rel=Path('lean/sl3_F_2')/name/('AugmentedMinor'+label+'.lean')
 assert case==(33,10,15)and a.cpu==49 and a.memory_mb==12000
 snapshot=Path('results/sl3_F_2/semisimple_minimal12_point6_augmented_direct_stage_targets18/rejected_33_10_15_6gb.json');assert sha(ROOT/snapshot)=='edd4427971a4f731f4e10625d0973b88ae6f3a362c25072e3b58be5b42af5264'
 rejected=json.loads((ROOT/snapshot).read_text());assert rejected['source']==str(rel)
 source_sha=rejected['source_sha256'];assert sha(ROOT/rel)==source_sha
 assert sha(ROOT/rejected['failure_record']['log_path'])==rejected['failure_record']['log_sha256']
 for proc in Path('/proc').iterdir():
  if not proc.name.isdigit():continue
  try:
   cmd=(proc/'cmdline').read_bytes()
   assert not (b'/bin/lean' in cmd and os.sched_getaffinity(int(proc.name))=={a.cpu}),str(proc)
  except (FileNotFoundError,ProcessLookupError,PermissionError):pass
 exporter=ROOT/'code/sl3_F_2/sem12_direct_stage_chain_export.py';spec=importlib.util.spec_from_file_location('unchanged_stage_retry_export',exporter);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);exports=m.export(case,True);assert exports[rel.name].encode()==(ROOT/rel).read_bytes()
 pins=closure(ROOT/rel);inputs={str(snapshot):sha(ROOT/snapshot)}
 for p in (ROOT/'proofs/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18').glob('certificates_shard*.json'):inputs[str(p.relative_to(ROOT))]=sha(p)
 tools={str(p.relative_to(ROOT)):sha(p)for p in[Path(__file__),exporter,ROOT/'code/sl3_F_2/sem12_literal_row_chain_export.py',ROOT/'code/sl3_F_2/generate_sem12_augmented_minor_target_lean.py',ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']}
 library=ROOT/a.library;assert library.is_dir();lib=output/'lib';target=lib/rel.relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True);objects={};cache=ROOT/'lean/.lake/build/lib/lean'
 for source in pins:
  if source==str(rel):continue
  path=Path(source).relative_to('lean').with_suffix('.olean');obj=library/path
  if not obj.is_file():obj=cache/path
  assert obj.is_file(),obj;objects[str(obj.relative_to(ROOT))]=sha(obj)
  if source.startswith('lean/sl3_F_2/'):
   p=lib/path;p.parent.mkdir(parents=True,exist_ok=True);p.symlink_to(obj)
 for p in(library/'sl3_F_2').iterdir():
  q=lib/'sl3_F_2'/p.name
  if not q.exists():q.symlink_to(p)
 paths=[lib,library,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'));start,tick=utc(),time.monotonic()
 cp=subprocess.run(['taskset','-c',str(a.cpu),str(LEAN),'--memory='+str(a.memory_mb),'-o',str(target),str(ROOT/rel)],cwd=ROOT,env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths))),capture_output=True,text=True)
 text=cp.stdout+cp.stderr;log=output/'Retry.log';log.write_text(text)
 gates={n:({x.strip()for x in raw.split(',')}if raw.strip()else set())for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
 expected={PRE+'augmentedMinor_'+label+'_'+n:STD for n in ['good','ordinary_impossible','literalSourceRows_eq']};expected[PRE+'augmentedMinor_'+label+'_literalSourceRhs_eq']={'propext'}
 assert cp.returncode==0 and'error:'not in text and'sorryAx'not in text and gates==expected,text[-12000:]
 for table in[pins,inputs,tools,objects]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 assert m.export(case,True)[rel.name].encode()==(ROOT/rel).read_bytes()
 result=dict(status='UNCHANGED_ORDINARY_AUGMENTED_ORIGINAL_DIRECT_STAGE_SINGLE_REJECTED_LEAF_BOUNDED_RETRY_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,literal_representative_case=list(case),fresh_sources_compiled=1,memory_cap_mb=a.memory_mb,cpu=a.cpu,formal_source_hashes=pins,reviewed_input_hashes=inputs,reproducer_source_hashes=tools,authenticated_dependency_olean_hashes=objects,byte_checked_generated_export_hashes={str(rel):source_sha},rebuilt_objects_and_logs={str(rel):dict(olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log),returncode=0)},exact_public_axiom_gates={n:sorted(v)for n,v in gates.items()},qualified_axioms=sorted(STD),new_native_premises=0,unchanged_original_source_condition_and300_vector=True,all_six_original_product_one_diagonal_hypotheses_retained=True,rejected_6gb_object_never_loaded=True,actual_family_collection_proved=False,solver_calls=0,production_changed=False,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 result_path.parent.mkdir(parents=True,exist_ok=True);result_path.write_text(json.dumps(result,indent=2)+'\n');print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['rebuilt_objects_and_logs','exact_public_axiom_gates','qualified_axioms']},indent=2))
if __name__=='__main__':main()
