"""Bounded kernel arithmetic only; actual histogram/point/pencil bridges separate."""
import argparse,importlib.util,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
NAME='semisimple_minimal12_point_upper8_18';REL=Path('lean/sl3_F_2')/NAME
CORE_SHA='4abbdaa4e95660f60c0a67930ca309c629f7a7fd7b58a210b18fa6d8d1d1fa73'
PRE='Sl3Rank.Sem12Upper8Arithmetic.'
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpu',type=int,default=52);a=ap.parse_args()
 output,result_path=ROOT/a.output,ROOT/a.result;assert not output.exists()and not result_path.exists()
 assert sha(ROOT/REL/'CountArithmeticCore.lean')==CORE_SHA
 available=int(next(x.split()[1]for x in Path('/proc/meminfo').read_text().splitlines()if x.startswith('MemAvailable:')))/1024**2
 assert available>=26,available
 exporter=ROOT/'code/sl3_F_2/generate_sem12_upper8_arithmetic_lean.py';spec=importlib.util.spec_from_file_location('upper8_arithmetic_export',exporter);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);exports=m.export();byte_exports={}
 for name,body in exports.items():
  p=ROOT/REL/name
  if p.exists():assert p.read_bytes()==body.encode(),p
  else:p.write_text(body)
  byte_exports[str(p.relative_to(ROOT))]=sha(p)
 pins=closure(ROOT/REL/'ArithmeticMain.lean');tools={str(p.relative_to(ROOT)):sha(p)for p in[Path(__file__),exporter,ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']}
 output.mkdir(parents=True);lib=output/'lib';(lib/REL.relative_to('lean')).mkdir(parents=True)
 cache=ROOT/'lean/.lake/build/lib/lean';cached={}
 own=set(byte_exports)|{str(REL/'CountArithmeticCore.lean')}
 for source in pins:
  if source in own:continue
  obj=cache/Path(source).relative_to('lean').with_suffix('.olean');assert obj.is_file(),obj;cached[str(obj.relative_to(ROOT))]=sha(obj)
 paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'));env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)));start,tick=utc(),time.monotonic()
 def compile_one(name,expected):
  source=ROOT/REL/name;target=lib/source.relative_to(ROOT/'lean').with_suffix('.olean');t0=time.monotonic()
  cp=subprocess.run(['taskset','-c',str(a.cpu),str(LEAN),'-j1','--memory=6000','-o',str(target),str(source)],cwd=ROOT,env=env,text=True,capture_output=True)
  txt=cp.stdout+cp.stderr;log=output/(source.stem+'.log');log.write_text(txt)
  gates={n:({x.strip()for x in raw.split(',')}if raw.strip()else set())for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",txt,re.S)}
  for n in re.findall(r"'([^']+)' does not depend on any axioms",txt):gates[n]=set()
  assert cp.returncode==0 and'error:'not in txt and'sorryAx'not in txt,txt[-12000:]
  assert set(gates)==set(expected)and all(v<=STD for v in gates.values()),gates
  return str(source.relative_to(ROOT)),dict(olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log),elapsed_seconds=time.monotonic()-t0,cpu=a.cpu,returncode=cp.returncode,exact_public_axiom_gates={n:sorted(v)for n,v in gates.items()})
 built=dict([compile_one('CountArithmeticCore.lean',[PRE+n for n in ['high_weight_special_small','base3_six_digits','high_weight_small_caps','special_digits_cover','all_high_counts_have_bounded_parameters']])])
 for s in range(6):
  for b in range(23):
   p,r=compile_one(f'HighPointBlock{s}_{b:02d}.lean',[PRE+f'high_point_block_{s}_{b:02d}']);built[p]=r
   (output/'progress.json').write_text(json.dumps(dict(cpu=a.cpu,completed=built),indent=2)+'\n');print('High-point arithmetic',s,b,'PASS',flush=True)
 p,r=compile_one('ArithmeticMain.lean',[PRE+n for n in ['every_bounded_high_parameter_is_unique','every_natural_high_count_is_unique']]);built[p]=r
 for table in[pins,tools,cached,byte_exports]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 for name,body in m.export().items():assert(ROOT/REL/name).read_bytes()==body.encode()
 result=dict(status='SEM12_HIGH_POINT_ALL_NATURAL_COUNTS_EXACT_EXCEPTIONAL_HISTOGRAM_ARITHMETIC_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=len(built),formal_source_hashes=pins,reproducer_source_hashes=tools,inherited_cached_dependency_olean_hashes=cached,byte_checked_generated_export_hashes=byte_exports,frozen_manual_source_hashes={str(REL/'CountArithmeticCore.lean'):CORE_SHA},rebuilt_objects_and_logs=built,qualified_axioms=sorted(STD),new_native_premises=0,special_cases=6,base_three_odd_codes=729,first_even_parameter_sizes=[4,4,3],finite_blocks=138,odd_indices_per_block=32,complete_original_unbounded_natural_count_reconstruction_proved=True,actual_original_histogram_point_pencil_no_FLAG5_bridges_pending=True,actual_upper_eight_theorem_proved=False,whole_SEM12_proved=False,solver_calls=0,production_changed=False,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 result_path.parent.mkdir(parents=True,exist_ok=True);result_path.write_text(json.dumps(result,indent=2)+'\n');print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['rebuilt_objects_and_logs','qualified_axioms']},indent=2))
if __name__=='__main__':main()
