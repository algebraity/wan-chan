"""Bind the separately audited all-frame leaf to an independently recovered DAG path."""
from pathlib import Path
from functools import lru_cache
from itertools import product
import hashlib, importlib.util, json
HERE=Path(__file__).resolve().parent
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
sp=importlib.util.spec_from_file_location('agent4_hard_domain_helpers',HERE/'independent_audit.py')
I=importlib.util.module_from_spec(sp);sp.loader.exec_module(I)
assert sha(HERE/'data.json')==I.DATA and sha(HERE/'certificates.json')==I.CERT
assert sha(HERE/'analytic_full512_audit.py')=='3750b375acfd6af8f372572a8a770ee1bc098b34040d72713f0c9323cb0739a8'
peer=json.loads((HERE/'analytic_full512_audit.json').read_text())
assert peer['status']=='ANALYTIC_INDEPENDENT_HARD161_ALL168_FULL512_LEAF_PASS'
assert peer['data_sha256']==I.DATA and peer['certificates_sha256']==I.CERT
r=next(r for r in json.loads((HERE/'certificates.json').read_text())if r['profile']==161)
targets=[i for i,n in enumerate(r['nodes'])if n.get('leaf')=='FULL512_ALL_FRAMES']
assert targets==[758]
@lru_cache(None)
def path(nid):
 if nid==758:return ()
 n=r['nodes'][nid]
 if 'unique_children' in n:
  for j,c in enumerate(n['unique_children']):
   tail=path(c)
   if tail is not None:return((nid,j,c),)+tail
 return None
steps=path(r['root']);assert steps is not None and len(steps)==7
D=json.loads((I.P/'semisimple_near5_thirteen_ten_completion_query18/input.json').read_text())
first=D['selected_profiles309'][161]
aa=tuple(map(tuple,I.T.system(first)[2]));cc=aa;left=list(range(len(r['constraints'])))
for nid,j,child in steps:
 n=r['nodes'][nid];ci=n['split_constraint_index'];assert ci in left
 kind,v=r['constraints'][ci];assert kind=='RANK4_SIX'
 _,lines,_=I.uppers(v);pairs=[];lookup={};mapping=[]
 for au,cu in product(lines,repeat=2):
  ad=list(aa);cd=list(cc)
  for t,q in enumerate(first):
   if I.A.dot(q,v):ad[t]=I.intersection(aa[t],au);cd[t]=I.intersection(cc[t],cu)
  pair=tuple(ad),tuple(cd)
  if pair not in lookup:lookup[pair]=len(pairs);pairs.append(pair)
  mapping.append(lookup[pair])
 assert mapping==n['all_choice_to_unique_child'] and n['unique_children'][j]==child
 aa,cc=pairs[j];left.remove(ci)
context={'profile':161,'node':758,'A_full_bases':[list(b)for b in aa],
         'C_full_bases':[list(b)for b in cc],'remaining_constraints':left}
h=hashlib.sha256(json.dumps(context,separators=(',',':')).encode()).hexdigest()
assert context==peer['full_domain_context'] and h==peer['full_domain_context_sha256']
odd=I.P/'semisimple_near5_thirteen_balanced_ten_odd_subcover18/data.json'
assert sha(odd)=='0e63a2cdedebab5c0e4d78c9027ef7cdc08180ab83bf7b7b44197c76c0b36993'
out={'status':'INDEPENDENT_FULL512_DAG_CONTEXT_MATCH_PASS','data_sha256':I.DATA,
     'certificates_sha256':I.CERT,'independent_source_sha256':sha(Path(__file__)),
     'main_independent_audit_source_sha256':sha(HERE/'independent_audit.py'),
     'full_domain_context_sha256':h,'independently_recovered_path':[list(z)for z in steps],
     'peer_full512_audit_source_sha256':sha(HERE/'analytic_full512_audit.py'),
     'peer_full512_receipt_sha256':sha(HERE/'analytic_full512_audit.json'),
     'prior_odd30_data_sha256':sha(odd),'full_context_matches':True,'formal_pending':True}
(HERE/'independent_context_check.json').write_text(json.dumps(out,indent=2)+'\n')
print(json.dumps(out,indent=2))
