"""Actual343 full-domain sets, unrestricted-other-mode duals and inside11 caps."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='64d7c51f6260d4d8bf879c044656b02959193d63f574d570f40c40a2d8348056';SOURCE='ad444f11247cbc27432dc9d881fdb9cb9beef32ed9b730ecbf8e8ea3f578890c'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def mod(p,n):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def basis(vs):
 ps={}
 for v in vs:
  while v:
   k=v.bit_length()-1
   if k in ps:v^=ps[k]
   else:ps[k]=v;break
 return [ps[k]for k in sorted(ps)]
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 keep={n:sha(HERE/n)for n in ['data.json','verify.py','verification.json']}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(hp)=='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
 A=mod(hp,'actual_rep2');d=json.loads((HERE/'data.json').read_text())
 for rel,h in d['dependencies'].items():assert sha(ROOT/rel)==h
 W=[1,2,32,64];Q=[2,4,8,16,32,64,128];first=[1,3,3,4,5,5,7,9,9,10,11,12,15]
 assert d['fixed_first']==first and d['first_code_index']==2 and d['unrestricted_other_full_basis']==Q
 geo={v:{'physical':A.lin(W,v),'rank':A.rank(A.rows(A.lin(W,v))),'rad':basis(sorted(A.radical(A.lin(W,v))))}for v in range(1,16)}
 weights={v:sum(A.dot(q,v)for q in first)for v in geo};tight=[v for v in geo if weights[v]==geo[v]['rank']];near=[v for v in geo if weights[v]==geo[v]['rank']+1]
 assert tight==d['tight_inputs']==[11,13,15]and near==d['near_inputs']==[]
 flags=[v for v in geo if not any(A.mul(A.mat(geo[v]['physical']),A.mat(geo[v]['physical'])))and weights[v]==6];assert flags==[2,3,4]
 assert d['three_FLAG_six_inputs']==[{'local':v,'physical':geo[v]['physical'],'rank':4,'radical_basis':geo[v]['rad']}for v in flags]
 options=[]
 for v in flags:
  rad=geo[v]['rad'];xc=next(u for u in range(16)if A.lin(rad,u)==1)
  masks=[m for m in range(1,16)if not A.dot(m,xc)];assert len(masks)==7
  options.append([(m,[A.lin(rad,u)for u in range(16)if not A.dot(m,u)])for m in masks])
 target=sum(A.tr(w,b,c)<<(49*k+7*i+j)for k,w in enumerate(W)for i,b in enumerate(Q)for j,c in enumerate(Q))
 records=d['all343_single_mode_choices'];assert len(records)==343 and [r['mode_choice']for r in records]==list(range(343))
 counts=Counter();live_hist=Counter();pairings=domains=0
 for choices,r in zip(product(*options),records):
  assert r['line_masks']==[c[0]for c in choices];allowed=[]
  for slot,q in enumerate(first):
   constraints=[1]
   for v in tight:
    if A.dot(q,v):constraints+=geo[v]['rad']
   for v,(_,ker)in zip(flags,choices):
    if A.dot(q,v):constraints+=ker
   full={b for b in range(256)if all(not A.dot(b,u)for u in constraints)}
   bs=r['chosen_mode_full_domains'][slot]
   assert len(bs)==A.rank(bs)and A.span(bs)==full;allowed.append(full);domains+=1
  counts[r['kind']]+=1
  if r['kind']=='LINEAR_SEPARATOR':
   h=r['separator196'];assert 0<h<1<<196 and A.dot(h,target);n=0
   for q,bs in zip(first,r['chosen_mode_full_domains']):
    for b,c in product(bs,Q):
     g=sum((A.dot(b,u)&A.dot(c,v))<<(49*k+7*i+j)for k in range(4)if q>>k&1 for i,u in enumerate(Q)for j,v in enumerate(Q))
     assert not A.dot(h,g);pairings+=1;n+=1
   assert n==r['generator_count']
  else:
   assert r['kind']=='INSIDE_LIVE_CAPACITY'
   possible=[i for i,cs in enumerate(allowed)if any(A.dot(c,w)for c in cs for w in W)]
   assert possible==r['possibly_W_live_slots']and len(possible)==r['inside_W_live_upper']<=10
   assert r['required_inside_W_live_lower']==11;live_hist[len(possible)]+=1
 assert counts==d['counts']=={'LINEAR_SEPARATOR':315,'INSIDE_LIVE_CAPACITY':28}
 assert live_hist=={7:4,9:12,10:12}and d['inside_live_capacity_histogram']=={str(k):v for k,v in sorted(live_hist.items())}
 assert d['required_opposite_own_W_live_lower']==16 and d['outside_slot_upper']==5 and d['required_inside_W_live_lower']==16-5==11
 assert not d['needs_common_I_line_case_split']and not d['needs_point_or_pencil_capacity']and not d['needs_FLAG_line_activity_support_lower']and not d['needs_slot_rank_one_minors']
 assert d['one_mode_failure_alone_suffices']and d['whole_rep2_excluded']and not d['other_middle_ten_representatives_excluded_here']and d['solver_calls']==0
 assert mod(HERE/'verify.py','rep2_primary_roundtrip').compute()==d
 for n,h in keep.items():assert sha(HERE/n)==h
 out={'status':'INDEPENDENT_REP2_ALL343_MODES_315_FULL_LINEAR_DUALS_AND28_LIVE_CAPS_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'independent_source_sha256':sha(Path(__file__)),'complete_mode_choices':343,'full_slot_domain_sets':domains,'unrestricted_other_mode_dimension':7,'linear_separators':315,'literal_generator_pairings':pairings,'inside_live_capacity_cases':28,'inside_live_capacity_histogram':dict(sorted(live_hist.items())),'required_inside_live':11,'whole_rep2_excluded':True,'other_representatives_excluded_here':False,'full_lifts_zeros_repeats_retained':True,'primary_normal_roundtrip_pass':True,'primary_receipt_unchanged':True,'solver_calls':0,'global_rank_claim':None,'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
