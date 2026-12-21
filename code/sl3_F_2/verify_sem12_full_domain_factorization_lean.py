"""Check the generic full-coordinate zero-evaluation domain factorization."""
import argparse,fcntl,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,sha,utc
REL=Path('lean/sl3_F_2/semisimple_minimal12_point_seven_eight_obstruction18/FullDomainFactorization.lean')
SOURCE_SHA='5350aa67f2dd0ae0692c48ccb825224afb79ebbb99fc8d341d79cc1d8830a833'
PRE='Sl3Rank.Sem12FullDomainFactorization.'
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpu',type=int,default=48);a=ap.parse_args()
 output,result=ROOT/a.output,ROOT/a.result;assert not output.exists()and not result.exists();assert sha(ROOT/REL)==SOURCE_SHA
 output.mkdir(parents=True);lib=output/'lib';target=lib/REL.relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True)
 tools={str(Path(__file__).relative_to(ROOT)):sha(__file__),'code/sl3_F_2/verify_cartan_graph_lean.py':sha(ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py')}
 engines={str(LEAN):sha(LEAN),str(MATHLIB/'lake-manifest.json'):sha(MATHLIB/'lake-manifest.json')}
 paths=[lib,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
 lock=(ROOT/'.work/agent3/sem12_short_metadata_serial.lock').open('a+');fcntl.flock(lock.fileno(),fcntl.LOCK_EX)
 while True:
  available=int(next(x.split()[1]for x in Path('/proc/meminfo').read_text().splitlines()if x.startswith('MemAvailable:')))/1024**2;conflicts=[]
  for proc in Path('/proc').iterdir():
   if not proc.name.isdigit():continue
   try:
    args=(proc/'cmdline').read_bytes().split(b'\0')
    if args[0].endswith(b'/bin/lean')and os.sched_getaffinity(int(proc.name))=={a.cpu}:conflicts.append(proc.name)
   except(FileNotFoundError,ProcessLookupError,PermissionError):pass
  if available>=26 and not conflicts:break
  print('WAIT_DOMAIN_FACTORIZATION_HEADROOM_OR_CPU',available,conflicts,flush=True);time.sleep(10)
 start,tick=utc(),time.monotonic();cp=subprocess.run(['taskset','-c',str(a.cpu),str(LEAN),'-j1','--memory=6000','-o',str(target),str(ROOT/REL)],cwd=ROOT,env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths))),text=True,capture_output=True)
 lock.close();text=cp.stdout+cp.stderr;log=output/'FullDomainFactorization.log';log.write_text(text)
 assert cp.returncode==0 and'error:'not in text and'sorryAx'not in text,text[-16000:]
 gates={n:({x.strip()for x in raw.split(',')}if raw.strip()else set())for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
 for n in re.findall(r"'([^']+)' does not depend on any axioms",text):assert n not in gates;gates[n]=set()
 assert set(gates)=={PRE+'expansion_of_zero_evaluations',PRE+'mem_column_span_of_zero_evaluations'}and all(v<=STD for v in gates.values()),gates
 assert sha(ROOT/REL)==SOURCE_SHA
 for table in[tools,engines]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 r=dict(status='GENERIC_FULL_COORDINATE_ZERO_EVALUATION_DOMAIN_FACTORIZATION_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=1,formal_source_hashes={str(REL):SOURCE_SHA},reproducer_source_hashes=tools,compiler_and_mathlib_manifest_hashes=engines,rebuilt_objects_and_logs={str(REL):dict(olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log))},exact_public_axiom_gates={n:sorted(v)for n,v in gates.items()},new_native_premises=0,arbitrary_field=True,full_original_vector_retained=True,literal_actual_domain_factorization_calibration_pending=True,whole_point7_8_proved=False,production_changed=False,solver_calls=0,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 result.parent.mkdir(parents=True,exist_ok=True);result.write_text(json.dumps(r,indent=2)+'\n');print(json.dumps({k:v for k,v in r.items()if not k.endswith('hashes')and k not in['rebuilt_objects_and_logs','exact_public_axiom_gates']},indent=2))
if __name__=='__main__':main()
