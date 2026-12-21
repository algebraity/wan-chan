"""Fresh kernel replay of the generic certificate engine and all64 rep14 product leaves."""
import argparse,concurrent.futures,datetime,hashlib,json,os,pathlib,re,subprocess,time
ROOT=pathlib.Path(__file__).resolve().parents[2]
LEAN=pathlib.Path('/hdd/math/wan-chan-ranks/.work/agent3/lean-4.34.1-linux/bin/lean')
MATHLIB=pathlib.Path('/tmp/sl3rank-mathlib-4.34.1')
STD={'propext','Classical.choice','Quot.sound'}
def utc():return datetime.datetime.now(datetime.timezone.utc).isoformat()
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',default='.work/agent3/rep14_product_fresh_source_replay');args=ap.parse_args();output=ROOT/args.output;output.mkdir(parents=True,exist_ok=True)
 meta=json.loads((ROOT/'lean/sl3_F_2/flag_middle_ten_static_ram_replacements18/product_verification.json').read_text());pins=meta['formal_source_hashes']
 for path,digest in pins.items():assert sha(ROOT/path)==digest,path
 assert sha(ROOT/meta['generator'])==meta['generator_sha256']
 assert sha(ROOT/'proofs/sl3_F_2/flag_middle_ten_static_ram_replacements18/data.json')==meta['source_data_sha256']
 generated=output/'generated';subprocess.run(['python3',str(ROOT/meta['generator']),'--out',str(generated)],cwd=ROOT,check=True,capture_output=True,text=True,env=dict(os.environ,PYTHONDONTWRITEBYTECODE='1'))
 for p in generated.iterdir():assert p.read_bytes()==(ROOT/'lean/sl3_F_2/flag_middle_ten_static_ram_replacements18'/p.name).read_bytes(),p.name
 sources={'.'.join(pathlib.Path(path).relative_to('lean').with_suffix('').parts):ROOT/path for path in pins}
 owned={p.parent.name for p in sources.values()};cache=ROOT/'lean/.lake/build/lib/lean';lib=output/'lib';lib.mkdir(exist_ok=True)
 for child in cache.iterdir():
  dst=lib/child.name
  if child.name!='sl3_F_2' and not dst.exists():dst.symlink_to(child,target_is_directory=child.is_dir())
 package=lib/'sl3_F_2';package.mkdir(exist_ok=True)
 for child in (cache/'sl3_F_2').iterdir():
  dst=package/child.name
  if child.name not in owned and not dst.exists():dst.symlink_to(child,target_is_directory=child.is_dir())
 for name in owned:
  local=package/name;local.mkdir(exist_ok=True)
  for child in (cache/'sl3_F_2'/name).iterdir():
   module='sl3_F_2.'+name+'.'+child.stem;dst=local/child.name
   if module not in sources and not dst.exists():dst.symlink_to(child)
 paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'));env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
 started=utc();tick=time.monotonic();records=[]
 def compile_one(module):
  src=sources[module];dest=lib/pathlib.Path(*module.split('.')).with_suffix('.olean');begin=time.monotonic();cp=subprocess.run([str(LEAN),'-o',str(dest),str(src)],cwd=ROOT,env=env,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT);(output/(src.stem+'.log')).write_text(cp.stdout)
  assert cp.returncode==0 and 'error:' not in cp.stdout and 'sorryAx' not in cp.stdout,(module,cp.stdout[-4000:])
  for raw in re.findall(r'depends on axioms:\s*\[([^]]*)\]',cp.stdout,re.S):assert {x.strip() for x in raw.split(',')}<=STD,(module,raw)
  print(module,'PASS',flush=True);return dict(source=str(src.relative_to(ROOT)),elapsed_seconds=time.monotonic()-begin)
 seen=set();order=[]
 def visit(module):
  if module in seen:return
  seen.add(module)
  for dep in re.findall(r'^import ([\w.]+)$',sources[module].read_text(),re.M):
   if dep in sources:visit(dep)
  order.append(module)
 for module in sorted(sources):visit(module)
 checks=[m for m in order if '.ProductCheck' in m];products='sl3_F_2.flag_middle_ten_static_ram_replacements18.Products'
 for module in order:
  if module not in checks and module!=products:records.append(compile_one(module))
 with concurrent.futures.ThreadPoolExecutor(max_workers=8) as pool:records.extend(pool.map(compile_one,checks))
 records.append(compile_one(products))
 alias=output/'PublicAlias.lean';alias.write_text('''import sl3_F_2.flag_middle_ten_static_ram_replacements18.Products
import sl3_F_2.flag_near5_exclusion18.CertificateRounds
#print axioms Sl3Rank.BinaryMinor.Rep14Products.all_coefficient_leaves_impossible
#print axioms Sl3Rank.BinaryMinor.CoefficientLeaf.impossible
#print axioms Sl3Rank.BinaryMinor.rank_one_linear_consequence
''');cp=subprocess.run([str(LEAN),'-o',str(output/'PublicAlias.olean'),str(alias)],cwd=ROOT,env=env,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT);(output/'PublicAlias.log').write_text(cp.stdout);assert cp.returncode==0 and 'sorryAx' not in cp.stdout and 'error:' not in cp.stdout,cp.stdout
 parsed=[{x.strip() for x in raw.split(',')} for raw in re.findall(r'depends on axioms:\s*\[([^]]*)\]',cp.stdout,re.S)];assert parsed==[STD,STD,STD],parsed
 receipt=dict(status='FRESH_SOURCE_ALL64_REP14_COEFFICIENT_PRODUCT_LEAVES_REPLAY_PASS',started_utc=started,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,sources_compiled=len(sources),source_hashes_checked=len(pins),regenerated_export_files=len(list(generated.iterdir())),qualified_axioms=sorted(STD),new_native_premises=0,records=records,actual_domain_coefficient_instantiation_pending=True,complete_no_FLAG_five_pending=True,production_changed=False,global_tensor_rank_claim=None)
 (output/'replay.json').write_text(json.dumps(receipt,indent=2)+'\n');print(json.dumps({k:v for k,v in receipt.items() if k!='records'},indent=2))
if __name__=='__main__':main()
