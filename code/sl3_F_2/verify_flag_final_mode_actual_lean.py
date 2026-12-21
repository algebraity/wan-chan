#!/usr/bin/env python3
"""Fresh-source proof of the complete actual representatives 0 and 10 ordinary-factor contradictions.
No solver, production metadata or retained RAM holder is modified.
"""
import argparse,concurrent.futures,datetime,hashlib,json,os,pathlib,re,subprocess,time
ROOT=pathlib.Path(__file__).resolve().parents[2]
REL=pathlib.Path('lean/sl3_F_2/flag_middle_ten_final_mode_reduction18')
LEAN=pathlib.Path('/hdd/math/wan-chan-ranks/.work/agent3/lean-4.34.1-linux/bin/lean')
MATHLIB=pathlib.Path('/tmp/sl3rank-mathlib-4.34.1')
STD={'propext','Classical.choice','Quot.sound'}
ACTUAL=STD|{'Sl3Rank.Sl3.verify_E12_t12._native.native_decide.ax_1_1'}
ALLOWED=ACTUAL
def utc():return datetime.datetime.now(datetime.timezone.utc).isoformat()
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',default='.work/agent3/final_modes_actual_fresh_source_replay');ap.add_argument('--jobs',type=int,default=3);a=ap.parse_args();output=ROOT/a.output;output.mkdir(parents=True,exist_ok=True)
 meta=json.loads((ROOT/REL/'verification.json').read_text())
 for p,h in meta['formal_source_hashes'].items():assert sha(ROOT/p)==h,('source pin',p)
 for p,h in meta['input_hashes'].items():assert sha(ROOT/p)==h,('input pin',p)
 for generator in ['domains','classification','products','basics','aliases']:
  subprocess.run(['python3','code/sl3_F_2/generate_flag_final_mode_'+generator+'.py','--output',str(output/'generated')],cwd=ROOT,check=True)
 exports=list((output/'generated').glob('*.lean'));assert len(exports)==270
 for p in exports:assert p.read_bytes()==(ROOT/REL/p.name).read_bytes(),('export mismatch',p.name)
 assert (output/'generated/product_leaf_mapping.json').read_bytes()==(ROOT/REL/'product_leaf_mapping.json').read_bytes()
 sources={str(pathlib.Path(p).relative_to('lean')).removesuffix('.lean').replace('/','.'):ROOT/p for p in meta['compile_sources']}
 cache=ROOT/'lean/.lake/build/lib/lean';lib=output/'lib';lib.mkdir(exist_ok=True)
 for c in cache.iterdir():
  t=lib/c.name
  if c.name!='sl3_F_2' and not t.exists():t.symlink_to(c,target_is_directory=c.is_dir())
 package=lib/'sl3_F_2';package.mkdir(exist_ok=True)
 localdirs={p.parent.name for p in sources.values()}
 for c in (cache/'sl3_F_2').iterdir():
  t=package/c.name
  if c.name not in localdirs and not t.exists():t.symlink_to(c,target_is_directory=c.is_dir())
 for n in localdirs:
  dest=package/n;dest.mkdir(exist_ok=True)
  for c in (cache/'sl3_F_2'/n).iterdir():
   t=dest/c.name;module='sl3_F_2.'+n+'.'+c.stem
   if module not in sources and not t.exists():t.symlink_to(c)
 paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
 env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
 deps={n:set(re.findall(r'^import ([\w.]+)$',p.read_text(),re.M))&sources.keys() for n,p in sources.items()}
 records=[];start=utc();tick=time.monotonic()
 def compile_file(n,src,dest):
  begin=time.monotonic();dest.parent.mkdir(parents=True,exist_ok=True)
  cp=subprocess.run([str(LEAN),'-o',str(dest),str(src)],cwd=ROOT,env=env,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
  (output/(n.replace('.','_')+'.log')).write_text(cp.stdout)
  assert cp.returncode==0 and 'error:' not in cp.stdout and 'sorryAx' not in cp.stdout,(n,cp.stdout[-4000:])
  for raw in re.findall(r'depends on axioms:\s*\[([^]]*)\]',cp.stdout,re.S):assert {x.strip() for x in raw.split(',')}<=ALLOWED,(n,raw)
  print(n,'PASS',round(time.monotonic()-begin,3),flush=True)
  return {'source':str(src.relative_to(ROOT)) if src.is_relative_to(ROOT) else str(src),'seconds':time.monotonic()-begin},cp.stdout
 done=set();pending=set(sources);running={}
 with concurrent.futures.ThreadPoolExecutor(max_workers=a.jobs) as pool:
  while pending or running:
   for n in sorted(x for x in pending if deps[x]<=done):
    if len(running)>=a.jobs:break
    running[pool.submit(compile_file,n,sources[n],lib/pathlib.Path(*n.split('.')).with_suffix('.olean'))]=n;pending.remove(n)
   assert running,('cyclic dependencies',pending)
   completed,_=concurrent.futures.wait(running,return_when=concurrent.futures.FIRST_COMPLETED)
   for f in completed:
    n=running.pop(f);r,_=f.result();records.append(r);done.add(n)
 alias=output/'PublicAlias.lean'
 alias.write_text('import sl3_F_2.flag_middle_ten_final_mode_reduction18.Main\nnamespace Sl3Rank.BinaryMinor.FinalModesActualReplay\nopen Matrix Finset Bits Sl3 Sl3.FlagTenCodes\n theorem actual_rep0_ordinary_completion_impossible (C : CompletionAt 0) : False :=\n  FinalModes.actual_rep0_impossible C\n theorem actual_rep10_ordinary_completion_impossible (C : CompletionAt 10) : False :=\n  FinalModes.actual_rep10_impossible C\nend Sl3Rank.BinaryMinor.FinalModesActualReplay\n#print axioms Sl3Rank.BinaryMinor.FinalModesActualReplay.actual_rep0_ordinary_completion_impossible\n#print axioms Sl3Rank.BinaryMinor.FinalModesActualReplay.actual_rep10_ordinary_completion_impossible\n#print axioms Sl3Rank.BinaryMinor.FinalModes.actual_domain_memberships\n#print axioms Sl3Rank.BinaryMinor.two_mode_separator_impossible\n')
 r,out=compile_file('PublicAlias',alias,output/'PublicAlias.olean');records.append(r)
 parsed=[{x.strip() for x in raw.split(',')} for raw in re.findall(r'depends on axioms:\s*\[([^]]*)\]',out,re.S)];assert parsed==[ACTUAL,ACTUAL,ACTUAL,STD],parsed
 receipt={'status':'FRESH_SOURCE_ACTUAL_FINAL_REP0_REP10_ORDINARY_COMPLETIONS_IMPOSSIBLE_REPLAY_PASS','started_utc':start,'stopped_utc':utc(),'elapsed_seconds':time.monotonic()-tick,'new_sources_compiled':len(sources),'source_hashes_checked':len(meta['formal_source_hashes']),'generated_exports_byte_checked':270,'qualified_actual_axioms':sorted(ACTUAL),'qualified_generic_axioms':sorted(STD),'new_native_premises':0,'records':records,'production_changed':False,'rep0_impossible_complete':True,'rep10_impossible_complete':True,'actual_no_FLAG_five_complete':False,'global_tensor_rank_claim':None}
 (output/'replay.json').write_text(json.dumps(receipt,indent=2)+'\n');print(json.dumps({k:v for k,v in receipt.items() if k!='records'},indent=2))
if __name__=='__main__':main()
