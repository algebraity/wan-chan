"""Common-profile original group independence; no actual SEM12 cover claimed."""
import argparse,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc

NAME='semisimple_minimal12_point_seven_eight_obstruction18'
REL=Path('lean/sl3_F_2')/NAME/'MinimalProfileGroups.lean'
PRIOR=Path('lean/sl3_F_2/semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18/minimal_pairs_verification.json')
PRIOR_SHA='50ba0d47bad0a0a7471b06a16c854cb390ca46506e730b2ddbd1b1e7518f8828'
OLD_SOURCE='lean/sl3_F_2/semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18/MinimalPairs.lean'
OLD_OBJECT='.work/agent3/minimal_pair_kernel_fresh/MinimalPairs.olean'
OLD_LOG='.work/agent3/minimal_pair_kernel_fresh/MinimalPairs.log'
PUBLIC={'Sl3Rank.Decomp.'+n for n in ['minimal_common_middle_first_independent',
 'minimal_common_middle_third_independent','minimal_common_middle_domain_capacity']}

def gates(text):
 return {n:({v.strip()for v in raw.split(',')}if raw.strip()else set())
  for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True)
 ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpu',type=int,default=53)
 a=ap.parse_args();out,dest=ROOT/a.output,ROOT/a.result
 assert not out.exists()and not dest.exists()
 assert sha(ROOT/PRIOR)==PRIOR_SHA
 prior=json.loads((ROOT/PRIOR).read_text());assert prior['new_native_premises']==0
 assert sha(ROOT/OLD_OBJECT)==prior['rebuilt_olean_sha256']
 assert sha(ROOT/OLD_LOG)==prior['compile_log_sha256']
 oldg=gates((ROOT/OLD_LOG).read_text())
 assert set(oldg)==set(prior['theorems'])and all(v==STD for v in oldg.values())
 priorpins={str(PRIOR):PRIOR_SHA,OLD_OBJECT:prior['rebuilt_olean_sha256'],OLD_LOG:prior['compile_log_sha256']}
 for key in ['formal_source_hashes','reproducer_source_hashes']:
  for p,h in prior[key].items():assert sha(ROOT/p)==h;priorpins[p]=h
 pins=closure(ROOT/REL);cache=ROOT/'lean/.lake/build/lib/lean';inherited={}
 assert all(prior['formal_source_hashes'].get(p)==h for p,h in pins.items()if p!=str(REL))
 tools={str(p.relative_to(ROOT)):sha(p)for p in[Path(__file__),ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']}
 # Retain the accepted pair-independence object; record every other exact
 # inherited object used by the same frozen import/source closure.
 objects={}
 for p,h in pins.items():
  if p==str(REL):continue
  obj=ROOT/OLD_OBJECT if p==OLD_SOURCE else cache/Path(p).relative_to('lean').with_suffix('.olean')
  assert obj.is_file(),obj
  objects[p]=obj;inherited[str(obj.relative_to(ROOT))]=sha(obj)
 while True:
  available=int(next(l.split()[1]for l in Path('/proc/meminfo').read_text().splitlines()if l.startswith('MemAvailable:')))/1024**2
  conflict=False
  for proc in Path('/proc').iterdir():
   if not proc.name.isdigit():continue
   try:
    args=(proc/'cmdline').read_bytes().split(b'\0')
    if args[0].endswith(b'/bin/lean')and os.sched_getaffinity(int(proc.name))=={a.cpu}:conflict=True
   except(FileNotFoundError,ProcessLookupError,PermissionError):pass
  if available>=26 and not conflict:break
  print('WAIT_HEADROOM_OR_FREE_CPU',round(available,3),conflict,flush=True);time.sleep(10)
 out.mkdir(parents=True);lib=out/'lib';lib.mkdir()
 for source,obj in objects.items():
  p=lib/Path(source).relative_to('lean').with_suffix('.olean');p.parent.mkdir(parents=True,exist_ok=True);p.symlink_to(obj)
 paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
 env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
 target=lib/REL.relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
 start,tick=utc(),time.monotonic()
 cp=subprocess.run(['taskset','-c',str(a.cpu),str(LEAN),'-j1','--memory=6000','-o',str(target),str(ROOT/REL)],cwd=ROOT,env=env,capture_output=True,text=True)
 text=cp.stdout+cp.stderr;log=out/'MinimalProfileGroups.log';log.write_text(text)
 assert cp.returncode==0 and'error:'not in text and'sorryAx'not in text,text[-10000:]
 printed=gates(text);assert set(printed)==PUBLIC and all(v==STD for v in printed.values()),printed
 for table in [pins,tools,inherited,priorpins]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 item=dict(source_sha256=sha(ROOT/REL),olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log))
 d=dict(status='GENERIC_MINIMAL_COMMON_MIDDLE_ORIGINAL_GROUP_INDEPENDENCE_AND_DOMAIN_CAPACITY_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,
  formal_source_hashes=pins,reproducer_source_hashes=tools,authenticated_prior_source_object_log_and_receipt_hashes=priorpins,inherited_dependency_olean_hashes=inherited,
  rebuilt_objects_and_logs={str(REL):item},exact_public_axiom_gates={n:sorted(v)for n,v in printed.items()},new_native_premises=0,fresh_sources_compiled=1,
  entire_common_middle_factor_and_ordinary_minimality_explicit=True,all_original_group_slots_retained=True,actual_SEM12_profile_group_bridge_pending=True,production_changed=False,solver_calls=0,global_rank_claim=None)
 dest.parent.mkdir(parents=True,exist_ok=True);dest.write_text(json.dumps(d,indent=2)+'\n')
 print(json.dumps({k:v for k,v in d.items()if not k.endswith('hashes')and k not in ['rebuilt_objects_and_logs','exact_public_axiom_gates']},indent=2))

if __name__=='__main__':main()
