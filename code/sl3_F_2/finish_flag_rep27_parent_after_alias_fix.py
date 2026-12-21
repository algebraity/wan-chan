"""Finish a fresh rep27 replay after correcting its final diagnostic name.

All241 sources have already compiled in the supplied isolated overlay. This
checks those exact sources/exports/logs and recompiles only the corrected
public alias; it does not repeat the successful source phase.
"""
import ast,datetime,hashlib,json,os,pathlib,re,subprocess,time
ROOT=pathlib.Path(__file__).resolve().parents[2]
OUT=ROOT/'.work/agent3/root_rep27_actual_20261015_1802'
REL=pathlib.Path('lean/sl3_F_2/flag_middle_ten_rep27_mode_reduction18')
LEAN=pathlib.Path('/hdd/math/wan-chan-ranks/.work/agent3/lean-4.34.1-linux/bin/lean')
MATHLIB=pathlib.Path('/tmp/sl3rank-mathlib-4.34.1')
STD={'propext','Classical.choice','Quot.sound'}
ACTUAL=STD|{'Sl3Rank.Sl3.verify_E12_t12._native.native_decide.ax_1_1'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def utc():return datetime.datetime.now(datetime.timezone.utc).isoformat()
def main():
 start=utc();tick=time.monotonic();meta=json.loads((ROOT/REL/'verification.json').read_text())
 for kind in ['formal_source_hashes','input_hashes']:
  for p,h in meta[kind].items():assert sha(ROOT/p)==h,(kind,p)
 exports=list((OUT/'generated').glob('*.lean'));assert len(exports)==236
 for p in exports:assert p.read_bytes()==(ROOT/REL/p.name).read_bytes(),p.name
 records=[]
 for source in meta['compile_sources']:
  module=str(pathlib.Path(source).relative_to('lean')).removesuffix('.lean').replace('/','.')
  log=OUT/(module.replace('.','_')+'.log');olean=OUT/'lib'/pathlib.Path(*module.split('.')).with_suffix('.olean')
  assert log.exists()and olean.exists(),source
  text=log.read_text();assert 'error:'not in text and 'sorryAx'not in text,source
  for raw in re.findall(r'depends on axioms:\s*\[([^]]*)\]',text,re.S):assert{x.strip()for x in raw.split(',')}<=ACTUAL
  records.append({'source':source,'log_sha256':sha(log),'isolated_olean':str(olean.relative_to(ROOT))})
 assert len(records)==241
 producer=ROOT/'code/sl3_F_2/verify_flag_rep27_actual_lean.py'
 tree=ast.parse(producer.read_text());texts=[n.args[0].value for n in ast.walk(tree)if isinstance(n,ast.Call)and isinstance(n.func,ast.Attribute)and n.func.attr=='write_text'and n.args and isinstance(n.args[0],ast.Constant)and isinstance(n.args[0].value,str)and 'namespace Sl3Rank.BinaryMinor.Rep27ActualReplay'in n.args[0].value]
 assert len(texts)==1 and 'Rep27Domains.actual_domains27'in texts[0]and 'Rep27Chain.actual_domains3'not in texts[0]
 alias=OUT/'PublicAlias.lean';old=alias.read_bytes()
 if old!=texts[0].encode():(OUT/'PublicAlias.failed_diagnostic.lean').write_bytes(old)
 log=OUT/'PublicAlias.log'
 if log.exists()and 'unknownIdentifier'in log.read_text():(OUT/'PublicAlias.failed_diagnostic.log').write_bytes(log.read_bytes())
 alias.write_text(texts[0]);cache=ROOT/'lean/.lake/build/lib/lean'
 paths=[OUT/'lib',cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
 env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
 cp=subprocess.run([str(LEAN),'-o',str(OUT/'PublicAlias.olean'),str(alias)],cwd=ROOT,env=env,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
 log.write_text(cp.stdout);assert cp.returncode==0 and 'error:'not in cp.stdout and 'sorryAx'not in cp.stdout,cp.stdout
 parsed=[{x.strip()for x in raw.split(',')}for raw in re.findall(r'depends on axioms:\s*\[([^]]*)\]',cp.stdout,re.S)]
 assert parsed==[ACTUAL,STD,STD],parsed
 receipt={'status':'FRESH_SOURCE_ACTUAL_REP27_PASS_AFTER_FINAL_DIAGNOSTIC_CORRECTION','started_utc':start,'stopped_utc':utc(),'completion_audit_elapsed_s':time.monotonic()-tick,
 'fresh_sources_previously_compiled':241,'local_rep27_sources':239,'paired_floor_sources':2,'source_pins_checked':len(meta['formal_source_hashes']),
 'generated_exports_byte_checked':236,'qualified_actual_axioms':sorted(ACTUAL),'qualified_generic_axioms':sorted(STD),'new_native_premises':0,
 'original_failure':'Only final #print named nonexistent Rep27Chain.actual_domains3, after all241 source compilations had passed; the actual theorem had already printed its expected axioms.',
 'correction':'Exact current reproducer alias prints Rep27Domains.actual_domains27; only this alias was recompiled.',
 'source_phase_unchanged':True,'records':records,'reproducer_sha256':sha(producer),'completion_auditor_sha256':sha(pathlib.Path(__file__)),
 'actual_rep27_excluded':True,'actual_no_FLAG_five_complete':False,'production_changed':False,'global_rank_claim':None}
 dest=ROOT/'results/sl3_F_2/flag_middle_ten_rep27_mode_reduction18';dest.mkdir(exist_ok=True)
 (dest/'actual_parent_audit.json').write_text(json.dumps(receipt,indent=2)+'\n')
 print(json.dumps({k:v for k,v in receipt.items()if k!='records'},indent=2))
if __name__=='__main__':main()
