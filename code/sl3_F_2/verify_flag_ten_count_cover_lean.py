#!/usr/bin/env python3
"""Fresh-source kernel replay of the actual canonical 11520-to64 histogram cover.
No process, solver, production manifest, or retained RAM certificate is changed.
"""
import argparse, concurrent.futures, datetime, hashlib, json, os, pathlib, re, subprocess, time
ROOT=pathlib.Path(__file__).resolve().parents[2]
REL=pathlib.Path('lean/sl3_F_2/flag_minimal_live13_middle_ten_codes18')
LEAN=pathlib.Path('/hdd/math/wan-chan-ranks/.work/agent3/lean-4.34.1-linux/bin/lean')
MATHLIB=pathlib.Path('/tmp/sl3rank-mathlib-4.34.1')
STD={'propext','Classical.choice','Quot.sound'}
ACTUAL=STD|{'Sl3Rank.Sl3.verify_E12_t12._native.native_decide.ax_1_1'}|{f'Sl3Rank.PC.cert_{i}._native.native_decide.ax_1_1' for i in range(70)}
def utc():return datetime.datetime.now(datetime.timezone.utc).isoformat()
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',default='.work/agent3/flag_ten_count_cover_replay');ap.add_argument('--jobs',type=int,default=6);a=ap.parse_args()
 output=ROOT/a.output;output.mkdir(parents=True,exist_ok=True)
 meta=json.loads((ROOT/REL/'histogram_verification.json').read_text())
 for p,h in meta['formal_source_hashes'].items():assert sha(ROOT/p)==h,('source pin',p)
 for p,h in meta['input_hashes'].items():assert sha(ROOT/p)==h,('input pin',p)
 subprocess.run(['python3','code/sl3_F_2/generate_flag_ten_count_cover.py','--output',str(output/'generated')],cwd=ROOT,check=True)
 for p in (output/'generated').glob('*.lean'):assert p.read_bytes()==(ROOT/REL/p.name).read_bytes(),p.name
 sources={n:ROOT/REL/(n+'.lean') for n in meta['compile_sources']}
 cache=ROOT/'lean/.lake/build/lib/lean';lib=output/'lib';lib.mkdir(exist_ok=True)
 for c in cache.iterdir():
  t=lib/c.name
  if c.name!='sl3_F_2' and not t.exists():t.symlink_to(c,target_is_directory=c.is_dir())
 package=lib/'sl3_F_2';package.mkdir(exist_ok=True)
 for c in (cache/'sl3_F_2').iterdir():
  t=package/c.name
  if c.name!=REL.name and not t.exists():t.symlink_to(c,target_is_directory=c.is_dir())
 local=package/REL.name;local.mkdir(exist_ok=True)
 for c in (cache/'sl3_F_2'/REL.name).iterdir():
  t=local/c.name
  if c.stem not in sources and not t.exists():t.symlink_to(c)
 paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
 env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
 deps={n:set(re.findall(r'^import sl3_F_2\.flag_minimal_live13_middle_ten_codes18\.(\w+)$',p.read_text(),re.M))&sources.keys() for n,p in sources.items()}
 records=[];start=utc();tick=time.monotonic()
 def compile_file(name,src,dest):
  t=time.monotonic();cp=subprocess.run([str(LEAN),'-o',str(dest),str(src)],cwd=ROOT,env=env,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
  (output/(name+'.log')).write_text(cp.stdout)
  assert cp.returncode==0 and 'error:' not in cp.stdout and 'sorryAx' not in cp.stdout,(name,cp.stdout[-4000:])
  for raw in re.findall(r'depends on axioms:\s*\[([^]]*)\]',cp.stdout,re.S):assert {x.strip() for x in raw.split(',')}<=ACTUAL,(name,raw)
  print(name,'PASS',round(time.monotonic()-t,3),flush=True)
  return {'source':str(src.relative_to(ROOT)),'seconds':time.monotonic()-t},cp.stdout
 done=set();pending=set(sources);running={}
 with concurrent.futures.ThreadPoolExecutor(max_workers=a.jobs) as pool:
  while pending or running:
   ready=sorted(n for n in pending if deps[n]<=done)
   for n in ready:
    if len(running)>=a.jobs:break
    running[pool.submit(compile_file,n,sources[n],local/(n+'.olean'))]=n;pending.remove(n)
   assert running,('cyclic dependencies',pending)
   finished,_=concurrent.futures.wait(running,return_when=concurrent.futures.FIRST_COMPLETED)
   for f in finished:
    n=running.pop(f);r,_=f.result();records.append(r);done.add(n)
 alias=output/'PublicAlias.lean'
 alias.write_text('''import sl3_F_2.flag_minimal_live13_middle_ten_codes18.ActualCover
namespace Sl3Rank.Sl3.FlagTenCountReplay
open Matrix Finset Bits FlagTenCodes
 theorem actual_full_premise_cover
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 1))=13) :
    ∃ E : Decomp (Fin 4) (Fin 7) (Fin 7) 13,
      E.eval=tau.map R Q Q ∧ (∀ t,E.a t≠0) ∧
      (∃ i : Fin 64,multiplicity E=survivors.getD i (fun _ => 0)) ∧
      ∃ e : Fin 13 ≃ selected D,∀ t,
        E.a t=R*ᵥ D.b (e t) ∧ E.b t=Q*ᵥ D.a (e t) ∧ E.c t=Q*ᵥ D.c (e t) ∧
        D.a (e t) ⬝ᵥ vec 8 1=0 ∧ D.c (e t) ⬝ᵥ vec 8 1=0 :=
  actual_sixty_four_histograms D hD hl
end Sl3Rank.Sl3.FlagTenCountReplay
#print axioms Sl3Rank.Sl3.FlagTenCountReplay.actual_full_premise_cover
#print axioms Sl3Rank.Sl3.FlagTenCodes.complete_count_cover
#print axioms Sl3Rank.Sl3.FlagTenCodes.parameters_complete
''')
 r,out=compile_file('PublicAlias',alias,output/'PublicAlias.olean');records.append(r)
 parsed=[{x.strip() for x in raw.split(',')} for raw in re.findall(r'depends on axioms:\s*\[([^]]*)\]',out,re.S)]
 assert parsed==[ACTUAL,STD,STD],parsed
 receipt={'status':'FRESH_SOURCE_ACTUAL_CANONICAL_64_HISTOGRAM_COVER_REPLAY_PASS','started_utc':start,'stopped_utc':utc(),'elapsed_seconds':time.monotonic()-tick,'compiled_sources':len(sources),'source_hashes_checked':len(meta['formal_source_hashes']),'generated_exports_byte_checked':31,'qualified_actual_axioms':sorted(ACTUAL),'qualified_generic_axioms':sorted(STD),'new_native_premises':0,'records':records,'production_changed':False,'actual_ten_orbit_cover_complete':False,'actual_no_FLAG_five_complete':False,'global_tensor_rank_claim':None}
 (output/'replay.json').write_text(json.dumps(receipt,indent=2)+'\n');print(json.dumps({k:v for k,v in receipt.items() if k!='records'},indent=2))
if __name__=='__main__':main()
