"""Every central three-space in an actual SEM radical has ordinary rank>=10.

The new canonical obstruction uses only literal tensor coefficients and one
ordinary 2x2 minor, or a complete two-sided near-slice cover. No Boolean-square
reduction, SEM12/live-floor premise, global optimality or solver is used.
"""
from pathlib import Path
from itertools import combinations,product,permutations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
ACT=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
APIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
TPIN='cfba27141f4fede7ea8d2001a5eaea7eb90408d735a182778870129b7d5ee3ad'
E=[4,64,128]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(ACT)==APIN
s=importlib.util.spec_from_file_location('central10_literal_trace',ACT);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def xor(vs):
 z=0
 for v in vs:z^=v
 return z
def rank(vs):
 piv={}
 for v in vs:
  while v:
   k=v.bit_length()-1
   if k in piv:v^=piv[k]
   else:piv[k]=v;break
 return len(piv)
def basis(vs):
 out=[];ss={0}
 for v in sorted(vs):
  if v not in ss:out.append(v);ss|={v^w for w in tuple(ss)}
 return out
def image(a,b):return sum(A.tr(a,b,1<<j)<<j for j in range(8))
def system(first,da,dc):
 columns=[];offsets=[]
 for q,aa,cc in zip(first,da,dc):
  offsets.append(len(columns))
  for a,c in product(aa,cc):
   ac=sum(c<<(8*i)for i in range(8)if a>>i&1)
   columns.append(xor(ac<<(64*j)for j in range(3)if q>>j&1))
 n=len(columns);target=sum(image(e,1<<i)<<(64*h+8*i)for h,e in enumerate(E)for i in range(8))
 rows=[sum(((c>>r)&1)<<j for j,c in enumerate(columns))|(((target>>r)&1)<<n)for r in range(192)]
 def entry(t,i,k):
  return xor(1<<(offsets[t]+len(dc[t])*u+v)for u,a in enumerate(da[t])for v,c in enumerate(dc[t])if a>>i&1 and c>>k&1)
 return rows,n,entry
def canonical(pm):
 point=[rank(A.rows(A.lin(E,v)))for v in range(1,8)]
 pencils=[pm[tuple(sorted(A.lin(E,v)for v in range(1,8)if not A.dot(q,v)))]['rank']for q in range(1,8)]
 assert point==[4,4,6,4,4,4,4] and pencils==[6,8,8,8,6,8,8]
 profiles=[]
 for ns in product(*(range(10-r)for r in pencils)):
  if sum(ns)!=9:continue
  weights=[sum(n*A.dot(q,v)for q,n in enumerate(ns,1))for v in range(1,8)]
  if any(w<r for w,r in zip(weights,point)):continue
  first=[q for q,n in enumerate(ns,1)for _ in range(n)];tight=[v for v in range(1,8)if weights[v-1]==point[v-1]]
  domains=[]
  for q in first:
   ds=set(range(256))
   for v in tight:
    if A.dot(q,v):ds&=A.span(A.rows(A.lin(E,v)))
   domains.append(basis(ds))
  ix=len(profiles);rows,n,entry=system(first,domains,domains)
  if ns[3]==1:
   slot=first.index(4);checks=[]
   for physical_row,i,k,value in [(130,0,2,1),(144,2,0,1),(146,2,2,0)]:
    form=entry(slot,i,k);assert form and rows[physical_row]==(form|(value<<n))
    checks.append({'physical_equation':physical_row,'opposite_indices':[i,k],'forced_value':value})
   proof={'kind':'ONE_ORDINARY_MINOR_EQUALS_ONE','slot_with_first_covector4':slot,
    'full_physical_minor_rows_and_columns':[0,2],'three_literal_original_equations':checks,
    'forced_physical_matrix_pattern':[['free',1],[1,0]],'boolean_square_reduction_used':False}
  else:
   assert ns[3]==0 and ix in(1,3) and weights[2]==7 and point[2]==6
   physical=A.lin(E,3);rad=A.radical(physical);assert len(rad)==4
   ann={c for c in range(256)if all(not A.dot(c,w)for w in rad)};assert len(ann)==64
   children=[]
   for side in range(2):
    da=list(domains);dc=list(domains);chosen=da if side==0 else dc
    for t,q in enumerate(first):
     if A.dot(q,3):chosen[t]=basis(A.span(chosen[t])&ann)
    rr,nn,_=system(first,da,dc);cell=144 if side==0 else 130
    assert rr[cell]==1<<nn
    children.append({'zero_radical_side':side,'opposite_full_domains':da if side==0 else dc,
     'literal_impossible_original_equation':cell})
   proof={'kind':'COMPLETE_REGULAR_SEVEN_TWO_ZERO_SIDES','local_input':3,'physical_input':physical,
    'actual_matrix_rank':6,'active_terms':7,'radical_basis':basis(rad),'children':children}
  profiles.append({'first_multiplicities_q1_to7':list(ns),'whole_term_sorted_first_list':first,
   'point_weights':weights,'tight_inputs':tight,'full_opposite_domain_bases':domains,'proof':proof})
 assert len(profiles)==5
 assert Counter(r['proof']['kind']for r in profiles)=={'ONE_ORDINARY_MINOR_EQUALS_ONE':3,'COMPLETE_REGULAR_SEVEN_TWO_ZERO_SIDES':2}
 return {'canonical_E_basis':E,'actual_point_ranks':point,'actual_pencil_ranks_by_normal':pencils,'all_five_nine_term_first_lists':profiles}
def compute():
 deps={str(ACT.relative_to(ROOT)):APIN}
 path=P/'pencil_capacity18/data.json';deps[str(path.relative_to(ROOT))]=sha(path)
 assert deps['proofs/sl3_F_2/pencil_capacity18/data.json']=='478ab05cfd6bd458ef192d730794a195c9c095835d4f94ced2ec22f004d8c788'
 pencil=json.loads(path.read_text())
 for rel,h in pencil['source_sha256'].items():assert sha(ROOT/rel)==h;deps[rel]=h
 pm={tuple(r['points']):r for r in pencil['pencils']}
 cert=canonical(pm)
 sem=[x for x in range(1,256)if rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)];assert len(sem)==28
 allrows=[];low=set();high=0
 for x in sem:
  rad=A.radical(x);assert len(rad)==16
  spaces={tuple(sorted(A.span([x,u,v])))for u,v in combinations(rad-{0,x},2)if rank([x,u,v])==3};assert len(spaces)==7
  for points in sorted(spaces):
   pp=[r for r in pm.values()if set(r['points'])<=set(points)]
   assert len(pp)==7
   witness=next((r for r in pp if r['rank']>=10),None)
   key=(x,points)
   if witness is None:
    assert sorted(r['rank']for r in pp)==[6,6,8,8,8,8,8];low.add(key)
    leaf={'kind':'ACTUAL_TRANSPORT_OF_CANONICAL_NINE_OBSTRUCTION'}
   else:
    high+=1;leaf={'kind':'INHERITED_PENCIL10','pencil_points':witness['points'],'pencil_witness':witness['witness'],'ordinary_rank_lower':witness['rank']}
   allrows.append({'SEM_input':x,'central_E_points':list(points),'obstruction':leaf})
 assert len(allrows)==196 and len(low)==84 and high==112
 assert sha(HERE/'transports.json')==TPIN;tr=json.loads((HERE/'transports.json').read_text());assert tr['canonical_E_basis']==E
 seen=set()
 for r in tr['literal84_transport_records']:
  im,inv=r['full_input_forward_images8'],r['full_input_inverse_images8'];x=r['SEM_input']
  assert len(im)==len(inv)==rank(im)==rank(inv)==8 and A.lin(im,64)==x
  assert all(A.lin(im,A.lin(inv,1<<j))==A.lin(inv,A.lin(im,1<<j))==1<<j for j in range(8))
  moved=[A.lin(im,v)for v in E];assert moved==r['transported_canonical_E_basis']
  key=(x,tuple(sorted(A.span(moved))));assert key in low and key not in seen;seen.add(key)
  assert all(A.tr(im[i],im[j],im[k])==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
 assert seen==low and len(seen)==84
 for perm in permutations(range(3)):
  for a,b,c in product([1<<j for j in range(8)],repeat=3):
   v=[a,b,c];assert A.tr(*[v[j]for j in perm])==A.tr(a,b,c)
 return {'scope':'Standalone ordinary binary local restriction theorem: every3-space E inside the radical of a SEM point x and containing x has tensor rank>=10.',
  'source_sha256':sha(HERE/'verify.py'),'immutable_dependencies':deps,'transports_sha256':TPIN,
  'canonical_five_case_proof':cert,'all196_actual_central_E_records':allrows,'inherited_pencil10_cases':112,
  'new_full_coordinate_canonical_transports':84,'transport_tensor_coefficients_checked':43008,
  'actual_mode_permutations':6,'three_modes_local_instances':588,
  'complete_canonical_case_nodes':9,'linear_leaves':4,'ordinary_single_minor_leaves':3,
  'full_opposite_covectors_zero_products_and_repeats_retained':True,'boolean_square_reduction_used':False,
  'uses_SEM12_FLAG_live_floor_or_global_r18':False,'solver_result_used_as_premise':False,'solver_calls':0,
  'ordinary_field':'F2','extension_field_claim':False,'formal_pending':True,'global_rank_claim':None,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(HERE/'data.json').exists();(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'ALL196_CENTRAL_SEM_HYPERPLANE_ORDINARY_RANK_AT_LEAST10_PASS_LEAN_PENDING',
  'data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(HERE/'verify.py'),'actual_central_spaces':196,
  'inherited_pencil10_spaces':112,'new_actual_transports':84,'canonical_nine_term_profiles':5,
  'complete_two_sided_near_splits':2,'literal_linear_leaves':4,'literal_rank_one_minor_leaves':3,
  'uses_SEM12_FLAG_live_floor_or_global_r18':False,'uses_Boolean_square_reduction':False,
  'formal_pending':True,'solver_calls':0,'global_rank_claim':None,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
