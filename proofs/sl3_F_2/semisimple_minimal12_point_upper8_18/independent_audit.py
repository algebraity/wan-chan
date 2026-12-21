"""Independent complete count-set and actual-geometry replay."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import importlib.util,json,hashlib,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='82f19b45ae054c4ecdcf19a4c33f3502ff558fde6b8c7c8a4225b2403c0b9edd'
SOURCE='554ebadbf79894fb7cbe8451049034552e83c652fb70890edb3507aa9227e125'
HELPER='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(hp)==HELPER
s=importlib.util.spec_from_file_location('own_flat_matrix',hp);S=importlib.util.module_from_spec(s);s.loader.exec_module(S)
SPECIAL=[7,15,3,9,10];ODD=[4,5,6,12,13,14];EVEN=[1,2,8,11];W=[1,4,64,128]
SIX={(3,8,11),(3,12,15),(5,10,15),(5,11,14),(6,9,15),(6,11,13)}
def counts(row):
 n=[0]*16;case=row['special_case'];assert case in range(6)
 if case:n[SPECIAL[case-1]]=1
 assert len(row['odd_counts'])==6 and len(row['even_counts'])==4
 for q,v in zip(ODD,row['odd_counts']):assert v in range(3);n[q]=v
 for q,v in zip(EVEN,row['even_counts']):assert v>=0;n[q]=v
 assert sum(n)==12 and n[8]<=2
 return tuple(n[1:])
def independent_count_set():
 out=set()
 # Choose the high point's eight odd-count coordinates first. The two
 # special odd counts may total at most one, independently of their order.
 for bounded in product(range(3),repeat=6):
  for n7,n15 in [(0,0),(0,1),(1,0)]:
   k=sum(bounded)+n7+n15
   if k<9:continue
   for n3,n9,n10 in product(range(2),repeat=3):
    if n7+n15+n3+n9+n10>1:continue
    rem=12-k-n3-n9-n10
    if rem<0:continue
    for even in product(range(rem+1),repeat=4):
     if sum(even)!=rem or even[2]>2:continue
     n=[0]*16
     for q,v in zip(ODD,bounded):n[q]=v
     for q,v in zip([7,15,3,9,10],[n7,n15,n3,n9,n10]):n[q]=v
     for q,v in zip(EVEN,even):n[q]=v
     out.add(tuple(n[1:]))
 return out
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 d=json.loads((HERE/'data.json').read_text());assert d['verifier_sha256']==SOURCE
 for name,pin in d['dependencies'].items():assert sha(ROOT/name)==pin
 assert d['global_rank19_claim'] is False
 g=d['geometry'];point={r['local']:r for r in g['points']};assert len(point)==len(g['points'])==15
 for v,r in point.items():assert r=={'local':v,'physical':S.lin(W,v),'rank':S.rank(S.rows(S.lin(W,v)))}
 pc=json.loads((P/'pencil_capacity18/data.json').read_text());actual={tuple(r['points']):r for r in pc['pencils']}
 planes={tuple(sorted(r['local_points'])):r for r in g['pencils']}
 expected={tuple(sorted([a,b,a^b])) for a,b in combinations(range(1,16),2)}
 assert len(planes)==len(g['pencils'])==35 and set(planes)==expected
 for ps,r in planes.items():
  pr=actual[tuple(sorted(S.lin(W,v) for v in ps))]
  assert r['floor']==pr['rank'] and r['witness']==pr['witness']
  assert r['zero_covectors']==[q for q in range(1,16) if all(not S.dot(q,v) for v in ps)]
 assert all(planes[ps]['floor']==10 for ps in SIX|{(3,5,6)})
 coeff={q:sum(q in planes[ps]['zero_covectors'] for ps in SIX) for q in range(1,16)}
 assert coeff=={q:S.dot(q,4)+2*int(q in SPECIAL) for q in range(1,16)}
 assert all(any(q in planes[ps]['zero_covectors'] for ps in SIX) for q in ODD)
 assert planes[(3,5,6)]['zero_covectors']==[7,8,15]
 allrows=d['all7555_count_tuples'];keys=[counts(r) for r in allrows]
 independently_generated=independent_count_set()
 assert len(allrows)==len(set(keys))==len(independently_generated)==7555 and set(keys)==independently_generated
 hist=Counter();core_key=None
 for row,key in zip(allrows,keys):
  n=[0]+list(key);k=sum(n[q] for q in range(1,16) if S.dot(q,4));assert row['point_weight']==k and k>=9
  w={v:sum(n[q]*S.dot(q,v) for q in range(1,16)) for v in range(1,16)}
  kind=row['kind'];cert=row['certificate'];hist[kind]+=1
  if kind=='POINT':v,got,need=cert;assert got==w[v] and need==point[v]['rank'] and got<need
  elif kind=='PENCIL':
   ps,got,need=cert;pr=planes[tuple(sorted(ps))];live=12-sum(n[q] for q in pr['zero_covectors'])
   assert got==live and need==pr['floor'] and got<need
  else:
   assert all(w[v]>=r['rank'] for v,r in point.items())
   assert all(12-sum(n[q] for q in pr['zero_covectors'])>=pr['floor'] for pr in planes.values())
   flags=[v for v in [1,2,7] if w[v]==5]
   if kind=='FLAG5':assert flags and cert==flags
   else:
    assert kind=='THREE_FLAG4_CORE' and not flags and cert==[w[v] for v in[1,2,7]]==[4,4,4]
    assert k==12;core_key=key
 assert hist==Counter(POINT=5603,PENCIL=1880,FLAG5=71,THREE_FLAG4_CORE=1)
 core=json.loads((P/'sem12_three_FLAG4_obstruction18/data.json').read_text())
 assert [q for q,n in enumerate(core_key,1) for _ in range(n)]==core['surviving_linear_obstruction']['first']
 assert d['all28_actual_normalizations']==core['all28_actual_normalizations']
 maps=d['all28_actual_normalizations'];sems={x for x in range(1,256) if S.rank(S.rows(x))==4 and S.mul(S.mat(x),S.mat(x))==S.mat(x)}
 assert len(maps)==28 and {r['point'] for r in maps}==sems
 for r in maps:
  imgs=r['images'];x=r['point'];assert len(imgs)==8 and S.rank(imgs)==8 and S.lin(imgs,64)==x
  assert {S.lin(imgs,w) for w in S.span(W)}==S.radical(x)
  assert all(not any(S.mul(S.mat(S.lin(imgs,v)),S.mat(S.lin(imgs,v)))) for v in[1,4,69])
  for i,j,k in product(range(8),repeat=3):assert S.tr(imgs[i],imgs[j],imgs[k])==S.tr(1<<i,1<<j,1<<k)
 out={'status':'INDEPENDENT_SEM_MINIMAL12_POINT_UPPER8_ANALYTIC_PASS','data_sha256':DATA,'primary_verifier_sha256':SOURCE,
  'independent_verifier_sha256':sha(Path(__file__)),'own_flat_matrix_helper_sha256':HELPER,
  'complete_count_keys':7555,'exact_key_uniqueness_and_set_cover':True,'static_witness_counts':dict(hist),
  'rank10_pencil_incidence_coefficients':coeff,'actual_normalization_tensor_cells':28*512,
  'intermediate_high_weight_implies_FLAG5_semantically_reviewed':True,'upper8_uses_analytic_noFLAG5':True,
  'noFLAG5_Lean_composition_pending':True,'old_three_FLAG4_core_used_without_noFLAG5':True,
  'exploratory1583_or_213classification_used':False,'global_min6_used':False,'original_repeats_retained':True,
  'solver_calls':0,'formal_pending':True,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
