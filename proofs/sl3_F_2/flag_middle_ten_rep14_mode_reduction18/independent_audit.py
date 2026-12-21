"""Direct actual-domain/dual and residual-floor review; no primary helpers."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib, importlib.util, json, time
HERE=Path(__file__).resolve().parent; ROOT=HERE.parents[2]; P=HERE.parent
PINS={'data.json':'cbd75c866c578ab6d90fc7d4e778649e5cad3bf242fadbd612fea9bd4745e77c','verify.py':'d5937c36955d3eb35bef5a4257fb4484e31106dec5fb3abe27a30388ad212519','residual_floor_data.json':'454f034891d70b82a9b4b4e191279bacb05d8d229446bd553c67744ac1720d6a','verify_residual_floor.py':'2ae6451e5ed459aaa63210b7cff3f274b6a174e93729390dc07d1dc66ddb52f7'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def mod(p,n):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def basis(vs):
 ps={}
 for v in vs:
  while v:
   i=v.bit_length()-1
   if i in ps:v^=ps[i]
   else:ps[i]=v;break
 return [ps[i]for i in sorted(ps)]
def main():
 st=time.monotonic()
 for n,h in PINS.items():assert sha(HERE/n)==h
 keep={n:sha(HERE/n)for n in ['verification.json','residual_floor_verification.json']}
 helper=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(helper)=='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
 A=mod(helper,'direct_rep14_actual');d=json.loads((HERE/'data.json').read_text());f=json.loads((HERE/'residual_floor_data.json').read_text())
 for dd in (d,f):
  for rel,pin in dd['dependencies'].items():assert sha(ROOT/rel)==pin
 W=[1,2,32,64];Q=[2,4,8,16,32,64,128];first=[1,2,3,3,4,5,5,5,7,9,12,15,15]
 assert d['fixed_first']==first and d['first_code_index']==14 and d['unrestricted_other_full_basis']==Q
 geo={v:{'physical':A.lin(W,v),'rank':A.rank(A.rows(A.lin(W,v))),'rad':basis(sorted(A.radical(A.lin(W,v))))}for v in range(1,16)}
 weights={v:sum(A.dot(q,v)for q in first)for v in geo}
 tight=[v for v in geo if weights[v]==geo[v]['rank']];near=[v for v in geo if weights[v]==geo[v]['rank']+1]
 assert tight==d['tight_inputs']==[8,13,15] and near==d['near_inputs']==[]
 flags=[v for v in geo if not any(A.mul(A.mat(geo[v]['physical']),A.mat(geo[v]['physical'])))and weights[v]==6]
 assert flags==[2,3,5]
 opts=[]
 for v in flags:
  rad=geo[v]['rad'];xcoord=next(c for c in range(16)if A.lin(rad,c)==1)
  masks=[m for m in range(1,16)if not A.dot(m,xcoord)];assert len(masks)==7
  opts.append([(m,[A.lin(rad,c)for c in range(16)if not A.dot(m,c)])for m in masks])
 records=d['all343_single_mode_choices'];assert len(records)==343 and [r['mode_choice']for r in records]==list(range(343))
 target=sum(A.tr(w,b,c)<<(49*k+7*i+j)for k,w in enumerate(W)for i,b in enumerate(Q)for j,c in enumerate(Q))
 counts=Counter();pairings=domains_checked=0
 for index,(choices,r)in enumerate(zip(product(*opts),records)):
  assert r['line_masks']==[c[0]for c in choices]
  domains=[]
  for slot,q in enumerate(first):
   constraints=[1]
   for v in tight:
    if A.dot(q,v):constraints+=geo[v]['rad']
   for v,(_,kernel)in zip(flags,choices):
    if A.dot(q,v):constraints+=kernel
   allowed={c for c in range(256)if all(not A.dot(c,w)for w in constraints)}
   assert A.span(r['chosen_mode_full_domains'][slot])==allowed
   assert len(r['chosen_mode_full_domains'][slot])==A.rank(r['chosen_mode_full_domains'][slot])
   domains.append(allowed);domains_checked+=1
  kind=r['kind'];counts[kind]+=1
  if kind=='LINEAR_SEPARATOR':
   h=r['separator196'];assert 0<h<1<<196 and A.dot(h,target)
   for q,bs in zip(first,r['chosen_mode_full_domains']):
    for b,c in product(bs,Q):
     g=sum((A.dot(b,u)&A.dot(c,v))<<(49*k+7*i+j)for k in range(4)if q>>k&1 for i,u in enumerate(Q)for j,v in enumerate(Q))
     assert not A.dot(h,g);pairings+=1
  elif kind=='SINGLE_POINT_CAPACITY':
   cap=sum(any(A.dot(c,2)for c in cs)for cs in domains);assert cap==5
   assert r['physical_input']==2 and r['paired_physical_input']==3 and r['quotient_input']==1
   assert r['capacity']==5 and r['required_inside_floor']==6
   assert r['all8_common_line_failures']==[{'common_I_line':ell,'quotient_input':1,'physical_input':2,'capacity':5,'required_inside_floor':6}for ell in range(8)]
  else:assert kind=='RETAINED'
 assert counts==d['counts']=={'LINEAR_SEPARATOR':315,'SINGLE_POINT_CAPACITY':12,'RETAINED':16}
 parent=json.loads((P/'flag_middle_ten_static_ram_replacements18/data.json').read_text());p14=next(c for c in parent['cases']if c['index']==14)
 assert len(p14['orientations'])==1
 assert [r['mode_choice']for r in records if r['kind']=='RETAINED']==p14['orientations'][0]['U_survivors']
 assert not d['whole_rep14_excluded'] and d['solver_calls']==0
 # Actual commuting neighbor premise and complete binary common-line cases.
 assert f['point_x']==1 and f['neighbor_FLAG_pair']==[2,3] and 2^3==1
 for y in (1,2,3):
  assert not any(A.mul(A.mat(y),A.mat(y))) and A.rank(A.rows(y))==4
 for y in (2,3):assert 1 in A.radical(y)and y in A.radical(1)
 assert len(f['all28_paired_scalar_cases'])==28
 for (j,e),r in zip(product(range(14),range(2)),f['all28_paired_scalar_cases']):
  ws=[j+5*e,j+5*(1-e)];valid=all(w>=5 and w!=5 for w in ws)
  assert valid==(j>=6)
  assert r=={'inside_count':j,'common_I_first_bit':e,'paired_full_weights':ws,'strict_and_not_five':valid}
 assert f['conclusion_inside_count_at_least']==6
 # Supplemental ordinary round trips, avoiding main() and receipt writes.
 assert mod(HERE/'verify.py','rep14_primary_roundtrip').compute()==d
 assert mod(HERE/'verify_residual_floor.py','rep14_floor_roundtrip').compute()==f
 for n,h in {**PINS,**keep}.items():assert sha(HERE/n)==h
 out={'status':'INDEPENDENT_REP14_315_UNRESTRICTED_OTHER_MODE_DUALS_AND12_NEIGHBOR_FLOOR_FAILS_PASS','independent_source_sha256':sha(Path(__file__)),'primary_pins':PINS,'complete_mode_choices':343,'full_slot_domain_sets':domains_checked,'linear_separators':315,'literal_generator_dual_pairings':pairings,'single_point_capacity_five':12,'retained_parent_mode_choices':16,'residual_scalar_cases':28,'whole_rep14_excluded':False,'solver_calls':0,'primary_receipts_unchanged':True,'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
