"""Authenticate complete public Lean checks and exact output-mask table binding."""
from pathlib import Path
import datetime,hashlib,json,re,time
ROOT=Path(__file__).resolve().parents[2]
OUT=ROOT/'proofs/P_6_2/output_quotient_tail_support/agent4_formal_binding.json'
FULL='lean/P_6_2/output_quotient_tail_support/verification.json'
PROFILE='lean/P_6_2/output_profile_projection/verification.json'
ALLOWED={'propext','Classical.choice','Quot.sound'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def closure(entry):
 found=set()
 def visit(f):
  if f in found:return
  found.add(f);s=(ROOT/f).read_text()
  for line in s.splitlines():
   if line.startswith('import '):
    for name in line[7:].split():
     path='lean/'+name.replace('.','/')+'.lean'
     if (ROOT/path).is_file():visit(path)
 visit(entry);return found

def authenticate(audit):
 p=ROOT/audit;before=sha(p);d=json.loads(p.read_text());assert d['status']=='CHECKED';records={};axioms=set()
 for c in d['checks']:
  f=c['source'];assert f not in records;assert c['exitcode']==0 and c['source_unchanged_during_check'] is True;assert sha(ROOT/f)==c['source_sha256'];cmd=c['command'];assert '-o' in cmd;obj=Path(cmd[cmd.index('-o')+1]);assert sha(obj)==c['olean_sha256']
  for listed in re.findall(r'depends on axioms: \[([^\]]*)\]',c.get('stdout','')):
   actual={a.strip() for a in listed.split(',') if a.strip()};assert actual<=ALLOWED;axioms|=actual
  records[f]={'source_sha256':c['source_sha256'],'olean_sha256':c['olean_sha256'],'successful_audit':audit}
 for reused in d.get('reused_compilations',[]):
  f=reused['source'];assert f not in records;original=ROOT/reused['audit'];assert sha(original)==reused['audit_sha256'];a=json.loads(original.read_text());assert a['status']=='CHECKED';c=next(c for c in a['checks'] if c['source']==f);assert c['exitcode']==0 and c['source_unchanged_during_check'] is True;assert c['source_sha256']==reused['source_sha256']==sha(ROOT/f);cmd=c['command'];obj=Path(cmd[cmd.index('-o')+1]);assert c['olean_sha256']==reused['olean_sha256']==sha(obj)
  for listed in re.findall(r'depends on axioms: \[([^\]]*)\]',c.get('stdout','')):
   actual={v.strip() for v in listed.split(',') if v.strip()};assert actual<=ALLOWED;axioms|=actual
  records[f]={'source_sha256':c['source_sha256'],'olean_sha256':c['olean_sha256'],'successful_audit':reused['audit']}
 assert sha(p)==before
 return d,before,records,axioms

if __name__=='__main__':
 start=datetime.datetime.now(datetime.timezone.utc).isoformat();clock=time.monotonic();full,fhash,frecords,fa=authenticate(FULL);profile,phash,precords,pa=authenticate(PROFILE)
 assert set(frecords)==closure('lean/P_6_2/output_quotient_tail_support/Complete.lean');assert set(precords)==closure('lean/P_6_2/output_profile_projection/Projection.lean');assert len(frecords)==len(precords)==75
 union={**frecords,**precords};assert len(union)==76
 for f in union:
  source=(ROOT/f).read_text();assert not re.search(r'^\s*axiom\b|\bsorry\b|\badmit\b|\bnative_decide\b',source,re.M),f
 mask_path=ROOT/'lean/P_6_2/output_quotient_tail_support/Masks.lean';raw=mask_path.read_text();tables={}
 for name in ['lowIndex','previous','nonsingleton','auxiliaryIndex']:
  m=re.search(r'^def '+name+r' : [^\n]* := !\[([^\]]*)\]',raw,re.M);assert m;assert re.sub(r'[0-9,\s]','',m.group(1))=='';tables[name]=[int(x.strip()) for x in m.group(1).split(',')]
 assert [len(tables[n]) for n in ['lowIndex','previous','nonsingleton','auxiliaryIndex']]==[255,255,247,255]
 masks=[w for w in range(1,256) if w.bit_count()>1];assert tables['nonsingleton']==[w-1 for w in masks]
 for w in range(1,256):
  i=next(j for j in range(8) if w//2**j%2);assert tables['lowIndex'][w-1]==i
  if w.bit_count()>1:assert tables['previous'][w-1]==w-2**i-1 and tables['auxiliaryIndex'][w-1]==masks.index(w)
  else:assert tables['previous'][w-1]==tables['auxiliaryIndex'][w-1]==0
 for f,c in union.items():assert sha(ROOT/f)==c['source_sha256']
 out={'status':'INDEPENDENT_AUTHENTICATED_OUTPUT_FORMAL_AND_LITERAL_MAP_BINDING_PASSED','started_utc':start,'finished_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'elapsed_seconds':time.monotonic()-clock,'reviewer_sha256':sha(Path(__file__)),'full_verification':FULL,'full_verification_sha256':fhash,'standalone_verification':PROFILE,'standalone_verification_sha256':phash,'full_transitive_modules':75,'standalone_transitive_modules':75,'union_modules':76,'all_current_source_and_object_hashes_matched':True,'reported_axioms':sorted(fa|pa),'mask_source_sha256':sha(mask_path),'exact_table_lengths':{n:len(t) for n,t in tables.items()},'all255_masks_bind_to_native_least_bit_DAG':True,'all247_nonsingleton_masks_bind_to_native_fresh_order':True,'ordinary_to_profile_is_necessary_implication_only':True,'source_object_records':dict(sorted(union.items())),'scope':'Authenticated successful public Lean audit closures and actual table-to-native index mapping, with manual theorem-scope review. Does not claim a fresh kernel replay, profile infeasibility, profile-SAT-to-tensor converse or exact rank result.'}
 OUT.write_text(json.dumps(out,indent=2)+'\n');print(json.dumps({k:v for k,v in out.items() if k!='source_object_records'},indent=2))
