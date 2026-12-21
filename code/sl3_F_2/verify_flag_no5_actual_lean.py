#!/usr/bin/env python3
"""Fresh three-module actual no-FLAG-five composition over pinned frozen leaf objects.
The leaf source inventories are checked, not recompiled by this composition-only audit.
No solver, production manifest or retained RAM history is changed.
"""
import argparse,datetime,hashlib,json,os,pathlib,re,subprocess,time
ROOT=pathlib.Path(__file__).resolve().parents[2]
REL=pathlib.Path('lean/sl3_F_2/flag_near5_exclusion18')
LEAN=pathlib.Path('/hdd/math/wan-chan-ranks/.work/agent3/lean-4.34.1-linux/bin/lean')
MATHLIB=pathlib.Path('/tmp/sl3rank-mathlib-4.34.1')
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def utc():return datetime.datetime.now(datetime.timezone.utc).isoformat()
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',default='.work/agent3/no_flag_five_composition_parent');a=ap.parse_args();output=ROOT/a.output;output.mkdir(parents=True,exist_ok=True)
 meta=json.loads((ROOT/REL/'actual_verification.json').read_text())
 def pins():
  for k in ['formal_source_hashes','input_hashes','leaf_receipt_hashes']:
   for p,h in meta[k].items():assert sha(ROOT/p)==h,(k,p)
 pins();cache=ROOT/'lean/.lake/build/lib/lean';lib=output/'lib';lib.mkdir(exist_ok=True)
 for p in cache.iterdir():
  q=lib/p.name
  if p.name!='sl3_F_2' and not q.exists():q.symlink_to(p,target_is_directory=p.is_dir())
 package=lib/'sl3_F_2';package.mkdir(exist_ok=True)
 for p in (cache/'sl3_F_2').iterdir():
  q=package/p.name
  if p.name!=REL.name and not q.exists():q.symlink_to(p,target_is_directory=p.is_dir())
 local=package/REL.name;local.mkdir(exist_ok=True);fresh={'Cases','FlagTransport','Main'}
 for p in (cache/'sl3_F_2'/REL.name).iterdir():
  q=local/p.name
  if p.stem not in fresh and not q.exists():q.symlink_to(p)
 paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
 env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
 allowed=set(meta['qualified_axioms']);baseline=set(json.loads((ROOT/meta['baseline_verification']).read_text())['qualified_axioms']);assert allowed<=baseline and len(allowed)==74
 records=[];started=utc();tick=time.monotonic()
 def compile(src,dest):
  begin=time.monotonic();cp=subprocess.run([str(LEAN),'-o',str(dest),str(src)],cwd=ROOT,env=env,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
  (output/(src.stem+'.log')).write_text(cp.stdout)
  assert cp.returncode==0 and 'error:'not in cp.stdout and 'sorryAx'not in cp.stdout,(src,cp.stdout[-6000:])
  parsed=[{x.strip()for x in raw.split(',')}for raw in re.findall(r'depends on axioms:\s*\[([^]]*)\]',cp.stdout,re.S)]
  assert parsed and all(x==allowed for x in parsed),(src,parsed)
  records.append(dict(source=str(src),seconds=time.monotonic()-begin,qualified_axioms=sorted(allowed)))
  print(src.name,'PASS',records[-1]['seconds'],flush=True)
 for n in ['Cases','FlagTransport','Main']:compile(ROOT/REL/(n+'.lean'),local/(n+'.olean'))
 alias=output/'PublicAlias.lean';alias.write_text(meta['public_alias_source']);compile(alias,output/'PublicAlias.olean')
 pins();receipt=dict(status='FRESH_THREE_MODULE_ACTUAL_NO_FLAG_FIVE_COMPOSITION_LEAN_PASS',started_utc=started,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,records=records,formal_pins=len(meta['formal_source_hashes']),input_pins=len(meta['input_hashes']),leaf_receipt_pins=len(meta['leaf_receipt_hashes']),qualified_axioms=sorted(allowed),new_native_premises=0,leaf_dependencies_cached=True,leaf_recompilation=False,production_changed=False,global_tensor_rank_claim=None)
 (output/'replay.json').write_text(json.dumps(receipt,indent=2)+'\n');print(json.dumps(receipt,indent=2))
if __name__=='__main__':main()
